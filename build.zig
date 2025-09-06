const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const mod = b.addModule("template-renderer", .{
        .root_source_file = b.path("src/template-renderer.zig"),
        .target = target,
    });
    const tool = b.addExecutable(.{
        .name = "template-renderer",
        .root_module = mod,
    });
    // install is necessary to avoid panic: unable to find artifact
    // 'template-renderer' in templateRenderer()
    b.installArtifact(tool);
    const run_tool = b.addRunArtifact(tool);
    if (b.args) |args| run_tool.addArgs(args);
    const tool_step = b.step(
        "run",
        "run template renderer.  arguments: <input_path> <output_path>.",
    );
    tool_step.dependOn(&run_tool.step);
}

pub fn templateRenderer(
    b: *std.Build,
    ztt: *std.Build.Dependency,
    ztt_source_path: std.Build.LazyPath,
) std.Build.LazyPath {
    const run = b.addRunArtifact(ztt.artifact("template-renderer"));
    run.addFileArg(ztt_source_path);
    return run.addOutputFileArg("renderer.zig");
}
