# 有限域契约验证

- 实现提交 `284cb4f874fd7d32dd58aa50f9e87569834544e6`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为BitTorrent 分块元数据校验：检验 piece_length 必须为 >=16384 的 2 的幂、SHA-1 摘要数组总长精确匹配分块数。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 4 个，为假的有 28 个。
- 输入边界为piece_length 合法/非 2 的幂、文件总长、pieces 字节数匹配与空名拒绝组合。
- 契约文件 SHA-256 为 `2a9084769a6ae1ddb4b80c82608774d83ff1106ae878d6820d76d1018d3e59a8`。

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

在临时副本把 `pieces_bytes != expected_pieces * 20` 改为 `pieces_bytes < expected_pieces * 20` 后，第 9 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
