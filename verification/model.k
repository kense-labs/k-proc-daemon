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
}
