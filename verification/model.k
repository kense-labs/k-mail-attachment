import std;
import mail_attachment from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let names = ["doc.pdf", "img.png", "bad.exe", "run.sh", "../a.txt"];
    let szs = [0, 50, 100, 101];
    for ni in 5 {
        for si in 4 {
            var out = str("keep");
            let r = mail_attachment::save_part(names[ni], szs[si], 100, out);
            let exp = ni < 2 && szs[si] <= 100;
            let post = if exp {
                r.rc == 0 && r.saved_bytes == szs[si] && out[..] == names[ni]
            } else {
                r.rc != 0 && out[..] == "keep"
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
