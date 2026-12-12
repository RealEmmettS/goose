const std = @import("std");
const runner = @import("runner");
const native_sdk = @import("native_sdk");
const owned_props = @import("owned_props.zig");

test {
    _ = owned_props;
}

pub const panic = std.debug.FullPanic(native_sdk.debug.capturePanic);

const canvas = native_sdk.canvas;
const geometry = native_sdk.geometry;

const canvas_label = "main-canvas";
const mac = @import("builtin").os.tag == .macos;
const window_width: f32 = if (mac) 960 else 860;
const window_height: f32 = 700;

const app_permissions = [_][]const u8{ native_sdk.security.permission_command, native_sdk.security.permission_view };
const shell_views = [_]native_sdk.ShellView{
    .{ .label = canvas_label, .kind = .gpu_surface, .fill = true, .role = "Goose", .accessibility_label = "Goose", .gpu_backend = .metal, .gpu_pixel_format = .bgra8_unorm, .gpu_present_mode = .timer, .gpu_alpha_mode = .@"opaque", .gpu_color_space = .srgb, .gpu_vsync = true },
};
const shell_windows = [_]native_sdk.ShellWindow{.{
    .label = "main",
    .title = "Goose",
    .width = window_width,
    .height = window_height,
    .restore_state = false,
    .views = &shell_views,
}};
const shell_scene: native_sdk.ShellConfig = .{ .windows = &shell_windows };

const dev = @import("builtin").mode == .Debug;
pub const Effects = native_sdk.Effects(Msg);
pub const AppUi = canvas.Ui(Msg);
pub const app_markup = @embedFile("app.native");
pub const version = "1.12.0";
const SettingsApp = native_sdk.UiAppWithFeatures(Model, Msg, .{ .runtime_markup = dev });
const CompiledView = canvas.CompiledMarkupView(Model, Msg, app_markup);
const body_font: canvas.FontId = canvas.min_registered_font_id;
const heading_font: canvas.FontId = body_font + 1;
const fonts = [_]SettingsApp.FontRegistration{
    .{ .id = body_font, .name = "Makira Light", .ttf = @embedFile("fonts/Makira-Light.ttf") },
    .{ .id = heading_font, .name = "Makira Bold", .ttf = @embedFile("fonts/Makira-Bold.ttf") },
};
const Buffer = canvas.TextBuffer;
const Page = enum { home, general, appearance, behavior, sound, platform };
const Action = enum { read, reset, profile, undo, preview, quit, save, validate, status, start, stop, check_updates, update, kde_setup, kde_remove, sway_setup, sway_remove, hyprland_setup, hyprland_remove, gnome_setup, gnome_remove, pointer_request, pointer_cancel };

pub const Field = struct {
    index: usize = 0,
    key_buffer: Buffer(80) = .{},
    label_buffer: Buffer(96) = .{},
    help_buffer: Buffer(192) = .{},
    value_buffer: Buffer(64) = .{},
    original: Buffer(64) = .{},
    kind: enum { toggle, number, color, text } = .text,
    page: Page = .general,
    divider: bool = false,
    nullable: bool = false,
    pub fn key(f: *const Field) []const u8 {
        return f.key_buffer.text();
    }
    pub fn label(f: *const Field) []const u8 {
        return f.label_buffer.text();
    }
    pub fn hasHelp(f: *const Field) bool {
        return f.help_buffer.len > 0;
    }
    pub fn help(f: *const Field) []const u8 {
        return f.help_buffer.text();
    }
    pub fn value(f: *const Field) []const u8 {
        return f.value_buffer.text();
    }
    pub fn isToggle(f: *const Field) bool {
        return f.kind == .toggle;
    }
    pub fn checked(f: *const Field) bool {
        return std.mem.eql(u8, f.value(), "true");
    }
    pub fn changed(f: *const Field) bool {
        return !std.mem.eql(u8, f.value(), f.original.text());
    }
};

const ProfileAction = enum { apply, add, rename, delete };
pub const Profile = struct {
    index: usize = 0,
    name_buffer: Buffer(48) = .{},
    pub fn name(p: *const Profile) []const u8 {
        return p.name_buffer.text();
    }
};

const page_names = [_][]const u8{ "Home", "General", "Appearance", "Behavior", "Sound & manners", "Platform & status" };
pub const Section = struct {
    id: usize,
    title: []const u8,
    image: u64,
    selected: bool,
};

pub const Msg = union(enum) {
    find: canvas.TextInputEvent,
    clear_find,
    reset,
    section: usize,
    home,
    quiet,
    everyday,
    playful,
    preset: usize,
    new_profile,
    rename: usize,
    remove: usize,
    profile_input: canvas.TextInputEvent,
    profile_done,
    profile_cancel,
    undo,
    quit,
    general,
    appearance,
    behavior,
    sound,
    platform,
    toggle: usize,
    edit: usize,
    edit_input: canvas.TextInputEvent,
    edit_done,
    edit_cancel,
    save,
    reload,
    discard,
    keep_draft,
    check_updates,
    update_now,
    refresh,
    start,
    stop,
    kde_setup,
    kde_confirm,
    kde_cancel,
    kde_remove,
    sway_setup,
    sway_confirm,
    sway_cancel,
    sway_remove,
    hyprland_setup,
    hyprland_confirm,
    hyprland_cancel,
    hyprland_remove,
    gnome_setup,
    gnome_confirm,
    gnome_cancel,
    gnome_remove,
    pointer_request,
    pointer_cancel,
    completed: native_sdk.EffectExit,
    system_appearance: native_sdk.Appearance,
    pub const view_unbound = .{ "completed", "system_appearance" };
};

pub const Model = struct {
    // Used by derived view methods or the stdio lifecycle, never bound directly.
    pub const view_unbound = .{ "query", "quit_pending", "auto_start", "known", "running", "requested", "accepted", "preview_bytes", "previous", "has_undo", "profile_rows", "profile_count", "profile_name", "profile_index", "profile_action", "discard_action", "fields", "field_count", "page", "service", "config_path", "revision", "version", "status_buffer", "runtime_buffer", "update_buffer", "integration_buffer", "sway_buffer", "hyprland_buffer", "gnome_buffer", "pointer_buffer", "pointer_request_available", "pointer_cancel_available", "loaded", "request_id", "editing", "edit_buffer", "update_available", "update_managed", "system_appearance" };
    system_appearance: native_sdk.Appearance = .{},
    fields: [64]Field = @splat(.{}),
    field_count: usize = 0,
    page: Page = .home,
    query: Buffer(96) = .{},
    sidebar_icons: bool = false,
    auto_start: bool = false,
    quit_pending: bool = false,
    known: bool = false,
    running: bool = false,
    requested: Action = .read,
    accepted: bool = false,
    preview_id: u64 = 0,
    preview_bytes: Buffer(32768) = .{},
    previous: [64]Buffer(64) = @splat(.{}),
    has_undo: bool = false,
    profile_rows: [16]Profile = @splat(.{}),
    profile_count: usize = 0,
    profile_name: Buffer(64) = .{},
    profile_index: usize = 0,
    profile_action: ProfileAction = .apply,
    profile_prompt: bool = false,
    discard_action: Action = .read,
    service: Buffer(2048) = .{},
    config_path: Buffer(2048) = .{},
    revision: Buffer(80) = .{},
    version: Buffer(32) = .{},
    status_buffer: Buffer(2048) = Buffer(2048).init("Loading settings..."),
    runtime_buffer: Buffer(2048) = .{},
    update_buffer: Buffer(1024) = Buffer(1024).init("Check for a newer stable release when you are ready."),
    busy: bool = false,
    loaded: bool = false,
    request_id: u64 = 0,
    editing: ?usize = null,
    edit_buffer: Buffer(64) = .{},
    discard_prompt: bool = false,
    update_available: bool = false,
    update_managed: bool = false,
    integration_buffer: Buffer(2048) = .{},
    integration_supported: bool = false,
    kde_installed: bool = false,
    kde_prompt: bool = false,
    sway_buffer: Buffer(2048) = .{},
    sway_supported: bool = false,
    sway_installed: bool = false,
    sway_prompt: bool = false,
    hyprland_buffer: Buffer(2048) = .{},
    hyprland_supported: bool = false,
    hyprland_installed: bool = false,
    hyprland_prompt: bool = false,
    gnome_buffer: Buffer(2048) = .{},
    gnome_supported: bool = false,
    gnome_installed: bool = false,
    gnome_prompt: bool = false,
    pointer_buffer: Buffer(1024) = .{},
    pointer_request_available: bool = false,
    pointer_cancel_available: bool = false,

    pub fn pointerStatus(m: *const Model) []const u8 {
        return m.pointer_buffer.text();
    }
    pub fn canRequestPointer(m: *const Model) bool {
        return m.pointer_request_available and !m.busy;
    }
    pub fn canCancelPointer(m: *const Model) bool {
        return m.pointer_cancel_available and !m.busy;
    }

    pub fn integrationStatus(m: *const Model) []const u8 {
        return m.integration_buffer.text();
    }
    pub fn swayStatus(m: *const Model) []const u8 {
        return m.sway_buffer.text();
    }
    pub fn canSetupSway(m: *const Model) bool {
        return m.sway_supported and !m.busy;
    }
    pub fn hyprlandStatus(m: *const Model) []const u8 {
        return m.hyprland_buffer.text();
    }
    pub fn canSetupHyprland(m: *const Model) bool {
        return m.hyprland_supported and !m.busy;
    }
    pub fn gnomeStatus(m: *const Model) []const u8 {
        return m.gnome_buffer.text();
    }
    pub fn canSetupGnome(m: *const Model) bool {
        return m.gnome_supported and !m.busy;
    }
    pub fn canSetupKde(m: *const Model) bool {
        return m.integration_supported and !m.busy;
    }

    pub fn status(m: *const Model) []const u8 {
        return m.status_buffer.text();
    }
    pub fn runtime(m: *const Model) []const u8 {
        return m.runtime_buffer.text();
    }
    pub fn updateStatus(m: *const Model) []const u8 {
        return m.update_buffer.text();
    }
    pub fn versionText(m: *const Model) []const u8 {
        return m.version.text();
    }
    pub fn hasEditor(m: *const Model) bool {
        return m.editing != null;
    }
    pub fn editText(m: *const Model) []const u8 {
        return m.edit_buffer.text();
    }
    pub fn editLabel(m: *const Model) []const u8 {
        return if (m.editing) |i| m.fields[i].label() else "";
    }
    pub fn editHelp(m: *const Model) []const u8 {
        return if (m.editing) |i| m.fields[i].help() else "";
    }
    pub fn isPlatform(m: *const Model) bool {
        return m.page == .platform;
    }
    pub fn isMac(_: *const Model) bool {
        return mac;
    }
    pub fn isGeneral(m: *const Model) bool {
        return m.page == .general;
    }
    pub fn resetting(m: *const Model) bool {
        return m.discard_action == .reset;
    }
    pub fn isHome(m: *const Model) bool {
        return m.page == .home;
    }
    pub fn showPreview(m: *const Model) bool {
        return m.preview_id != 0 and (m.page == .home or m.page == .appearance);
    }
    pub fn homeTabVariant(m: *const Model) []const u8 {
        return m.tabVariant(.home);
    }
    pub fn stateText(m: *const Model) []const u8 {
        if (m.busy and (m.requested == .stop or m.requested == .quit)) return "Walking out";
        if (m.busy and m.requested == .start) return "Walking in";
        if (!m.known) return "Checking status";
        return if (m.running) "On desktop" else "Off desktop";
    }
    pub fn canUndo(m: *const Model) bool {
        return m.has_undo and !m.dirty() and !m.busy;
    }
    pub fn profiles(m: *const Model) []const Profile {
        return m.profile_rows[0..m.profile_count];
    }
    pub fn deleting(m: *const Model) bool {
        return m.profile_action == .delete;
    }
    pub fn profileName(m: *const Model) []const u8 {
        return m.profile_name.text();
    }
    pub fn promptTitle(m: *const Model) []const u8 {
        return switch (m.profile_action) {
            .rename => "Rename profile",
            .delete => "Delete this profile?",
            else => "Save current settings as a profile",
        };
    }
    pub fn discardLabel(m: *const Model) []const u8 {
        return switch (m.discard_action) {
            .reset => "Reset settings",
            .profile => "Discard and switch",
            .quit => "Discard and quit",
            else => "Discard and reload",
        };
    }
    pub fn previewTitle(m: *const Model) []const u8 {
        if (m.isHome()) return if (m.running) "Your goose is out and about" else "Your desktop companion";
        return "Appearance preview";
    }
    pub fn previewDetail(m: *const Model) []const u8 {
        if (!m.isHome()) return "Try a color below. Save to use it on the desktop.";
        return if (m.running) "Close settings to leave Goose running. Quit to walk it home." else "Start Goose to see it walk in from the edge of your screen.";
    }
    pub fn canEdit(m: *const Model) bool {
        return m.loaded and !m.busy;
    }
    pub fn dirty(m: *const Model) bool {
        for (m.fields[0..m.field_count]) |*f| {
            if (f.changed()) return true;
        }
        return false;
    }
    pub fn canSave(m: *const Model) bool {
        return m.canEdit() and m.dirty();
    }
    pub fn canUpdate(m: *const Model) bool {
        return !m.busy and m.update_available and m.update_managed;
    }
    pub fn heading(m: *const Model) []const u8 {
        return page_names[@intFromEnum(m.page)];
    }
    pub fn searchText(m: *const Model) []const u8 {
        return m.query.text();
    }
    pub fn searching(m: *const Model) bool {
        return m.query.len != 0;
    }
    fn matches(m: *const Model, page: Page) bool {
        const query = std.mem.trim(u8, m.searchText(), " ");
        const contains = std.ascii.indexOfIgnoreCase;
        if (query.len == 0 or contains(page_names[@intFromEnum(page)], query) != null) return true;
        if (page == .general and contains("reset to defaults", query) != null) return true;
        if (page == .home and contains("presets quiet everyday playful profiles", query) != null) return true;
        if (page == .platform and contains("updates accessibility", query) != null) return true;
        for (m.fields[0..m.field_count]) |*field| {
            if (field.page == page and contains(field.label(), query) != null) {
                if (@import("builtin").os.tag != .linux and std.mem.eql(u8, field.key(), "platform.wayland")) continue;
                return true;
            }
        }
        return false;
    }
    pub fn sections(m: *const Model, arena: std.mem.Allocator) []const Section {
        const items = arena.alloc(Section, page_names.len) catch return &.{};
        var count: usize = 0;
        for (page_names, 0..) |title, i| {
            const page: Page = @enumFromInt(i);
            if (!m.matches(page)) continue;
            items[count] = .{ .id = i, .image = i + 10, .title = title, .selected = m.page == page };
            count += 1;
        }
        return items[0..count];
    }
    pub fn noSections(m: *const Model) bool {
        for (0..page_names.len) |i| if (m.matches(@enumFromInt(i))) return false;
        return true;
    }
    pub fn quick(m: *const Model, arena: std.mem.Allocator) []const Field {
        const rows = arena.alloc(Field, 3) catch return &.{};
        var count: usize = 0;
        for (m.fields[0..m.field_count]) |f| {
            if (count < rows.len and (std.mem.eql(u8, f.key(), "audio.enabled") or std.mem.eql(u8, f.key(), "appearance.calm_goose") or std.mem.eql(u8, f.key(), "lifecycle.autostart_on_login"))) {
                rows[count] = f;
                count += 1;
            }
        }
        return rows[0..count];
    }
    pub fn hasRows(m: *const Model) bool {
        for (m.fields[0..m.field_count]) |*f| if (m.rowVisible(f)) return true;
        return false;
    }
    fn rowVisible(m: *const Model, f: *const Field) bool {
        if (@import("builtin").os.tag != .linux and std.mem.eql(u8, f.key(), "platform.wayland")) return false;
        return f.page == m.page;
    }
    pub fn visible(m: *const Model, arena: std.mem.Allocator) []const Field {
        const rows = arena.alloc(Field, m.field_count) catch return &.{};
        var count: usize = 0;
        for (m.fields[0..m.field_count]) |f| {
            if (!m.rowVisible(&f)) continue;
            rows[count] = f;
            rows[count].divider = count != 0;
            count += 1;
        }
        return rows[0..count];
    }

    pub fn generalTabVariant(m: *const Model) []const u8 {
        return m.tabVariant(.general);
    }
    pub fn appearanceTabVariant(m: *const Model) []const u8 {
        return m.tabVariant(.appearance);
    }
    pub fn behaviorTabVariant(m: *const Model) []const u8 {
        return m.tabVariant(.behavior);
    }
    pub fn soundTabVariant(m: *const Model) []const u8 {
        return m.tabVariant(.sound);
    }
    pub fn platformTabVariant(m: *const Model) []const u8 {
        return m.tabVariant(.platform);
    }
    fn tabVariant(m: *const Model, page: Page) []const u8 {
        return if (m.page == page) (if (mac) "primary" else "secondary") else "ghost";
    }
};

fn chooseProfile(m: *Model, action: ProfileAction, index: usize, fx: *Effects) void {
    if (!m.canEdit()) return;
    if (action != .apply and m.dirty()) {
        m.status_buffer.set("Save or discard your changes before managing profiles.");
        return;
    }
    m.profile_action = action;
    m.profile_index = index;
    if (action == .apply) {
        m.discard_action = .profile;
        if (m.dirty()) m.discard_prompt = true else submit(m, .profile, fx);
        return;
    }
    m.profile_name.set(if (action == .add) "" else m.profile_rows[index - 3].name());
    m.profile_prompt = true;
}

fn showPreview(m: *Model, fx: *Effects) !void {
    if (m.preview_bytes.len == 0) return;
    const encoded = m.preview_bytes.text();
    const decoder = std.base64.standard.Decoder;
    var bytes: [24576]u8 = undefined;
    const len = try decoder.calcSizeForSlice(encoded);
    try decoder.decode(bytes[0..len], encoded);
    const id: u64 = if (m.preview_id == 1) 2 else 1;
    _ = try fx.registerImageBytes(id, bytes[0..len]);
    if (m.preview_id != 0) _ = fx.unregisterImage(m.preview_id);
    m.preview_id = id;
}

extern fn goose_sidebar_icon(index: usize, bytes: [*]u8, capacity: usize) usize;
fn loadSidebar(fx: *Effects) !void {
    var bytes: [32768]u8 = undefined;
    for (0..page_names.len) |i| {
        const len = goose_sidebar_icon(i, &bytes, bytes.len);
        if (len == 0) return error.MissingIcon;
        _ = try fx.registerImageBytes(10 + i, bytes[0..len]);
    }
}

fn boot(model: *Model, fx: *Effects) void {
    if (mac and !@import("builtin").is_test) {
        if (loadSidebar(fx)) |_| model.sidebar_icons = true else |_| {}
    }
    submit(model, .read, fx);
}

pub fn update(model: *Model, msg: Msg, fx: *Effects) void {
    switch (msg) {
        .system_appearance => |appearance| model.system_appearance = appearance,
        .find => |edit| model.query.apply(edit),
        .clear_find => model.query.set(""),
        .section => |index| {
            if (index >= page_names.len) return;
            model.page = @enumFromInt(index);
            model.query.set("");
            if (model.page == .home and !model.busy) submit(model, .status, fx);
        },
        .home => {
            model.page = .home;
            submit(model, .status, fx);
        },
        .quiet => chooseProfile(model, .apply, 0, fx),
        .everyday => chooseProfile(model, .apply, 1, fx),
        .playful => chooseProfile(model, .apply, 2, fx),
        .preset => |i| chooseProfile(model, .apply, i, fx),
        .new_profile => chooseProfile(model, .add, 0, fx),
        .rename => |i| chooseProfile(model, .rename, i, fx),
        .remove => |i| chooseProfile(model, .delete, i, fx),
        .profile_input => |edit| model.profile_name.apply(edit),
        .profile_cancel => model.profile_prompt = false,
        .profile_done => {
            model.profile_prompt = false;
            if (model.profile_name.truncated) {
                model.status_buffer.set("Choose a shorter profile name.");
                return;
            }
            submit(model, .profile, fx);
        },
        .undo => if (model.canUndo()) {
            submit(model, .undo, fx);
        },
        .reset => if (model.canEdit()) {
            model.discard_action = .reset;
            model.discard_prompt = true;
        },
        .quit => {
            if (model.discard_prompt) return;
            if (model.busy) {
                model.quit_pending = true;
                return;
            }
            if (model.hasEditor() or model.profile_prompt or model.kde_prompt or model.sway_prompt or model.hyprland_prompt or model.gnome_prompt) return;
            model.discard_action = .quit;
            if (model.dirty()) model.discard_prompt = true else submit(model, .quit, fx);
        },
        .general => model.page = .general,
        .appearance => model.page = .appearance,
        .behavior => model.page = .behavior,
        .sound => model.page = .sound,
        .platform => model.page = .platform,
        .toggle => |i| if (model.canEdit() and i < model.field_count and model.fields[i].isToggle()) {
            model.fields[i].value_buffer.set(if (model.fields[i].checked()) "false" else "true");
            model.has_undo = false;
            if (std.mem.eql(u8, model.fields[i].key(), "behavior.use_custom_colors")) submit(model, .preview, fx);
        },
        .edit => |i| if (model.canEdit() and i < model.field_count) {
            model.editing = i;
            model.edit_buffer.set(model.fields[i].value());
        },
        .edit_input => |edit| model.edit_buffer.apply(edit),
        .edit_cancel => model.editing = null,
        .edit_done => if (model.editing) |i| {
            if (model.edit_buffer.truncated) {
                model.status_buffer.set("Value is too long. Shorten it before applying.");
                return;
            }
            model.fields[i].value_buffer.set(model.edit_buffer.text());
            model.editing = null;
            model.has_undo = false;
            if (model.fields[i].kind == .color) submit(model, .preview, fx);
        },
        .reload => if (!model.busy) {
            model.discard_action = .read;
            if (model.dirty()) model.discard_prompt = true else submit(model, .read, fx);
        },
        .discard => {
            model.discard_prompt = false;
            submit(model, model.discard_action, fx);
        },
        .keep_draft => model.discard_prompt = false,
        .save => if (model.canSave() and !model.hasEditor() and !model.profile_prompt and !model.discard_prompt) {
            submit(model, .save, fx);
        },
        .refresh => submit(model, .status, fx),
        .kde_setup => if (model.canSetupKde()) {
            model.kde_prompt = true;
        },
        .kde_cancel => model.kde_prompt = false,
        .kde_confirm => if (model.canSetupKde()) {
            model.kde_prompt = false;
            submit(model, .kde_setup, fx);
        },
        .kde_remove => if (model.canSetupKde()) {
            submit(model, .kde_remove, fx);
        },
        .sway_setup => if (model.canSetupSway()) {
            model.sway_prompt = true;
        },
        .sway_cancel => model.sway_prompt = false,
        .sway_confirm => if (model.canSetupSway()) {
            model.sway_prompt = false;
            submit(model, .sway_setup, fx);
        },
        .sway_remove => if (model.canSetupSway()) {
            submit(model, .sway_remove, fx);
        },
        .hyprland_setup => if (model.canSetupHyprland()) {
            model.hyprland_prompt = true;
        },
        .hyprland_cancel => model.hyprland_prompt = false,
        .hyprland_confirm => if (model.canSetupHyprland()) {
            model.hyprland_prompt = false;
            submit(model, .hyprland_setup, fx);
        },
        .hyprland_remove => if (model.canSetupHyprland()) {
            submit(model, .hyprland_remove, fx);
        },
        .gnome_setup => if (model.canSetupGnome()) {
            model.gnome_prompt = true;
        },
        .gnome_cancel => model.gnome_prompt = false,
        .gnome_confirm => if (model.canSetupGnome()) {
            model.gnome_prompt = false;
            submit(model, .gnome_setup, fx);
        },
        .gnome_remove => if (model.canSetupGnome()) {
            submit(model, .gnome_remove, fx);
        },
        .pointer_request => if (model.canRequestPointer()) {
            submit(model, .pointer_request, fx);
        },
        .pointer_cancel => if (model.canCancelPointer()) {
            submit(model, .pointer_cancel, fx);
        },
        .check_updates => submit(model, .check_updates, fx),
        .update_now => if (model.canUpdate()) {
            submit(model, .update, fx);
        },
        .start => if (model.dirty()) {
            model.status_buffer.set("Save your changes before starting the goose.");
        } else {
            submit(model, .start, fx);
        },
        .stop => submit(model, .stop, fx),
        .completed => |exit| {
            model.busy = false;
            const pending = model.quit_pending;
            model.quit_pending = false;
            if (exit.reason != .exited or exit.code != 0 or exit.output_truncated) {
                model.status_buffer.set(if (exit.stderr_tail.len > 0) exit.stderr_tail else "The settings service did not complete. Reload to retry.");
                return;
            }
            model.accepted = false;
            model.preview_bytes.set("");
            acceptResponse(model, exit.output) catch |err| {
                var buffer: [256]u8 = undefined;
                model.status_buffer.set(std.fmt.bufPrint(&buffer, "Cannot read settings response: {s}", .{@errorName(err)}) catch "Invalid settings response.");
                return;
            };
            if (!model.accepted) return;
            showPreview(model, fx) catch {
                model.status_buffer.set("Could not display the preview.");
            };
            if (model.requested == .quit) {
                fx.quitApp();
                return;
            }
            if (pending) {
                model.auto_start = false;
                model.discard_action = .quit;
                if (model.dirty()) model.discard_prompt = true else submit(model, .quit, fx);
                return;
            }
            if (model.requested == .read and model.auto_start) {
                model.auto_start = false;
                if (model.known and !model.running) submit(model, .start, fx);
            }
        },
    }
}

fn submit(model: *Model, action: Action, fx: *Effects) void {
    if (model.busy) return;
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    if (action == .check_updates) {
        model.update_available = false;
        model.update_managed = false;
    }
    model.request_id += 1;
    const input = requestJson(model, action, arena.allocator()) catch {
        model.status_buffer.set("One or more values are invalid. Numbers must be finite; colors use #RRGGBB.");
        return;
    };
    if (input.len > 4096) {
        model.status_buffer.set("Too many changes for one save. Save a smaller group first.");
        return;
    }
    model.requested = action;
    model.busy = true;
    model.status_buffer.set(if (action == .check_updates) "Checking for updates..." else "Working...");
    const basic = [_][]const u8{ model.service.text(), "__settings-service" };
    const with_path = [_][]const u8{ model.service.text(), "__settings-service", "--config", model.config_path.text() };
    fx.spawn(.{ .key = 1, .argv = if (model.config_path.len == 0) &basic else &with_path, .stdin = input, .output = .collect, .on_exit = Effects.exitMsg(.completed) });
}

fn requestJson(model: *const Model, action: Action, allocator: std.mem.Allocator) ![]const u8 {
    var command = std.json.ObjectMap{};
    try command.put(allocator, "op", .{ .string = if (action == .undo) "save" else @tagName(action) });
    if (action == .reset or action == .profile) {
        try command.put(allocator, "revision", .{ .string = model.revision.text() });
    }
    if (action == .profile) {
        try command.put(allocator, "action", .{ .string = @tagName(model.profile_action) });
        try command.put(allocator, "index", .{ .integer = @intCast(model.profile_index) });
        try command.put(allocator, "name", .{ .string = model.profile_name.text() });
    }
    if (action == .save or action == .validate or action == .preview or action == .undo) {
        try command.put(allocator, "revision", .{ .string = model.revision.text() });
        var patch = std.json.ObjectMap{};
        for (model.fields[0..model.field_count]) |*f| {
            // JSON maps borrow their keys and string values until serialization.
            const raw = if (action == .undo) model.previous[f.index].text() else f.value();
            if (action == .preview and f.kind != .color and !std.mem.eql(u8, f.key(), "behavior.use_custom_colors")) continue;
            if (std.mem.eql(u8, raw, f.original.text())) continue;
            const value: std.json.Value = switch (f.kind) {
                .toggle => .{ .bool = std.mem.eql(u8, raw, "true") },
                .number => blk: {
                    const number = try std.fmt.parseFloat(f64, raw);
                    if (!std.math.isFinite(number)) return error.InvalidNumber;
                    break :blk .{ .float = number };
                },
                .color => if (f.nullable and raw.len == 0) .null else .{ .string = raw },
                .text => .{ .string = raw },
            };
            try patch.put(allocator, f.key(), value);
        }
        try command.put(allocator, "patch", .{ .object = patch });
    }
    return std.json.Stringify.valueAlloc(allocator, .{ .protocol = 1, .request_id = model.request_id, .command = std.json.Value{ .object = command } }, .{});
}

fn string(value: std.json.Value, key: []const u8) []const u8 {
    if (value != .object) return "";
    const item = value.object.get(key) orelse return "";
    return if (item == .string) item.string else "";
}
fn flag(value: std.json.Value, key: []const u8) bool {
    if (value != .object) return false;
    const item = value.object.get(key) orelse return false;
    return item == .bool and item.bool;
}

pub fn acceptResponse(model: *Model, bytes: []const u8) !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const parsed = try std.json.parseFromSlice(std.json.Value, allocator, bytes, .{});
    const root = parsed.value;
    if (root != .object or root.object.get("protocol") == null or root.object.get("request_id") == null) return error.InvalidEnvelope;
    const protocol = root.object.get("protocol").?;
    const id = root.object.get("request_id").?;
    if (protocol != .integer or protocol.integer != 1 or id != .integer or id.integer < 0 or @as(u64, @intCast(id.integer)) != model.request_id) return error.WrongEnvelope;
    if (!flag(root, "ok")) {
        const failure = root.object.get("error") orelse return error.MissingError;
        model.status_buffer.set(string(failure, "message"));
        return;
    }
    const data = root.object.get("data") orelse return error.MissingData;
    if (data != .object) return error.InvalidData;
    if (data.object.get("profiles")) |names| {
        if (names != .array or names.array.items.len > 16) return error.InvalidProfiles;
        var rows: [16]Profile = @splat(.{});
        for (names.array.items, 0..) |name, i| {
            if (name != .string) return error.InvalidProfiles;
            rows[i].index = i + 3;
            try copyBounded(&rows[i].name_buffer, name.string);
        }
        try copyBounded(&model.revision, string(data, "revision"));
        model.profile_rows = rows;
        model.profile_count = names.array.items.len;
    }
    try copyBounded(&model.preview_bytes, string(data, "preview"));
    if (data.object.get("fields")) |fields| {
        if (fields != .array or fields.array.items.len > model.fields.len) return error.TooManyFields;
        // Parse into a separate draft so a malformed reply never partially replaces edits.
        const next = try allocator.create([64]Field);
        next.* = @splat(.{});
        for (fields.array.items, 0..) |field, i| {
            var f = &next[i];
            f.index = i;
            try copyBounded(&f.key_buffer, string(field, "key"));
            try copyBounded(&f.label_buffer, string(field, "label"));
            try copyBounded(&f.help_buffer, string(field, "help"));
            f.kind = std.meta.stringToEnum(@TypeOf(f.kind), string(field, "kind")) orelse return error.UnknownKind;
            const page = string(field, "page");
            f.page = if (std.mem.eql(u8, page, "Appearance")) .appearance else if (std.mem.eql(u8, page, "Behavior")) .behavior else if (std.mem.eql(u8, page, "Sound & manners")) .sound else if (std.mem.eql(u8, page, "Platform & status")) .platform else .general;
            f.nullable = std.mem.eql(u8, f.key(), "colors.goose_shade") or std.mem.eql(u8, f.key(), "colors.goose_wing") or std.mem.eql(u8, f.key(), "colors.goose_orange_dark");
            const value = field.object.get("value") orelse return error.MissingValue;
            const display = if (value == .string) value.string else if (value == .null) "" else try std.json.Stringify.valueAlloc(allocator, value, .{});
            try copyBounded(&f.value_buffer, display);
            f.original.set(display);
        }
        try copyBounded(&model.revision, string(data, "revision"));
        model.has_undo = model.requested == .profile and model.profile_action == .apply and model.field_count == fields.array.items.len;
        if (model.has_undo) {
            for (model.fields[0..model.field_count], 0..) |f, i| {
                if (!std.mem.eql(u8, f.key(), next[i].key())) model.has_undo = false;
                model.previous[i] = f.original;
            }
        }
        model.fields = next.*;
        model.field_count = fields.array.items.len;
        model.version.set(string(data, "version"));
        model.loaded = true;
    }
    if (data.object.get("runtime")) |runtime| {
        const runtime_error = string(runtime, "error");
        model.known = flag(runtime, "available");
        model.running = flag(runtime, "running");
        const description = if (runtime_error.len > 0)
            try std.fmt.allocPrint(allocator, "Goose status unavailable\n{s}\nSettings remain editable. Refresh to try again.", .{runtime_error})
        else
            try std.fmt.allocPrint(allocator, "Goose: {s}\nDesktop: {s}\nOverlay: {s}  |  Sound: {s}\nCursor: {s}  |  Window rides: {s}\nNotes and memes: {s}\nFullscreen observation: {s}  |  Do not disturb: {s}\nAccessibility: {s}", .{
                if (flag(runtime, "running")) "running" else "stopped", string(runtime, "platform"), string(runtime, "overlay"), string(runtime, "audio"), string(runtime, "cursor"), string(runtime, "windows"), string(runtime, "notes_and_memes"), if (string(runtime, "fullscreen").len > 0) string(runtime, "fullscreen") else "unprobed", if (string(runtime, "dnd").len > 0) string(runtime, "dnd") else "unprobed", string(runtime, "accessibility"),
            });
        if (runtime.object.get("session")) |session| {
            if (session == .object) {
                model.runtime_buffer.set(try std.fmt.allocPrint(allocator, "{s}\nDisplay: {s}\nSession reports: {s}\nNote placement: {s}", .{
                    description, string(session, "backend"), string(session, "desktop_hint"), string(session, "prop_positioning"),
                }));
            } else model.runtime_buffer.set(description);
        } else model.runtime_buffer.set(description);
    }
    if (data.object.get("updates")) |updates| {
        model.update_available = flag(updates, "available");
        model.update_managed = flag(updates, "managed");
        model.update_buffer.set(string(updates, "message"));
    }
    if (data.object.get("integrations")) |integrations| {
        model.integration_supported = flag(integrations, "supported");
        model.kde_installed = flag(integrations, "installed");
        model.pointer_request_available = false;
        model.pointer_cancel_available = false;
        model.pointer_buffer.set("");
        const detail = string(integrations, "description");
        if (integrations == .object) {
            if (integrations.object.get("pointer")) |pointer| {
                model.pointer_request_available = flag(pointer, "can_request");
                model.pointer_cancel_available = flag(pointer, "can_cancel");
                model.pointer_buffer.set(string(pointer, "description"));
            }
            if (integrations.object.get("capabilities")) |caps| {
                if (caps == .object) {
                    model.integration_buffer.set(try std.fmt.allocPrint(allocator, "{s}\nWindow observation: {s} | Movement: {s}\nPointer observation: {s} | Control: {s}\nFullscreen: {s} | Do not disturb: {s}\nAnimated prop placement: {s}", .{
                        detail,                          string(caps, "windows"),    string(caps, "movement"), string(caps, "pointer_observation"),
                        string(caps, "pointer_control"), string(caps, "fullscreen"), string(caps, "dnd"),      string(caps, "prop_positioning"),
                    }));
                } else model.integration_buffer.set(detail);
            } else model.integration_buffer.set(detail);
        }
    }
    if (data.object.get("sway")) |sway| {
        model.sway_supported = flag(sway, "supported");
        model.sway_installed = flag(sway, "installed");
        const detail = string(sway, "description");
        model.sway_buffer.set(detail);
        if (sway == .object) {
            if (sway.object.get("capabilities")) |caps| {
                if (caps == .object) {
                    model.sway_buffer.set(try std.fmt.allocPrint(allocator, "{s}\nWindow observation: {s} | Fullscreen: {s}\nMovement: {s} | Pointer control: {s}\nOwned notes use normal desktop placement.", .{
                        detail, string(caps, "windows"), string(caps, "fullscreen"), string(caps, "movement"), string(caps, "pointer_control"),
                    }));
                }
            }
        }
    }
    if (data.object.get("hyprland")) |hyprland| {
        model.hyprland_supported = flag(hyprland, "supported");
        model.hyprland_installed = flag(hyprland, "installed");
        const detail = string(hyprland, "description");
        model.hyprland_buffer.set(detail);
        if (hyprland == .object) {
            if (hyprland.object.get("capabilities")) |caps| {
                if (caps == .object) {
                    model.hyprland_buffer.set(try std.fmt.allocPrint(allocator, "{s}\nWindow observation: {s} | Fullscreen: {s}\nMovement: {s} | Pointer control: {s}\nOwned notes use normal desktop placement.", .{
                        detail, string(caps, "windows"), string(caps, "fullscreen"), string(caps, "movement"), string(caps, "pointer_control"),
                    }));
                }
            }
        }
    }
    if (data.object.get("gnome")) |gnome| {
        model.gnome_supported = flag(gnome, "supported");
        model.gnome_installed = flag(gnome, "installed");
        const detail = string(gnome, "description");
        model.gnome_buffer.set(detail);
        if (gnome == .object) {
            if (gnome.object.get("capabilities")) |caps| {
                if (caps == .object) {
                    model.gnome_buffer.set(try std.fmt.allocPrint(allocator, "{s}\nWindow and user-drag observations: {s} | Fullscreen: {s}\nMovement: {s} | Pointer control: {s}\nOwned-note positioning: {s}.", .{
                        detail, string(caps, "windows"), string(caps, "fullscreen"), string(caps, "movement"), string(caps, "pointer_control"), string(caps, "prop_positioning"),
                    }));
                }
            }
        }
    }
    model.accepted = true;
    const profile_error = string(data, "profile_error");
    if (profile_error.len > 0) {
        model.profile_count = 0;
        model.status_buffer.set(profile_error);
        return;
    }
    const message = string(data, "message");
    const warning = string(data, "warning");
    const restart = data.object.get("restart_required");
    model.status_buffer.set(try std.fmt.allocPrint(allocator, "{s}{s}{s}{s}", .{
        if (message.len > 0) message else "Ready.",                                                                                                 if (warning.len > 0) " Warning: " else "", warning,
        if (restart != null and restart.? == .array and restart.?.array.items.len > 0) " Restart required for the desktop session change." else "",
    }));
}
fn copyBounded(buffer: anytype, value: []const u8) !void {
    if (value.len > buffer.storage.len) return error.ValueTooLong;
    buffer.set(value);
}

fn menuCommand(name: []const u8) ?Msg {
    if (std.mem.eql(u8, name, "goose.quit")) return .quit;
    if (std.mem.eql(u8, name, "goose.save")) return .save;
    return null;
}

fn appearanceChanged(appearance: native_sdk.Appearance) ?Msg {
    return .{ .system_appearance = appearance };
}

// Only the native host knows the selected system accent. Resolve on
// appearance changes in the main-thread view lifecycle, never in the engine.
extern fn goose_macos_accent() u32;
fn systemAccent() canvas.Color {
    if (!mac) return canvas.Color.rgb8(252, 121, 39);
    const rgb: u32 = if (@import("builtin").is_test) 0x007aff else goose_macos_accent();
    return canvas.Color.rgb8(@truncate(rgb >> 16), @truncate(rgb >> 8), @truncate(rgb));
}

pub fn designTokens(model: *const Model) canvas.DesignTokens {
    const appearance = model.system_appearance;
    const scheme: canvas.ColorScheme = if (appearance.color_scheme == .dark) .dark else .light;
    var tokens = canvas.DesignTokens.theme(.{
        .color_scheme = scheme,
        .contrast = if (appearance.high_contrast) .high else .standard,
        .reduce_motion = appearance.reduce_motion,
    });
    if (!appearance.high_contrast) {
        tokens = tokens.withOverrides(canvas.accentOverrides(systemAccent(), scheme));
        if (mac) {
            const dark = scheme == .dark;
            tokens.colors.background = if (dark) canvas.Color.rgb8(30, 30, 32) else canvas.Color.rgb8(245, 245, 247);
            tokens.colors.surface = if (dark) canvas.Color.rgb8(42, 42, 45) else canvas.Color.rgb8(255, 255, 255);
            tokens.colors.surface_subtle = if (dark) canvas.Color.rgb8(38, 38, 43) else canvas.Color.rgb8(235, 235, 240);
            tokens.controls.panel.background = tokens.colors.surface;
            tokens.controls.button_primary.disabled_background = tokens.colors.surface_subtle;
            tokens.controls.button_primary.disabled_foreground = tokens.colors.text_muted;
            tokens.controls.button_primary.active_foreground = canvas.Color.rgb8(255, 255, 255);
            tokens.controls.panel.stroke_width = 0;
            tokens.controls.list_item = .{
                .active_background = if (dark) canvas.Color.rgb8(62, 62, 69) else canvas.Color.rgb8(211, 212, 220),
                .hover_background = if (dark) canvas.Color.rgb8(49, 49, 54) else canvas.Color.rgb8(225, 225, 230),
                .radius = 8,
            };
            tokens.controls.search_field = .{
                .background = if (dark) canvas.Color.rgb8(71, 71, 77) else canvas.Color.rgb8(216, 216, 222),
                .radius = 14,
                .stroke_width = 0,
            };
            tokens.controls.button_secondary.background = if (dark) canvas.Color.rgb8(67, 67, 72) else canvas.Color.rgb8(237, 237, 240);
            tokens.controls.switch_control.foreground = canvas.Color.rgb8(255, 255, 255);
            tokens.controls.switch_control.background = if (dark) canvas.Color.rgb8(91, 91, 96) else canvas.Color.rgb8(189, 189, 194);
            tokens.radius.md = 7;
            tokens.radius.lg = 9;
        }
    }
    tokens.typography.font_id = body_font;
    tokens.typography.bold_font_id = heading_font;
    tokens.typography.button_font_id = body_font;
    // A Windows notch arrives as 40 logical pixels. Start with a small step,
    // then settle the short tail in about a quarter second. SDK defaults decay
    // by only 14% PER SECOND, which sends a single notch to the page boundary.
    tokens.scroll = .{
        .wheel_multiplier = if (appearance.reduce_motion) 1 else 0.25,
        .wheel_velocity_scale = if (appearance.reduce_motion) 0 else 80,
        .deceleration_per_second = 0.00000001523, // exp(-18), independent of frame rate.
        .stop_velocity = 8,
    };
    return tokens;
}

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(std.heap.page_allocator);
    defer std.heap.page_allocator.free(args);
    if (args.len == 2 and std.mem.eql(u8, args[1], "--version")) {
        std.debug.print("honk300-settings {s}\n", .{version});
        return;
    }
    if (@import("builtin").os.tag == .linux and args.len == 2 and std.mem.eql(u8, args[1], "--owned-props")) {
        comptime {
            if (@import("builtin").os.tag == .linux) @export(&owned_props.decode, .{ .name = "honk_props_decode" });
        }
        return owned_props.run();
    }
    // The app struct (and any real Model) is multi-MB: `create`
    // heap-allocates and constructs everything in place, so neither
    // ever rides the stack. Mutate `app_state.model` through the
    // pointer before running if boot state is not the default.
    const app_state = try SettingsApp.create(std.heap.page_allocator, .{
        .name = "honk300-settings",
        .scene = shell_scene,
        .canvas_label = canvas_label,
        .update_fx = update,
        .init_fx = boot,
        .tokens_fn = designTokens,
        .on_appearance = appearanceChanged,
        .on_command = menuCommand,
        .fonts = &fonts,
        .view = CompiledView.build,
        .markup = if (dev) .{ .source = app_markup, .watch_path = "src/app.native", .io = init.io } else null,
    });
    defer app_state.destroy();
    const executable = try std.process.executablePathAlloc(init.io, std.heap.page_allocator);
    defer std.heap.page_allocator.free(executable);
    const parent = std.fs.path.dirname(executable) orelse return error.MissingExecutableDirectory;
    const service_name = if (@import("builtin").os.tag == .windows) "honk300.exe" else "honk300";
    const service = try std.fs.path.join(std.heap.page_allocator, &.{ parent, service_name });
    defer std.heap.page_allocator.free(service);
    if (service.len > 2048) return error.ExecutablePathTooLong;
    app_state.model.service.set(service);
    const open_app = args.len > 1 and std.mem.eql(u8, args[1], "--open-app");
    app_state.model.auto_start = open_app;
    const offset: usize = if (open_app) 2 else 1;
    if (args.len > offset) {
        if (args.len != offset + 2 or !std.mem.eql(u8, args[offset], "--config") or args[offset + 1].len > 2048) return error.InvalidArguments;
        app_state.model.config_path.set(args[offset + 1]);
    }

    try runner.runWithOptions(app_state.app(), .{
        .app_name = "honk300-settings",
        .window_title = "Goose",
        .bundle_id = "dev.emmetts.honk300.settings",
        // Inside the signed bundle the native host should use Goose.icns.
        // Do not let the launch directory override the sealed Dock icon.
        .icon_path = if (mac and std.mem.endsWith(u8, parent, ".app/Contents/MacOS")) "" else "assets/launcher/icon.png",
        .default_frame = geometry.RectF.init(0, 0, window_width, window_height),
        .restore_state = false,
        .js_window_api = false,
        .security = .{
            .permissions = &app_permissions,
            .navigation = .{ .allowed_origins = &.{ "zero://inline", "zero://app" } },
        },
    }, init);
}

test {
    _ = @import("tests.zig");
}
