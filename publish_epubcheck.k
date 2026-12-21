namespace publish_epubcheck;

import std;
import .internal.publish_epubcheck_core;

struct EpubReport {
    ok:             bool = false,
    rc:             i64  = 0,
    spine_chapters: i64  = 0,
}

inline fn epubcheck_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_epub_mimetype"; }
    if rc == 2 { return "missing_opf_package_manifest"; }
    if rc == 3 { return "missing_referenced_epub_assets"; }
    return "empty_epub_spine";
}

inline fn check_assets(mimetype: const u8[:], has_opf: bool, spine_chapters: i64, missing_assets: i64) -> EpubReport {
    if !publish_epubcheck_core::is_epub_mime(mimetype) {
        return EpubReport { ok: false, rc: 1, .. };
    }
    if !has_opf {
        return EpubReport { ok: false, rc: 2, .. };
    }
    if missing_assets > 0 {
        return EpubReport { ok: false, rc: 3, .. };
    }
    if spine_chapters <= 0 {
        return EpubReport { ok: false, rc: 4, .. };
    }
    return EpubReport { ok: true, rc: 0, spine_chapters: spine_chapters };
}
