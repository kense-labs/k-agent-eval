import std;
import math;
import agent_eval from "..";

fn main() {
    let o = [1, 1, 0, -1];
    let r = agent_eval::run_eval(o[..], 0.5);
    assert(r.ok && r.passed == 2 && r.tool_failures == 1 && abs(r.pass_rate - 0.5) < 1.0e-12);

    let fail = agent_eval::run_eval(o[..], 0.75);
    assert(!fail.ok && fail.rc == 2);
    assert(agent_eval::eval_diagnostic(fail.rc) == "eval suite pass rate below gate threshold");
    print("E2E OK");
}
