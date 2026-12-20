# 有限域契约验证

- 实现提交 `af1a959fdb23aecf116760851ec5b04b4394f5b5`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Web Mercator Slippy Map (Z/X/Y) 瓦片编号与 QuadKey 编码计算，校验缩放级别 0..20 与极区 Mercator 纬度上限。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 12 个，为假的有 20 个。
- 输入边界为赤道/东西半球/极区与缩放层级 -1..21 共 32 组地图瓦片编号验证。
- 契约文件 SHA-256 为 `6fb23a2d2dd5ddd24f62de371cd9ead829b6889dbd953897c42db5df1cd1a5df`。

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

在临时副本把 `    if zoom < 0 || zoom > 20 {` 改为 `    if zoom < 0 || zoom > 24 {` 后，第 11 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
