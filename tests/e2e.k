import std;
import proc_daemon from "..";

fn main() {
    var d = proc_daemon::Daemon { .. };
    assert(proc_daemon::is_stopped(d) && !proc_daemon::is_active(d) && proc_daemon::state_name(d.state) == "stopped");
    // 01: stopped -> starting -> running -> failed -> restart
    assert(proc_daemon::start_service(d, 1001) == 0 && d.state == 1 && d.epoch == 1 && proc_daemon::is_active(d));
    assert(proc_daemon::mark_ready(d) == 0 && d.state == 2 && proc_daemon::is_running(d) && proc_daemon::state_name(d.state) == "running");
    proc_daemon::fail_service(d);
    assert(proc_daemon::state_name(d.state) == "failed" && !proc_daemon::is_active(d));
    assert(proc_daemon::start_service(d, 1002) == 0 && d.state == 1 && d.pid == 1002 && d.epoch == 2);

    // 02: duplicate start while starting rejected
    let rc_dup = proc_daemon::start_service(d, 1003);
    assert(rc_dup == 2 && d.pid == 1002 && proc_daemon::daemon_diagnostic(rc_dup) == "invalid daemon lifecycle transition");

    // 03: graceful begin_stop -> stop_service returns to stopped
    assert(proc_daemon::begin_stop(d) == 0 && d.state == 3 && proc_daemon::state_name(d.state) == "stopping" && proc_daemon::is_active(d));
    assert(proc_daemon::stop_service(d) == 0 && d.state == 0 && d.pid == 0 && proc_daemon::is_stopped(d));
    assert(proc_daemon::begin_stop(d) == 2);
    assert(proc_daemon::daemon_diagnostic(0) == "ok" && proc_daemon::daemon_diagnostic(1) == "invalid pid");
    print("E2E OK");
}
