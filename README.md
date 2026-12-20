# k-proc-daemon

K0138 · 守护进程生命周期 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

守护进程生命周期状态机(stopped/starting/running/stopping/failed)，仅允许从 stopped 或 failed 启动并递增代次。

## 架构与安装

根门面 [`proc_daemon.k`](proc_daemon.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import proc_daemon;`：

```sh
k add kense-labs/k-proc-daemon --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](proc_daemon.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举 5 种初始状态与 PID 0/42 调用 start_service，校验合法启动转换、代次递增与非法状态零污染。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
