# k-font-opentype

K1282 · 高级排版表 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

OpenType GSUB/GPOS 高级排版表运行器，按连字开关合并 `fi`/`fl` 字形对并累计水平步进宽度。

## 架构与安装

根门面 [`font_opentype.k`](font_opentype.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import font_opentype;`：

```sh
k add kense-labs/k-font-opentype --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](font_opentype.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：文本序列、连字特性标志与默认步进宽组合共 36 组 OpenType 排版验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
