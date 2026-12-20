# k-scene-pbr

K1498 · 物理材质计算 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 物理材质(PBR Metallic-Roughness)表面着色器，计算 Schlick Fresnel 反射率与能量守恒漫反射分量，确保金属度=1 时漫反射为 0。

## 架构与安装

根门面 [`scene_pbr.k`](scene_pbr.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import scene_pbr;`：

```sh
k add kense-labs/k-scene-pbr --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](scene_pbr.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：金属度、粗糙度与法线入射角点积(NdotL)共 24 组 PBR 着色验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
