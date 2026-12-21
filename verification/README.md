# 有限域契约验证

- 实现提交 `967c43ae521fdeef43a99f4a06017c101f329dba`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 动画状态机迁移控制器，校验状态范围、合法转移边掩码与过渡混合时长，非法切换保持原状态不变。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 2 个，为假的有 6 个。
- 输入边界为当前状态、目标状态(0..4)与混合时长(-1..100)共 24 组动画状态验证。
- 契约文件 SHA-256 为 `3163f6c34c6b8f5c59a75c115d91717b43264933e6e1a7244a1f62a012d3776b`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if ((allowed >> target) & 1) == 0 {` 改为 `    if false {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
