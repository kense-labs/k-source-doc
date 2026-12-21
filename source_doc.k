namespace source_doc;

import std;
import .internal.source_doc_core;

struct DocBlock {
    ok:          bool = false,
    rc:          i64  = 0,
    doc_lines:   i64  = 0,
    total_chars: i64  = 0,
}

inline fn doc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "no_doc_comments_found"; }
    return "unknown_error";
}

inline fn extract_docs(src: const u8[:]) -> DocBlock {
    var pos:   i64 = 0;
    var lines: i64 = 0;
    var chars: i64 = 0;
    while pos < src.len {
        var end = pos;
        while end < src.len && src[end] != 10 { end += 1; }
        let line = trim(src[pos..end]);
        if source_doc_core::is_doc_line(line) {
            let body = trim(source_doc_core::_k_sub(line[..], 3, line.len));
            if body.len > 0 {
                lines += 1;
                chars += body.len;
            }
        }
        pos = end + 1;
    }
    if lines == 0 {
        return DocBlock { ok: false, rc: 1, doc_lines: 0, total_chars: 0 };
    }
    return DocBlock { ok: true, rc: 0, doc_lines: lines, total_chars: chars };
}
