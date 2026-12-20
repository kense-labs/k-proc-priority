# k-proc-priority

K0137 · 调度优先级 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

POSIX nice(-20..19) 调度优先级控制器，校验范围并强制非特权调用不得调高优先级(降低 nice 值)，允许同值幂等或降低优先级。

## 架构与安装

根门面 [`proc_priority.k`](proc_priority.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import proc_priority;`：

```sh
k add kense-labs/k-proc-priority --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](proc_priority.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：特权/非特权模式、当前 nice=0 与目标 nice {-21,-20,-1,0,5,19,20} 的全组合，验证权限与边界校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
