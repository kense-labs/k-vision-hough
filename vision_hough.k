namespace vision_hough;

import std;
import .internal.vision_hough_core;

struct HoughLine {
    ok:        bool = false,
    rc:        i64  = 0,
    found:     bool = false,
    slope:     i64  = 0,
    intercept: i64  = 0,
    votes:     i64  = 0,
}

inline fn hough_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "need at least 2 points and min_votes >= 2";
}

// Searches discrete integer slope in [-3, 3] and intercept in [-4, 4]
inline fn detect_lines(xs: const i64[:], ys: const i64[:], min_votes: i64) -> HoughLine {
    let n = xs.len;
    if n < 2 || ys.len != n || min_votes < 2 {
        return HoughLine { ok: false, rc: 1, .. };
    }
    var best_v: i64 = 0;
    var best_m: i64 = 0;
    var best_b: i64 = 0;
    for m in -3..4 {
        for b in -4..5 {
            let v = vision_hough_core::count_line_votes(xs, ys, m, b);
            if v > best_v {
                best_v = v;
                best_m = m;
                best_b = b;
            }
        }
    }
    return HoughLine {
        ok:        true,
        rc:        0,
        found:     best_v >= min_votes,
        slope:     best_m,
        intercept: best_b,
        votes:     best_v,
    };
}
