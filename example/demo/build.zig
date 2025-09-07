const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const ztt_dep = b.dependency("ZTT", .{});
    const template_file = @import("ZTT").renderTemplate(
        b,
        ztt_dep,
        b.path("main.ztt"),
    );

    const exe = b.addExecutable(.{
        .name = "exe",
        .root_module = b.createModule(.{
            .root_source_file = b.path("main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{.{
                .name = "template",
                .module = b.createModule(.{ .root_source_file = template_file }),
            }},
        }),
    });
    const run_step = b.step("run", "run exe");
    const run_exe = b.addRunArtifact(exe);
    run_step.dependOn(&run_exe.step);
}
