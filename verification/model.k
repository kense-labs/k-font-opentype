import std;
import font_opentype from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for s_i in 0..4 {
        for adv_i in 0..2 {
            for lg in 0..2 {
                let s: const u8[:] = if s_i == 0 { "" } else if s_i == 1 { "abc" } else if s_i == 2 { "fi" } else { "fifl" };
                let adv = if adv_i == 0 { 0 } else { 10 };
                let liga = lg == 1;
                let exp = s.len > 0 && adv > 0;
                let r = font_opentype::layout_run(s, adv, liga);
                let el = if !liga || s_i <= 1 { 0 } else if s_i == 2 { 1 } else { 2 };
                let eg = s.len - el;
                let post = if exp {
                    r.rc == 0 && r.ligatures == el && r.glyph_count == eg && r.advance == eg * adv
                } else {
                    r.rc == 1 && r.glyph_count == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
