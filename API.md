# 调度优先级接口草案

建议导入名为 `proc_priority`。以下为讨论用伪签名，未承诺 K ABI。

```text
set_priority(st: PriorityState&, new_nice: i64, privileged: bool) -> i64
adjust_priority(st: PriorityState&, delta: i64, privileged: bool) -> i64
clamp_nice(v: i64) -> i64
bucket_name(bucket: i64) -> const u8[:]
is_elevated(st: PriorityState&) -> bool
priority_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 进程描述与事件，首个夹具使用「为调度优先级构造最小有效进程描述与事件，调用 set_priority。对照组覆盖正常退出和超时子进程」 |
| 成功 | 返回进程状态快照，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。禁止重复回收或泄漏描述符 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
