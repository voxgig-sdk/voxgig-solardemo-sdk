// The body codecs this model's points use; generated per model.

const std = @import("std");
const ctxmod = @import("../../core/context.zig");
const binary = @import("../../core/binary.zig");

pub const CODECS = [_][]const u8{};

pub fn encoder(kind: []const u8) ?binary.EncodeFn {
    _ = kind;
    return null;
}

pub fn reader() ?binary.ReadFn {
    return null;
}

// No point of this model sends multipart, so no boundary is drawn.
pub fn multipart_boundary(_: *ctxmod.Context) []const u8 {
    return "";
}
