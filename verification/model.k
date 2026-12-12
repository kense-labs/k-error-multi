import std;
import error_multi from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0; for depth in 1..6 { for prefix in 3 { for cap in 8 { for fault in 3 {
        var frames: error_multi::Frame[>..] = []; var out: error_multi::Frame[>..] = [];
        for p in prefix { out.push(error_multi::Frame { code: 42, message: "keep", .. }); }
        for i in depth { frames.push(error_multi::Frame { code: i + 1, message: "cause", line: i, cause: i - 1, .. }); }
        if fault == 1 { frames[depth - 1].cause = depth - 1; } if fault == 2 { frames[depth - 1].code = 0; }
        let rc = error_multi::combine_errors(frames, cap, out); let want = fault == 0 && depth + prefix <= cap;
        var ok = out.len == prefix && rc == (if depth + prefix > cap { 3 } else { if fault == 1 { 2 } else { 1 } });
        if want { ok = out.len == prefix + depth && error_multi::root_index(out, out.len - 1) == prefix;
            if ok { for i in depth { let f = out[prefix + i]; if f.code != i + 1 || f.line != i || f.cause != (if i == 0 { -1 } else { prefix + i - 1 }) { ok = false; } } } }
        if prefix > 0 && out[0].code != 42 { ok = false; }
        law(k, want, rc == 0, ok); k += 1;
    } } } }
}
