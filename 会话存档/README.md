# 会话存档

这里保存的，是这个项目**聊天记录的原件**。它记录的是过程，**不是设定**。

## 文件

| 文件 | 说明 |
|---|---|
| `小说写作-会话存档-2026-12-08.zip` | 打包好的原件（session.v4.jsonl.zstd + meta.json） |
| `session.v4.jsonl.zstd` | 原件：DeepSeek Harness v4 会话日志，JSONL，zstd 压缩；解压后约 13 MB |
| `meta.json` | 会话元数据（标题、时间、路径） |

## 这条会话

- **标题**：协助小说写作克服卡点
- **时间**：2026-12-08 → 2026-12-23
- **内容**：作者与 AI 讨论世界观、人物、剧情、写法；约 3200 行事件

## 怎么读

```bash
zstd -d session.v4.jsonl.zstd     # 解压得到 session.v4.jsonl
```

解压后每行是一个 JSON 事件（`type` / `seq` / `time` / `data`）。
不装 zstd 也可以直接用解压软件打开 zip。

## 怎么恢复到 DSH（可选）

DSH 的会话存放位置（macOS）：

```
~/.dsh/sessions/<工作区路径转成的名字>/<session-id>/
```

把 `session.v4.jsonl.zstd` 放进去即可。**注意**：日志里的路径是旧机器的
`/Users/cce/Documents/deepseek-harness/default-workspace`；换机器后文件夹名会不同。
**读内容没问题，直接导入不一定成功。**

## 重要提醒

**小说真正的"事实"在 `设定/` 和 `大纲/`，不在聊天记录里。**

- 结论看 `设定.md`（目录）和 `大纲.md`（目录）
- 过程看这里

## 隐私

里面有作者的口语、半成品想法和试写。**这个仓库不要公开。**
