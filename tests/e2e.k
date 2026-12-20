import std;
import font_opentype from "..";

fn main() {
    let r = font_opentype::layout_run("fifteen", 10, true);
    assert(r.ok && r.ligatures == 1 && r.glyph_count == 6 && r.advance == 60);

    let bad = font_opentype::layout_run("", 10, true);
    assert(!bad.ok && bad.rc == 1);
    assert(font_opentype::opentype_diagnostic(bad.rc) == "invalid_advance_or_empty_run");

    let off = font_opentype::layout_run("fifteen", 10, false);
    assert(off.ok && off.ligatures == 0 && off.glyph_count == 7 && off.advance == 70);
    print("E2E OK");
}
