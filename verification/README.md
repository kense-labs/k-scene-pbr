# 有限域契约验证

- 实现提交 `8cb8e7dc57f93112db81e38745bae0616f37926d`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 物理材质(PBR Metallic-Roughness)表面着色器，计算 Schlick Fresnel 反射率与能量守恒漫反射分量，确保金属度=1 时漫反射为 0。
- [独立判据及枚举](model.k) 生成 6 个观察值，期望为真的有 2 个，为假的有 4 个。
- 输入边界为金属度、粗糙度与法线入射角点积(NdotL)共 24 组 PBR 着色验证。
- 契约文件 SHA-256 为 `7bddb0b684e9d78bd607a44aa08c6b525eaa4f68d0dafef5d7829a7ad4cdf41b`。

## 结果

```text
states: 11 generated, 6 distinct, 0 left on queue, depth 2
actions (times enabled): Done=5 Evaluate=5
VERDICT: PASS
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let diffuse = ((1000 - req.metallic) * req.albedo * req.ndotl) / 1000000;` 改为 `    let diffuse = (req.albedo * req.ndotl) / 1000;` 后，第 3 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
