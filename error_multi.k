namespace error_multi;
import std;
// A chain is stored root first. Cause points to an earlier frame or -1.
// Zero line and column mean that the source position is unavailable.
struct Frame { code: i64, message: u8[..255], file: u8[..127] = "", line: i64 = 0, column: i64 = 0, cause: i64 = -1 }
fn multi_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "invalid frame"; } if rc == 2 { return "invalid cause"; } return "frame limit"; }
fn validate(frames: const Frame[:]) -> i64 {
    for i in frames.len { let f = frames[i];
        if f.code == 0 || f.message.len == 0 || f.line < 0 || f.column < 0 || (f.line == 0 && f.column != 0) { return 1; }
        if f.cause < -1 || f.cause >= i { return 2; }
    }
    return 0;
}
fn root_index(frames: const Frame[:], at: i64) -> i64 {
    var pos = at; if pos < 0 || pos >= frames.len { return -1; }
    while frames[pos].cause != -1 { let next = frames[pos].cause; if next < 0 || next >= pos { return -1; } pos = next; }
    return pos;
}
// Append a forest, rebasing local cause indices. The limit covers the full output.
fn combine_errors(frames: const Frame[:], limit: i64, out: Frame[>..]&) -> i64 {
    if limit < out.len || frames.len > limit - out.len { return 3; }
    let rc = validate(frames); if rc != 0 { return rc; }
    let base = out.len; for f in frames { var copy = f; if copy.cause >= 0 { copy.cause += base; } out.push(copy); }
    return 0;
}
