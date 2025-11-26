const std = @import("std");

pub fn main() !void {
    const n = 16;
    var row: [n + 1]u64 = undefined;
    nthPascalRow(n, &row);
    std.debug.print("Row {} of Pascal's Triangle: {any}", .{ n, row });
}

// This isn't how I would implement this function if left to my own devices,
// but I needed a version that would run in Godbolt.
export fn nthPascalRow(n: usize, row: [*]u64) void {
    row[0] = 1;

    var i: usize = 1;
    while (i <= n) : (i += 1) {
        var j: usize = i;
        while (j >= 1) : (j -= 1) {
            row[j] += row[j - 1];
        }

        row[i] = 1;
    }
}
