# k-education-tutorial

K1966 · 分步教程模型 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

分步教学课程进度状态机，要求当前课时评测通过后才解锁下一课时并准确标记结课状态，禁止未通过跳课。

## 架构与安装

根门面 [`education_tutorial.k`](education_tutorial.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import education_tutorial;`：

```sh
k add kense-labs/k-education-tutorial --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](education_tutorial.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：总课时、当前课时与通过标志共 16 组分步教程推进验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
