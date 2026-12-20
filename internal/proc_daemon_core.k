namespace proc_daemon_core;
import std;

fn can_mark_ready(state: i64) -> bool {
    return state == 1;
}

fn can_stop(state: i64) -> bool {
    return state == 1 || state == 2;
}
