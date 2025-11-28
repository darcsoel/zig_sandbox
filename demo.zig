const std = @import("std");

const Timestamp = struct {
    /// The number of seconds since the epoch (this is also a doc comment).
    seconds: i64, // signed so we can represent pre-1970 (not a doc comment)
    /// The number of nanoseconds past the second (doc comment again).
    nanos: u32,

    /// Returns a `Timestamp` struct representing the Unix epoch; that is, the
    /// moment of 1970 Jan 1 00:00:00 UTC (this is a doc comment too).
    pub fn unixEpoch() @This() {
        return .{
            .seconds = 0,
            .nanos = 0,
        };
    }
};

pub fn main() !void {
    try std.fs.File.stdout().writeAll("Hello, World!\n");

    const some_var = Timestamp.unixEpoch();
    std.debug.print("{any}\n", .{some_var});
}

test "check_timestamp" {
    const some_var = Timestamp.unixEpoch();
    try std.testing.expect(some_var.seconds == 0);
    try std.testing.expect(some_var.nanos == 0);
}
