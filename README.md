# k-transfer-nfs

K0508 · 网络文件系统客户端 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

NFSv4 READ 范围读取控制：检验文件句柄与代际防过期（NFS4ERR_STALE）、rsize 分块上限与 EOF 截断。

## 架构与安装

根门面 [`transfer_nfs.k`](transfer_nfs.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import transfer_nfs;`：

```sh
k add kense-labs/k-transfer-nfs --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](transfer_nfs.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：文件句柄代际匹配/过期、读取偏移与长度、rsize 上限及零字节文件组合。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
