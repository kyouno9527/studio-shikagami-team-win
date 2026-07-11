# Studio Shikagami · Windows 技术团队版

版本：1.1.0
日期：2026-07-11

给工作室 Windows Codex 技术同事使用的任务工作法：

**知（先查事实）→ 行（按边界执行）→ 验（编辑器/运行时证据裁决）→ 结（留下可续跑状态）**

仓库包含三个独立 profile：

- 李鹏：服务端 / 后端 / 数据抓包，profile `lipeng`
- mark：前端 / Cocos 客户端 / 算法负责人，profile `mark`
- 泽锋：主程 / 架构集成 / 技术验收，profile `zefeng`

三人共用同一个 `studio-shikagami` 核心 skill，各自的称呼和 Windows/Cocos 入口由 profile 写进项目 `AGENTS.md`，避免三份核心规则长期漂移。

## Windows 拉取

```powershell
git clone https://github.com/kyouno9527/studio-shikagami-team-win.git
Set-Location .\studio-shikagami-team-win
```

## 三个版本分别安装

李鹏：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-lipeng.ps1 -ProjectRoot 'D:\Project\YourProject'
```

mark：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-mark.ps1 -ProjectRoot 'D:\Project\YourProject'
```

泽锋：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\install-zefeng.ps1 -ProjectRoot 'D:\Project\YourProject'
```

也可以使用统一入口：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\install.ps1 -Profile lipeng -ProjectRoot 'D:\Project\YourProject'
```

安装器会：

1. 将 `studio-shikagami` 复制到项目的 `skills\studio-shikagami`。
2. 在项目 `AGENTS.md` 中只追加一次通用工作流块。
3. 追加对应同事的 profile 块。
4. 不覆盖项目已有工程规则，不安装 token、账号或外部 provider。

安装后可以直接对 Codex 说：

```text
使用 $studio-shikagami 按我的岗位 profile 查清这个问题，处理完后用真实运行证据验收。
```

## 三个岗位的特化内容

- 李鹏：环境/版本/时间窗口、抓包与日志对齐、数据权限、脱敏、dry-run 和生产写入门禁。
- mark：Creator 源码/缓存边界、`.meta`/UUID、算法不变量与 golden cases、性能基线和目标设备回归。
- 泽锋：模块 owner、接口合同、集成顺序、架构迁移、端到端链路、构建发布和例外裁决。
- 三个版本都默认使用 PowerShell 5.1 兼容语法和 `-LiteralPath`。

详细规则位于 `skills/studio-shikagami/references/`。

## Windows 验证

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\tests\validate-package.ps1
```

Mac/Linux 维护者可运行：

```bash
bash tests/validate-package.sh
```
