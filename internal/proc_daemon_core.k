namespace proc_daemon_core;
import std;

inline fn can_mark_ready(state: i64) -> bool {
    return state == 1;
}

inline fn can_stop(state: i64) -> bool {
    return state == 1 || state == 2;
}
