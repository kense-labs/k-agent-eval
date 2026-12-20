import std;
import agent_eval from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ths = [0.5, 0.75, 1.0];
    for p_cnt in 0..5 {
        var o: i64[>..] = [];
        for i in 0..4 { o.push(if i < p_cnt { 1 } else { -1 }); }
        for ti in 0..3 {
            let th = ths[ti];
            let res = agent_eval::run_eval(o[..], th);
            let rate = (p_cnt * 1.0) / 4.0;
            let expected = rate >= th;
            let post = if expected {
                res.rc == 0 && res.passed == p_cnt && res.tool_failures == 4 - p_cnt
            } else {
                res.rc == 2 && res.passed == p_cnt
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
