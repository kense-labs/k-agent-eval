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

    let b1 = agent_eval::run_eval(o[..], 1.5);
    assert(!b1.ok && b1.rc == 1);
    assert(agent_eval::eval_diagnostic(0) == "ok");
    assert(agent_eval::eval_diagnostic(1) == "invalid eval suite or pass_rate threshold");
    print("E2E OK");
}
