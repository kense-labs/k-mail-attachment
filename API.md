# 附件提取接口草案

建议导入名为 `mail_attachment`。以下为讨论用伪签名，未承诺 K ABI。

```text
save_part(input, options) -> Result
attachment_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 邮件样本与账户选项，首个夹具使用「为附件提取构造最小有效邮件样本与账户选项，调用 save_part。对照组覆盖多语言标题、附件和空正文」 |
| 成功 | 返回邮件记录或回执，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法编码不丢失原始邮件 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
