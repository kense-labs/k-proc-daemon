# 守护进程生命周期接口草案

建议导入名为 `proc_daemon`。以下为讨论用伪签名，未承诺 K ABI。

```text
start_service(d: Daemon&, pid: i64) -> i64
mark_ready(d: Daemon&) -> i64
begin_stop(d: Daemon&) -> i64
stop_service(d: Daemon&) -> i64
fail_service(d: Daemon&)
is_running(d: Daemon&) -> bool
is_stopped(d: Daemon&) -> bool
is_active(d: Daemon&) -> bool
state_name(state: i64) -> const u8[:]
daemon_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 进程描述与事件，首个夹具使用「为守护进程生命周期构造最小有效进程描述与事件，调用 start_service。对照组覆盖正常退出和超时子进程」 |
| 成功 | 返回进程状态快照，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。禁止重复回收或泄漏描述符 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
