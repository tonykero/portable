const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const target_details = target.result;
    const exe_name = b.fmt("{s}-{s}-{s}-main", .{
        @tagName(target_details.cpu.arch),
        @tagName(target_details.os.tag),
        @tagName(target_details.abi),
    });

    const exe = b.addExecutable(.{
        .name = exe_name,
        // Nest the source and settings inside .root_module
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });

    b.installArtifact(exe);
}