# 有限域契约验证

- 实现提交 `fcb300bd19e03816835179e3625ed7f44ad546d5`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为守护进程生命周期状态机(stopped/starting/running/stopping/failed)，仅允许从 stopped 或 failed 启动并递增代次。
- [独立判据及枚举](model.k) 生成 17 个观察值，期望为真的有 4 个，为假的有 13 个。
- 输入边界为枚举 5 种初始状态与 PID 0/42 调用 start_service，校验合法启动转换、代次递增与非法状态零污染。
- 契约文件 SHA-256 为 `f418e43adfccb81aef03da00d446d9eea0ddad99b921e0d5a59703937f347b0d`。

## 结果

```text
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if d.state != 0 && d.state != 4` 改为 `if d.state != 0` 后，第 14 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
