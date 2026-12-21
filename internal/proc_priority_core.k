namespace proc_priority_core;
import std;

inline fn in_nice_range(v: i64) -> bool {
    return v >= -20 && v <= 19;
}

inline fn sched_bucket(v: i64) -> i64 {
    if v < -5 { return 2; } // high
    if v <= 5 { return 1; } // normal
    return 0;               // background
}
