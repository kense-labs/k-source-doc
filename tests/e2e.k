import std;
import source_doc from "..";

fn main() {
    let r = source_doc::extract_docs("// private\n/// adds two\n/// ints\nfn add(){}");
    assert(r.ok && r.doc_lines == 2 && r.total_chars == 12);

    let none = source_doc::extract_docs("// only regular comment\nfn f(){}");
    assert(!none.ok && none.rc == 1);
    assert(source_doc::doc_diagnostic(none.rc) == "no_doc_comments_found");
    assert(source_doc::doc_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
