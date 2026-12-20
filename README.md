# k-source-doc

K0916 · 注释文档抽取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

源码注释文档抽取器，解析紧邻声明前的 /// 文档注释行并剥离前缀空白，忽略普通 // 注释并在缺少有效摘要时报错。

## 架构与安装

根门面 [`source_doc.k`](source_doc.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import source_doc;`：

```sh
k add kense-labs/k-source-doc --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](source_doc.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖 /// 文档行、普通 // 注释、空行与混合块共 24 组文档抽取验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
