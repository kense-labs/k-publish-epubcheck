namespace core;

import std;

fn is_epub_mime(m: const u8[:]) -> bool {
    return m == "application/epub+zip";
}
