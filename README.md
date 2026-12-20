# k-geo-tiles

K1812 · 地图瓦片编号 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Web Mercator Slippy Map (Z/X/Y) 瓦片编号与 QuadKey 编码计算，校验缩放级别 0..20 与极区 Mercator 纬度上限。

## 架构与安装

根门面 [`geo_tiles.k`](geo_tiles.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_tiles;`：

```sh
k add kense-labs/k-geo-tiles --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_tiles.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：赤道/东西半球/极区与缩放层级 -1..21 共 32 组地图瓦片编号验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
