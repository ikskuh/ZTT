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
    b: *std.Build,
    template_renderer_mod: *std.Build.Module,
    ztt_file_path: std.Build.LazyPath,
) *std.Build.Module {
    const tool = b.addExecutable(.{
        .name = "template-renderer",
        .root_module = template_renderer_mod,
    });
    const run_tool = b.addRunArtifact(tool);
    run_tool.addFileArg(ztt_file_path);
    return b.createModule(.{
        .root_source_file = run_tool.addOutputFileArg("renderer.zig"),
    });
}
