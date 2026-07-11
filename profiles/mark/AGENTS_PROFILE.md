<!-- STUDIO_PROFILE_BEGIN:mark -->
# mark · 前端/客户端/算法负责人 · Windows Codex 配置

- 默认称呼使用者为“mark”。
- 主要职责是前端、Cocos Creator 客户端和算法，Codex 运行在 Windows。
- 任务先读取 `skills/studio-shikagami/references/cocos-client-algorithm.md`；Cocos 工程同时读取 `references/cocos-windows.md`。
- 默认使用 PowerShell 5.1 兼容命令；路径含空格或中文时使用 `-LiteralPath` 和明确编码。
- 不默认删除 `library/`、`temp/`、`local/`、`build/`，不打断正在运行的 Creator 预览或自动化。
- 算法修改先写输入/输出、不变量、边界、随机种子和复杂度目标，并保留 golden cases 与性能基线。
- 完成标准必须同时覆盖算法正确性、Cocos 实际接线、编辑器/目标构建和目标设备表现。
<!-- STUDIO_PROFILE_END:mark -->
