# k-collab-presence

K1905 · 成员在线状态 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

成员在线状态 (OFFLINE/ONLINE/AWAY/BUSY) 更新器，强制逻辑时间戳单调递增防止离线重连的过期状态覆盖最新状态。

## 架构与安装

根门面 [`collab_presence.k`](collab_presence.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collab_presence;`：

```sh
k add kense-labs/k-collab-presence --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](collab_presence.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：状态码合法性与新旧时间戳共 16 组在线状态更新验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
