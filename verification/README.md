# 有限域契约验证

- 实现提交 `a421f778a582b96cc324803a948d0c0e37f95c95`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为NFSv4 READ 范围读取控制：检验文件句柄与代际防过期（NFS4ERR_STALE）、rsize 分块上限与 EOF 截断。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 6 个，为假的有 30 个。
- 输入边界为文件句柄代际匹配/过期、读取偏移与长度、rsize 上限及零字节文件组合。
- 契约文件 SHA-256 为 `423a6ad26f8481cee6637755d3435a32f4ebed4a509ea109ca390aecf4bbb43c`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `fh_gen != live_gen` 改为 `fh_gen > live_gen` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
