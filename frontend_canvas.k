namespace frontend_canvas;

import std;
import .internal.frontend_canvas_core;

struct Canvas2D {
    width:      i64 = 300,
    height:     i64 = 150,
    draw_calls: i64 = 0,
}

struct DrawResult {
    ok:         bool = false,
    rc:         i64  = 0,
    segments:   i64  = 0,
    draw_calls: i64  = 0,
}

inline fn canvas_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "zero_canvas_surface"; }
    if rc == 2 { return "insufficient_path_vertices"; }
    return "unknown_error";
}

inline fn draw_path(c: Canvas2D&, vertices: i64, stroke_w: i64, closed: bool) -> DrawResult {
    if c.width <= 0 || c.height <= 0 || stroke_w <= 0 {
        return DrawResult { ok: false, rc: 1, draw_calls: c.draw_calls, .. };
    }
    if vertices < frontend_canvas_core::min_vertices(closed) {
        return DrawResult { ok: false, rc: 2, draw_calls: c.draw_calls, .. };
    }
    let segments = if closed { vertices } else { vertices - 1 };
    c.draw_calls += 1;
    return DrawResult { ok: true, rc: 0, segments: segments, draw_calls: c.draw_calls };
}
