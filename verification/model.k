import std;
import proc_priority from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let targets: i64[8] = [-21, -20, -5, 0, 5, 10, 19, 20];
    for priv in 0..2 {
        for cur in 0..2 {
            let start_nice = if cur == 0 { 0 } else { 5 };
            for ti in 8 {
                let nv = targets[ti];
                var st = proc_priority::PriorityState { nice: start_nice, bucket: 1 };
                let in_rng = nv >= -20 && nv <= 19;
                let perm_ok = priv == 1 || nv >= start_nice;
                let want = in_rng && perm_ok;
                let rc = proc_priority::set_priority(st, nv, priv == 1);
                var ok = true;
                if want {
                    if rc != 0 || st.nice != nv { ok = false; }
                } else {
                    if rc == 0 || st.nice != start_nice { ok = false; }
                }
                law(k, want, rc == 0, ok);
                k += 1;
            }
        }
    }
    var st = proc_priority::PriorityState { nice: 0, bucket: 1 };
    let rc1 = proc_priority::adjust_priority(st, -5, true);
    law(k, true, rc1 == 0 && proc_priority::is_elevated(st), st.nice == -5 && proc_priority::clamp_nice(-50) == -20); k += 1;
    let rc2 = proc_priority::adjust_priority(st, -1, false);
    law(k, false, rc2 == 0, st.nice == -5 && proc_priority::clamp_nice(50) == 19); k += 1;
}
