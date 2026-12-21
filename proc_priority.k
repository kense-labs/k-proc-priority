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

inline fn clamp_nice(v: i64) -> i64 {
    if v < -20 { return -20; }
    if v > 19 { return 19; }
    return v;
}

inline fn bucket_name(bucket: i64) -> const u8[:] {
    if bucket == 0 { return "low"; }
    if bucket == 1 { return "normal"; }
    return "high";
}

inline fn is_elevated(st: PriorityState&) -> bool {
    return st.nice < 0;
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

inline fn adjust_priority(st: PriorityState&, delta: i64, privileged: bool) -> i64 {
    return set_priority(st, st.nice + delta, privileged);
}
