namespace proc_daemon;
import std;
import .internal.proc_daemon_core;

struct Daemon {
    // 0=stopped, 1=starting, 2=running, 3=stopping, 4=failed
    state: i64 = 0,
    pid:   i64 = 0,
    epoch: i64 = 0,
}

inline fn daemon_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid pid"; }
    return "invalid daemon lifecycle transition";
}

inline fn start_service(d: Daemon&, pid: i64) -> i64 {
    if pid <= 0 { return 1; }
    if d.state != 0 && d.state != 4 {
        return 2;
    }
    d.state = 1;
    d.pid = pid;
    d.epoch += 1;
    return 0;
}

inline fn mark_ready(d: Daemon&) -> i64 {
    if !proc_daemon_core::can_mark_ready(d.state) { return 2; }
    d.state = 2;
    return 0;
}

inline fn stop_service(d: Daemon&) -> i64 {
    if !proc_daemon_core::can_stop(d.state) { return 2; }
    d.state = 0;
    d.pid = 0;
    return 0;
}

inline fn fail_service(d: Daemon&) {
    d.state = 4;
    d.pid = 0;
}
