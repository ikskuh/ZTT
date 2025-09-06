const std = @import("std");
pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const template_renderer_mod = b.addModule("template-renderer", .{
        .root_source_file = b.path("src/template-renderer.zig"),
        .target = target,
    });
    _ = template_renderer_mod;
}

pub fn rendererMod(
    /// must be `b.dependency("ZTT", .{}).builder`
    this_build: *std.Build,
    target: std.Build.ResolvedTarget,
    ztt_file_path: std.Build.LazyPath,
) *std.Build.Module {
    const tool = this_build.addExecutable(.{
        .name = "template-renderer",
        .root_module = this_build.createModule(.{
            .root_source_file = this_build.path("src/template-renderer.zig"),
            .target = target,
        }),
    });
    const run_tool = this_build.addRunArtifact(tool);
    run_tool.addFileArg(ztt_file_path);
    return this_build.createModule(.{
        .root_source_file = run_tool.addOutputFileArg("renderer.zig"),
    });
}
