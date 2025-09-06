const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const exe = b.addExecutable(.{
        .name = "exe",
        .root_module = b.createModule(.{
            .root_source_file = b.path("main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{.{
                .name = "renderer",
                .module = b.createModule(.{
                    .root_source_file = @import("ZTT").templateRenderer(
                        b,
                        b.dependency("ZTT", .{}),
                        b.path("main.ztt"),
                    ),
                }),
            }},
        }),
    });
    const run_step = b.step("run", "run exe");
    const run_exe = b.addRunArtifact(exe);
    run_step.dependOn(&run_exe.step);
}
