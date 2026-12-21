namespace vision_hough_core;

import std;

inline fn count_line_votes(xs: const i64[:], ys: const i64[:], slope: i64, intercept: i64) -> i64 {
    var v: i64 = 0;
    for i in 0..xs.len {
        if ys[i] == slope * xs[i] + intercept { v += 1; }
    }
    return v;
}
