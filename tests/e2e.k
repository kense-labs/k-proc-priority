import std;
import proc_priority from "..";

fn main() {
    var st = proc_priority::PriorityState { nice: 0, bucket: 1 };
    assert(!proc_priority::is_elevated(st) && proc_priority::bucket_name(st.bucket) == "normal");
    // 01: unprivileged lowering priority (higher nice) and same-value idempotency succeed
    assert(proc_priority::set_priority(st, 0, false) == 0 && st.nice == 0);
    assert(proc_priority::set_priority(st, 10, false) == 0 && st.nice == 10 && st.bucket == 0 && proc_priority::bucket_name(st.bucket) == "low");
    assert(proc_priority::adjust_priority(st, 5, false) == 0 && st.nice == 15);
    assert(proc_priority::adjust_priority(st, -2, false) == 2 && st.nice == 15);

    // 02: unprivileged raise rejected; out-of-range rejected
    let rc_perm = proc_priority::set_priority(st, 5, false);
    assert(rc_perm == 2 && st.nice == 15 && proc_priority::priority_diagnostic(rc_perm) == "raising priority requires privilege");
    let rc_oob = proc_priority::set_priority(st, 20, true);
    assert(rc_oob == 1 && proc_priority::priority_diagnostic(rc_oob) == "nice value out of -20..19");

    // 03: privileged raise to -15 succeeds & clamp_nice
    assert(proc_priority::set_priority(st, -15, true) == 0 && st.nice == -15 && st.bucket == 2);
    assert(proc_priority::is_elevated(st) && proc_priority::bucket_name(st.bucket) == "high");
    assert(proc_priority::clamp_nice(-99) == -20 && proc_priority::clamp_nice(99) == 19 && proc_priority::clamp_nice(3) == 3);
    assert(proc_priority::priority_diagnostic(0) == "ok");
    print("E2E OK");
}
