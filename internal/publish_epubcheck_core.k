namespace publish_epubcheck_core;

import std;

inline fn is_epub_mime(m: const u8[:]) -> bool {
    return m == "application/epub+zip";
}
