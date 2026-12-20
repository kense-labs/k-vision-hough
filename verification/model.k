import std;
import vision_hough from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let xs = [0, 1, 2];
    for mv in 1..5 {
        for m in 0..3 {
            let ys = [1, m + 1, 2 * m + 1];
            let res = vision_hough::detect_lines(xs[..], ys[..], mv);
            let expected = mv >= 2;
            let post = if expected {
                res.rc == 0 && res.votes == 3 && res.found == (3 >= mv) && res.slope == m && res.intercept == 1
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
