# k-transfer-torrent

K0509 · 分块分发元数据 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

BitTorrent 分块元数据校验：检验 piece_length 必须为 >=16384 的 2 的幂、SHA-1 摘要数组总长精确匹配分块数。

## 架构与安装

根门面 [`transfer_torrent.k`](transfer_torrent.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import transfer_torrent;`：

```sh
k add kense-labs/k-transfer-torrent --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](transfer_torrent.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：piece_length 合法/非 2 的幂、文件总长、pieces 字节数匹配与空名拒绝组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
