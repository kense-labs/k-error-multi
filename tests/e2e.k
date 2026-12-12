import std;
import error_multi from "..";
fn main() {
    var single = [error_multi::Frame { code: 2, message: "missing", .. }];
    var chain = [error_multi::Frame { code: 5, message: "read", file: "a.k", line: 7, column: 4, .. }, error_multi::Frame { code: 8, message: "decode", cause: 0, .. }, error_multi::Frame { code: 9, message: "load", cause: 1, .. }];
    var batch: error_multi::Frame[>..] = [];
    assert(error_multi::combine_errors(single[..], 4, batch) == 0 && batch[0].message[..] == "missing");
    assert(error_multi::combine_errors(chain[..], 4, batch) == 0 && error_multi::root_index(batch, 3) == 1 && batch[1].line == 7 && batch[1].column == 4);
    assert(error_multi::multi_diagnostic(error_multi::combine_errors(single[..], 4, batch)) == "frame limit" && batch.len == 4);
    chain[1].cause = 2; assert(error_multi::combine_errors(chain[..], 7, batch) == 2 && batch[2].cause == 1 && chain[0].code == 5);
    chain[1].cause = 0; var b: error_multi::Frame[>..] = []; assert(error_multi::combine_errors(chain[..], 3, b) == 0 && error_multi::root_index(b, 2) == 0);
    chain[0].message = "changed"; assert(batch[1].message[..] == "read" && b[0].message[..] == "read");
    print("E2E OK");
}
