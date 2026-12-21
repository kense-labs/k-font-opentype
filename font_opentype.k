namespace font_opentype;

import std;
import .internal.font_opentype_core;

struct RunLayout {
    ok:          bool = false,
    rc:          i64  = 0,
    glyph_count: i64  = 0,
    ligatures:   i64  = 0,
    advance:     i64  = 0,
}

inline fn opentype_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_advance_or_empty_run"; }
    return "unknown_error";
}

inline fn layout_run(run: const u8[:], base_adv: i64, enable_liga: bool) -> RunLayout {
    if run.len == 0 || base_adv <= 0 {
        return RunLayout { ok: false, rc: 1, .. };
    }
    var glyphs: i64 = 0;
    var ligas:  i64 = 0;
    var i:      i64 = 0;
    while i < run.len {
        if enable_liga && font_opentype_core::is_ligature(run, i) {
            glyphs += 1;
            ligas += 1;
            i += 2;
        } else {
            glyphs += 1;
            i += 1;
        }
    }
    return RunLayout { ok: true, rc: 0, glyph_count: glyphs, ligatures: ligas, advance: glyphs * base_adv };
}
