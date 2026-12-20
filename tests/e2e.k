import std;
import vision_hough from "..";

fn main() {
    // y = 2x + 1 at x=0,1,2,3 plus noise point (1, 9)
    let xs = [0, 1, 2, 3, 1];
    let ys = [1, 3, 5, 7, 9];
    let r = vision_hough::detect_lines(xs[..], ys[..], 3);
    assert(r.ok && r.found && r.slope == 2 && r.intercept == 1 && r.votes == 4);

    let bad = vision_hough::detect_lines(xs[..], ys[..], 1);
    assert(!bad.ok && bad.rc == 1);
    assert(vision_hough::hough_diagnostic(bad.rc) == "need at least 2 points and min_votes >= 2");
    print("E2E OK");
}
