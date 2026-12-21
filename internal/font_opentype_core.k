namespace font_opentype_core;

inline fn is_ligature(s: const u8[:], i: i64) -> bool {
    if i + 1 >= s.len { return false; }
    return s[i] == 102 && (s[i + 1] == 105 || s[i + 1] == 108); // fi, fl
}
