# 目标平台三元组接口草案

建议导入名为 `build_target`。以下为讨论用伪签名，未承诺 K ABI。

```text
parse_target(input, options) -> Result
target_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 版本输入和依赖元数据，首个夹具使用「为目标平台三元组构造最小有效版本输入和依赖元数据，调用 parse_target。对照组覆盖冷缓存与热缓存重复解析」 |
| 成功 | 返回可复现计划或报告，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。冲突输入指出具体依赖链 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
