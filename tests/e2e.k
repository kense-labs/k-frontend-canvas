import std;
import frontend_canvas from "..";

fn main() {
    var c = frontend_canvas::Canvas2D { width: 200, height: 100, draw_calls: 0 };
    let r = frontend_canvas::draw_path(c, 4, 2, true);
    assert(r.ok && r.segments == 4 && c.draw_calls == 1);

    let bad = frontend_canvas::draw_path(c, 2, 2, true);
    assert(!bad.ok && bad.rc == 2 && c.draw_calls == 1);
    assert(frontend_canvas::canvas_diagnostic(bad.rc) == "insufficient_path_vertices");

    let open = frontend_canvas::draw_path(c, 3, 1, false);
    assert(open.ok && open.segments == 2);
    assert(frontend_canvas::canvas_diagnostic(0) == "ok");
    assert(frontend_canvas::canvas_diagnostic(1) == "zero_canvas_surface");
    assert(frontend_canvas::canvas_diagnostic(2) == "insufficient_path_vertices");
    assert(frontend_canvas::canvas_diagnostic(99) == "unknown_error");
    var cov_s_1 = frontend_canvas::Canvas2D { width: 0, height: 100, draw_calls: 0 };
    let cov_r_1 = frontend_canvas::draw_path(cov_s_1, 4, 2, true);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
