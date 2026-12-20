import std;
import publish_epubcheck from "..";

fn main() {
    let ok = publish_epubcheck::check_assets("application/epub+zip", true, 12, 0);
    assert(ok.ok && ok.spine_chapters == 12);

    let miss = publish_epubcheck::check_assets("application/epub+zip", true, 12, 2);
    assert(!miss.ok && miss.rc == 3);
    assert(publish_epubcheck::epubcheck_diagnostic(miss.rc) == "missing_referenced_epub_assets");
    print("E2E OK");
}
