import std;
import proc_daemon from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let pids: i64[3] = [-1, 0, 50];
    for st in 0..5 {
        for pi in 3 {
            let pid = pids[pi];
            var d = proc_daemon::Daemon { state: st, pid: 9, epoch: 1 };
            let want = pid > 0 && (st == 0 || st == 4);
            let rc = proc_daemon::start_service(d, pid);
            var ok = true;
            if want {
                if rc != 0 || d.state != 1 || d.pid != pid || d.epoch != 2 { ok = false; }
            } else {
                if rc == 0 || d.state != st || d.pid != 9 || d.epoch != 1 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    var d = proc_daemon::Daemon { .. };
    let r1 = proc_daemon::start_service(d, 77);
    let r2 = proc_daemon::mark_ready(d);
    law(k, true, r1 == 0 && r2 == 0 && proc_daemon::is_running(d), proc_daemon::is_active(d) && !proc_daemon::is_stopped(d)); k += 1;
    let r3 = proc_daemon::begin_stop(d);
    let r4 = proc_daemon::stop_service(d);
    law(k, true, r3 == 0 && r4 == 0 && proc_daemon::is_stopped(d), !proc_daemon::is_active(d) && d.pid == 0); k += 1;
}
