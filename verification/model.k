import std;
import frontend_canvas from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cw_i in 0..2 {
        for v in 0..5 {
            for cl in 0..2 {
                for sw in 0..2 {
                    var c = frontend_canvas::Canvas2D { width: cw_i * 100, height: 100, draw_calls: 0 };
                    let min_v = if cl == 1 { 3 } else { 2 };
                    let exp = cw_i > 0 && sw > 0 && v >= min_v;
                    let r = frontend_canvas::draw_path(c, v, sw, cl == 1);
                    let es = if cl == 1 { v } else { v - 1 };
                    let post = if exp {
                        r.rc == 0 && r.segments == es && c.draw_calls == 1
                    } else {
                        r.rc > 0 && c.draw_calls == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
