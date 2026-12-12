//! One-time artwork export. The package builds consume checked-in resources.
//! Run from the repository root as documented in Assets/UI/README.md.
const std = @import("std");
const icon = @import("app_icon");

pub fn main(init: std.process.Init) !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const alloc = arena.allocator();
    const args = try init.minimal.args.toSlice(alloc);
    const cwd = std.Io.Dir.cwd();
    const master = "settings/assets/launcher/Goose.png";
    if (args.len > 2) return error.ExpectedOneSquarePng;
    const input = try cwd.readFileAlloc(init.io, if (args.len == 2) args[1] else master, alloc, .limited(16 * 1024 * 1024));
    const source = switch (try icon.loadSource(alloc, input, .png)) {
        .ok => |image| image,
        .issue => return error.InvalidSquarePng,
    };
    // Keep the original framing for an existing master. The SDK masks and
    // insets a new full-bleed portrait once, before generating smaller sizes.
    const png = if (args.len == 2) blk: {
        const pixels = try icon.renderMacosCanvas(alloc, &source, icon.master_size);
        break :blk try icon.encodePng(alloc, pixels, icon.master_size, icon.master_size);
    } else input;
    const tile = switch (try icon.loadSource(alloc, png, .png)) {
        .ok => |image| image,
        .issue => return error.InvalidMaster,
    };
    const linux = try icon.buildSquarePng(alloc, &tile, 512);
    const windows = try icon.buildIco(alloc, &tile);
    if (args.len == 2) try cwd.writeFile(init.io, .{ .sub_path = master, .data = png });
    try cwd.writeFile(init.io, .{ .sub_path = "settings/assets/launcher/icon.png", .data = linux });
    try cwd.writeFile(init.io, .{ .sub_path = "Assets/UI/honk300-app.ico", .data = windows });
}
