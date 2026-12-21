namespace proc_priority;
import std;
import .internal.proc_priority_core;

struct PriorityState {
    nice:   i64 = 0,
    bucket: i64 = 1,
}

inline fn priority_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "nice value out of -20..19"; }
    return "raising priority requires privilege";
}

inline fn set_priority(st: PriorityState&, new_nice: i64, privileged: bool) -> i64 {
    if !proc_priority_core::in_nice_range(new_nice) {
        return 1;
    }
    if !privileged && new_nice < st.nice {
        return 2;
    }
    st.nice = new_nice;
    st.bucket = proc_priority_core::sched_bucket(new_nice);
    return 0;
}
