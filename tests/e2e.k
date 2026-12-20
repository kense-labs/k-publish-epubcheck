import std;
import publish_epubcheck from "..";

fn main() {
    let ok = publish_epubcheck::check_assets("application/epub+zip", true, 12, 0);
    assert(ok.ok && ok.spine_chapters == 12);

    let miss = publish_epubcheck::check_assets("application/epub+zip", true, 12, 2);
    assert(!miss.ok && miss.rc == 3);
    assert(publish_epubcheck::epubcheck_diagnostic(miss.rc) == "missing_referenced_epub_assets");

    let e1 = publish_epubcheck::check_assets("text/plain", true, 12, 0);
    assert(!e1.ok && e1.rc == 1);
    let e2 = publish_epubcheck::check_assets("application/epub+zip", false, 12, 0);
    assert(!e2.ok && e2.rc == 2);
    let e4 = publish_epubcheck::check_assets("application/epub+zip", true, 0, 0);
    assert(!e4.ok && e4.rc == 4);
    assert(publish_epubcheck::epubcheck_diagnostic(0) == "ok");
    assert(publish_epubcheck::epubcheck_diagnostic(1) == "invalid_epub_mimetype");
    assert(publish_epubcheck::epubcheck_diagnostic(2) == "missing_opf_package_manifest");
    assert(publish_epubcheck::epubcheck_diagnostic(4) == "empty_epub_spine");
    print("E2E OK");
}
