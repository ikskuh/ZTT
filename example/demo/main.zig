const std = @import("std");
const renderer = @import("renderer");
pub fn main() !void {
    var fwriter = std.fs.File.stdout().writer(&.{});

    const Item = struct {
        name: [:0]const u8,
        weight: f32,
    };

    try renderer.render(&fwriter.interface, .{
        .intro = "This is an introduction to the Zig Text Template system!",
        .list = [_]Item{
            .{ .name = "Flour", .weight = 0.5 },
            .{ .name = "Bottle of water", .weight = 1.1 },
        },
    });
}
