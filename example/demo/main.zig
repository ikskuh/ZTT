const std = @import("std");
const template = @import("template");

pub fn main() !void {
    const Item = struct {
        name: [:0]const u8,
        weight: f32,
    };

    var fwriter = std.fs.File.stdout().writer(&.{});
    try template.render(&fwriter.interface, .{
        .intro = "This is an introduction to the Zig Text Template system!",
        .list = [_]Item{
            .{ .name = "Flour", .weight = 0.5 },
            .{ .name = "Bottle of water", .weight = 1.1 },
        },
    });
}
