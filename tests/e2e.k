import std;
import mail_attachment from "..";

fn main() {
    // 01: save safe PDF attachment at exact limit
    var out: u8[>..] = [];
    let r1 = mail_attachment::save_part("invoice.pdf", 4096, 4096, out);
    assert(r1.ok && r1.saved_bytes == 4096 && out[..] == "invoice.pdf");

    // 02: diagnostics for traversal, .EXE executable, oversized attachment
    var keep = str("keep");
    let e1 = mail_attachment::save_part("../etc/shadow", 10, 4096, keep);
    assert(!e1.ok && e1.rc == 1 && mail_attachment::attachment_diagnostic(e1.rc) == "unsafe_attachment_filename" && keep[..] == "keep");
    let e2 = mail_attachment::save_part("run.EXE", 10, 4096, keep);
    assert(!e2.ok && e2.rc == 2 && mail_attachment::attachment_diagnostic(e2.rc) == "blocked_executable_extension");
    let e3 = mail_attachment::save_part("big.zip", 4097, 4096, keep);
    assert(!e3.ok && e3.rc == 3 && mail_attachment::attachment_diagnostic(e3.rc) == "attachment_size_limit_exceeded");

    // 03: zero-byte safe attachment
    let r0 = mail_attachment::save_part("empty.txt", 0, 100, out);
    assert(r0.ok && r0.saved_bytes == 0);
    // diagnostic coverage
    assert(mail_attachment::attachment_diagnostic(0) == "ok");
    assert(mail_attachment::attachment_diagnostic(1) == "unsafe_attachment_filename");
    assert(mail_attachment::attachment_diagnostic(2) == "blocked_executable_extension");
    assert(mail_attachment::attachment_diagnostic(3) == "attachment_size_limit_exceeded");
    assert(mail_attachment::attachment_diagnostic(99) == "unknown_attachment_error");
    assert(mail_attachment::attachment_diagnostic(-1) == "unknown_attachment_error");
    print("E2E OK");
}
