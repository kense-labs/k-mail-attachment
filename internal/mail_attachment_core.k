namespace mail_attachment_core;
import std;

inline fn ends_ci(s: const u8[:], suf: const u8[:]) -> bool {
    if suf.len > s.len { return false; }
    let off = s.len - suf.len;
    for i in suf.len {
        var a = s[off + i]; var b = suf[i];
        if a >= 65 && a <= 90 { a += 32; }
        if b >= 65 && b <= 90 { b += 32; }
        if a != b { return false; }
    }
    return true;
}

inline fn safe_filename(name: const u8[:]) -> bool {
    if name.len == 0 || name.len > 128 || name == "." || name == ".." { return false; }
    for i in name.len {
        let c = name[i];
        if c == 47 || c == 92 || c == 0 || c == 10 || c == 13 { return false; }
    }
    return true;
}

inline fn blocked_ext(name: const u8[:]) -> bool {
    return ends_ci(name, ".exe") || ends_ci(name, ".bat") || ends_ci(name, ".sh") || ends_ci(name, ".cmd");
}
