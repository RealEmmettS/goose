from __future__ import annotations

import importlib.util
import json
import stat
import sys
import tempfile
import unittest
from unittest.mock import patch
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
APP_ICON = ROOT / "settings" / "assets" / "launcher" / "icon.png"
SCRIPT = ROOT / "script" / "package_deb.py"
SPEC = importlib.util.spec_from_file_location("package_deb", SCRIPT)
assert SPEC and SPEC.loader
PACKAGE_DEB = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(PACKAGE_DEB)


class DebianPackagingTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / "target"
            link = Path(directory) / "link"
            target.write_bytes(b"probe")
            try:
                link.symlink_to(target)
            except OSError as error:
                raise unittest.SkipTest(
                    f"Debian package-tree tests require local symlink creation: {error}"
                ) from error

    def test_package_tree_has_stable_aliases_identity_and_desktop_entry(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            temp = Path(directory)
            binary = temp / "input-honk300"
            binary.write_bytes(b"qualified-elf")
            binary.chmod(0o755)
            binary.with_name("honk300-settings").write_bytes(b"native-settings")
            for notice in ("NATIVE_SDK_LICENSE.txt", "NATIVE_SDK_FONT_LICENSE.txt"):
                binary.with_name(notice).write_text("SDK license fixture\n", encoding="utf-8")
            staging = temp / "staging"
            installed = PACKAGE_DEB.build_package_tree(
                staging,
                binary,
                "1.0.1",
                "v1.0.1",
                "0123456789abcdef0123456789abcdef01234567",
                "amd64",
            )

            self.assertEqual(installed.with_name("honk300-settings").read_bytes(), b"native-settings")
            self.assertEqual(installed.read_bytes(), binary.read_bytes())
            self.assertTrue(installed.stat().st_mode & stat.S_IXUSR)
            self.assertEqual((installed.parent / "install-source.txt").read_text(), "deb\n")
            receipt = json.loads((installed.parent / "install-receipt.json").read_text())
            self.assertEqual(receipt["schema"], "honk300.install.v2")
            self.assertEqual(receipt["origin"], "deb")
            self.assertEqual(receipt["settings_app"]["size"], len(b"native-settings"))
            self.assertEqual(receipt["settings_app"]["sha256"], __import__("hashlib").sha256(b"native-settings").hexdigest())
            self.assertEqual(receipt["installer_family"], "deb")
            self.assertEqual(receipt["target"], "x86_64-unknown-linux-gnu")
            self.assertEqual(receipt["artifact"]["size"], len(b"qualified-elf"))
            for name in ("honk300", "honk", "goose"):
                alias = staging / "usr" / "bin" / name
                self.assertTrue(alias.is_symlink())
                self.assertEqual(alias.readlink(), Path("../lib/honk300/honk300"))
            metadata = json.loads(
                (staging / "usr" / "share" / "honk300" / "release.json").read_text()
            )
            self.assertEqual(metadata["target"], "x86_64-unknown-linux-gnu")
            self.assertEqual(metadata["tag"], "v1.0.1")
            control = (staging / "DEBIAN" / "control").read_text()
            self.assertIn("Package: honk300\n", control)
            self.assertIn("Architecture: amd64\n", control)
            self.assertIn("libasound2 | libasound2t64", control)
            preinst = staging / "DEBIAN" / "preinst"
            self.assertTrue(preinst.stat().st_mode & stat.S_IXUSR)
            preinst_text = preinst.read_text()
            self.assertIn("PACKAGEKIT_CALLER_UID", preinst_text)
            for phase in ("postinst", "postrm"):
                self.assertEqual((staging / "DEBIAN" / phase).read_text(), preinst_text)
            self.assertIn("Pre-Depends: python3", control)
            desktop = (staging / "usr" / "share" / "applications" / "honk300.desktop").read_text()
            self.assertIn("Exec=/usr/bin/goose\n", desktop)
            self.assertIn("Icon=honk300", desktop)
            self.assertIn("StartupWMClass=dev.emmetts.honk300.settings", desktop)
            identity = staging / "usr/share/applications/dev.emmetts.honk300.settings.desktop"
            self.assertEqual(identity.read_text(), desktop + "NoDisplay=true\n")
            packaged_icon = (
                staging
                / "usr"
                / "share"
                / "icons"
                / "hicolor"
                / "512x512"
                / "apps"
                / "honk300.png"
            )
            self.assertEqual(packaged_icon.read_bytes(), APP_ICON.read_bytes())
            themed_icon = packaged_icon.with_name("dev.emmetts.honk300.settings.png")
            self.assertTrue(themed_icon.is_symlink())
            self.assertEqual(themed_icon.readlink(), Path("honk300.png"))
            self.assertEqual(themed_icon.read_bytes(), APP_ICON.read_bytes())

    def test_rejects_mismatched_release_identity_and_unsafe_input(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            temp = Path(directory)
            binary = temp / "binary"
            binary.write_bytes(b"elf")
            with self.assertRaisesRegex(ValueError, "version and tag"):
                PACKAGE_DEB.build_package_tree(
                    temp / "one", binary, "1.0.1", "v1.0.2", "0" * 40, "amd64"
                )
            link = temp / "link"
            link.symlink_to(binary)
            with self.assertRaisesRegex(ValueError, "regular non-symlink"):
                PACKAGE_DEB.build_package_tree(
                    temp / "two", link, "1.0.1", "v1.0.1", "0" * 40, "arm64"
                )


class DebianMigrationTests(unittest.TestCase):
    @unittest.skipUnless(sys.platform == "linux", "requires the Linux migration module")
    def test_packagekit_uses_only_the_active_goose_install_transaction(self):
        spec = importlib.util.spec_from_file_location("migration", SCRIPT.with_name("debian_migration.py"))
        migration = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(migration)
        install = {"Role": 10, "Status": 3, "TransactionFlags": 0, "Uid": 1000,
                   "LastPackage": "honk300;1.11.4;amd64;+manual:local"}

        def identify(rows):
            def call(path, method, *args):
                if method.endswith("GetTransactionList"):
                    return "([" + ", ".join(f"objectpath '/tx{i}'" for i in range(len(rows))) + "],)"
                field = args[-1]
                value = rows[int(path[3:])][field]
                if field == "LastPackage":
                    return f"(<'{value}'>,)"
                kind = "uint64" if field == "TransactionFlags" else "uint32"
                return f"(<{kind} {value}>,)"
            with patch.object(migration, "packagekit_call", side_effect=call):
                return migration.packagekit_uid()

        for change in ({"Status": 1}, {"Role": 21}, {"TransactionFlags": 4}, {"TransactionFlags": 8},
                       {"LastPackage": "another;1.0;amd64;local"}):
            unrelated = dict(install, **change)
            self.assertEqual(identify([unrelated, install]), 1000)
            with self.assertRaises(RuntimeError):
                identify([unrelated])
        for rows in ([], [install, dict(install, Uid=1001)], [dict(install, Uid=0)]):
            with self.assertRaises(RuntimeError):
                identify(rows)

    @unittest.skipUnless(sys.platform == "linux", "requires Unix filesystem and account semantics")
    def test_interrupted_handoff_restores_aliases_receipt_and_desktop_entries(self):
        spec = importlib.util.spec_from_file_location("migration", SCRIPT.with_name("debian_migration.py"))
        migration = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(migration)
        with tempfile.TemporaryDirectory() as directory:
            home = Path(directory)
            data = home / "spaced data"
            root = data / "honk300/install"
            slot = root / "releases/1.11.3-x86_64-unknown-linux-gnu"
            (slot / "bin").mkdir(parents=True)
            (slot / "bin/honk300").write_bytes(b"old runtime")
            (slot / "bin/honk300").chmod(0o755)
            settings = slot / "bin/honk300-settings"
            settings.write_bytes(b"old settings")
            (root / "current").symlink_to(slot)
            links = [home / ".local/bin" / name for name in migration.NAMES]
            links[0].parent.mkdir(parents=True)
            for link in links:
                link.symlink_to(root / "current/bin/honk300")
            receipt = root.parent / "install-receipt.json"
            receipt.write_text(json.dumps({
                "schema": "honk300.install.v2", "origin": "shell", "installer_family": "shell",
                "version": "1.11.3", "target": "x86_64-unknown-linux-gnu", "scope": "user",
                "layout": "linux-slots-v1", "install_root": str(root), "owned_root": str(root),
                "active_release": str(slot), "aliases": list(map(str, links)),
                "settings_app": {"sha256": migration.checksum(settings)},
            }))
            digest = migration.checksum(receipt)
            desktop = data / "applications/honk300.desktop"
            desktop.parent.mkdir()
            desktop.write_text("X-Honk300-Managed=true\nX-Honk300-Owner=honk300.install.v1\n")
            icon = data / migration.ICON
            icon.parent.mkdir(parents=True)
            icon.symlink_to(root / "current/icon.png")
            # An interruption after just one alias changed must also be recoverable.
            migration.replace_link(links[0], Path("/usr/bin/honk300"))
            migration.restore_shell(home, root, digest, "test")
            self.assertTrue(all(link.readlink() == root / "current/bin/honk300" for link in links))
            for _ in range(2):
                migration.finish(home, root, digest, "test")
                self.assertFalse(desktop.exists())
                self.assertFalse(icon.is_symlink())
                self.assertTrue(all(link.readlink() == Path("/usr/bin") / link.name for link in links))
            migration.restore_shell(home, root, digest, "test")
            migration.validate(home, root, digest)
            self.assertTrue(desktop.is_file())
            self.assertEqual(icon.readlink(), root / "current/icon.png")


if __name__ == "__main__":
    unittest.main()
