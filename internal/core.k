namespace core;

import std;

fn is_doc_line(line: const u8[:]) -> bool {
    return starts_with(line, "///");
}
