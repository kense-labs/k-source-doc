import std;
import source_doc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..8 {
        for pad_i in 0..2 {
            let body = if k == 0 { "" }
                else if k == 1 { "// regular" }
                else if k == 2 { "///" }
                else if k == 3 { "/// hi" }
                else if k == 4 { "// ign\n/// a\n/// bb" }
                else if k == 5 { "///   ok  \nfn f(){}" }
                else if k == 6 { "// a\n// b" }
                else { "/// x\n/// y\n/// z" };
            var buf: u8[>..] = [];
            if pad_i == 1 { buf.append("\n"); }
            buf.append(body);
            let want_l = if k <= 2 || k == 6 { 0 } else if k == 3 || k == 5 { 1 } else if k == 4 { 2 } else { 3 };
            let exp = want_l > 0;
            let r = source_doc::extract_docs(buf[..]);
            let post = if exp { r.rc == 0 && r.doc_lines == want_l && r.total_chars > 0 } else { r.rc == 1 && r.doc_lines == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
