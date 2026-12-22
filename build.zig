const std = @import("std");

pub fn build(b: *std.Build) !void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    std.debug.assert(target.result.os.tag == .windows);

    const ntdll_mod = b.addModule("ntdll", .{
        .target = target,
        .optimize = optimize,

        .root_source_file = b.path("src/root.zig"),
    });
    const ntdll_tests = b.addTest(.{
        .root_module = ntdll_mod,
    });
    const run_ntdll_tests = b.addRunArtifact(ntdll_tests);

    const test_step = b.step("test", "run tests");
    test_step.dependOn(&run_ntdll_tests.step);
}
