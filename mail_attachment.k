namespace mail_attachment;
import std;
import .internal.mail_attachment_core;

struct SavePartResult {
    ok:          bool = false,
    rc:          i64  = 0,
    saved_bytes: i64  = 0,
}

inline fn attachment_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsafe_attachment_filename"; }
    if rc == 2 { return "blocked_executable_extension"; }
    if rc == 3 { return "attachment_size_limit_exceeded"; }
    return "unknown_attachment_error";
}

inline fn save_part(
    filename:       const u8[:],
    size_bytes:     i64,
    max_bytes:      i64,
    clean_name_out: u8[>..]&,
) -> SavePartResult {
    if !mail_attachment_core::safe_filename(filename) {
        return SavePartResult { ok: false, rc: 1, .. };
    }
    if mail_attachment_core::blocked_ext(filename) {
        return SavePartResult { ok: false, rc: 2, .. };
    }
    if size_bytes < 0 || max_bytes < 0 || size_bytes > max_bytes {
        return SavePartResult { ok: false, rc: 3, .. };
    }
    clean_name_out.clear();
    clean_name_out.append(filename);
    return SavePartResult { ok: true, rc: 0, saved_bytes: size_bytes };
}
