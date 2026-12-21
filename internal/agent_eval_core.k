namespace agent_eval_core;

import std;

inline fn pass_ratio(passed: i64, total: i64) -> f64 {
    return (passed * 1.0) / (total * 1.0);
}
