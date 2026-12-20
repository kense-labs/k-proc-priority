# 有限域契约验证

- 实现提交 `971b3c074c98a0aefcce2d4590d7c32b851b5028`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为POSIX nice(-20..19) 调度优先级控制器，校验范围并强制非特权调用不得调高优先级(降低 nice 值)，允许同值幂等或降低优先级。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 19 个，为假的有 13 个。
- 输入边界为特权/非特权模式、当前 nice=0 与目标 nice {-21,-20,-1,0,5,19,20} 的全组合，验证权限与边界校验。
- 契约文件 SHA-256 为 `4577248d889a5576266d70d11ca15ee731ab4d918409f738b54f29ce0cca528b`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if !privileged && new_nice < st.nice` 改为 `if !privileged && new_nice <= st.nice` 后，第 3 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
