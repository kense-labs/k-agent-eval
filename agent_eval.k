namespace agent_eval;

import std;
import .internal.agent_eval_core;

struct EvalSummary {
    ok:            bool = false,
    rc:            i64  = 0,
    total:         i64  = 0,
    passed:        i64  = 0,
    tool_failures: i64  = 0,
    pass_rate:     f64  = 0.0,
}

inline fn eval_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid eval suite or pass_rate threshold"; }
    return "eval suite pass rate below gate threshold";
}

// outcomes: 1=pass, 0=wrong_answer, -1=tool_failure
inline fn run_eval(outcomes: const i64[:], min_pass_rate: f64) -> EvalSummary {
    let n = outcomes.len;
    if n < 1 || min_pass_rate < 0.0 || min_pass_rate > 1.0 {
        return EvalSummary { ok: false, rc: 1, .. };
    }
    var passed: i64 = 0;
    var tf:     i64 = 0;
    for i in 0..n {
        if outcomes[i] == 1 { passed += 1; }
        else if outcomes[i] == -1 { tf += 1; }
    }
    let rate = agent_eval_core::pass_ratio(passed, n);
    if rate < min_pass_rate {
        return EvalSummary { ok: false, rc: 2, total: n, passed: passed, tool_failures: tf, pass_rate: rate };
    }
    return EvalSummary { ok: true, rc: 0, total: n, passed: passed, tool_failures: tf, pass_rate: rate };
}
