import std;
import publish_epubcheck from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mimes: const u8[:][2] = ["application/epub+zip", "text/plain"];
    let opfs:  const bool[2]  = [false, true];
    let miss:  const i64[2]   = [0, 1];
    let chs:   const i64[2]   = [0, 5];
    for mi in 0..2 {
        for oi in 0..2 {
            for ai in 0..2 {
                for ci in 0..2 {
                    let exp = mi == 0 && opfs[oi] && miss[ai] == 0 && chs[ci] > 0;
                    let r = publish_epubcheck::check_assets(mimes[mi], opfs[oi], chs[ci], miss[ai]);
                    let post = if exp { r.rc == 0 && r.spine_chapters == 5 } else { r.rc > 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
