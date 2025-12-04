# Git Monitor & Codex Workflow

这是一个用于监控 Git 仓库变更并自动触发 Codex 任务的工作流工具。

## 功能简介

该项目包含一组脚本，用于监控当前 Git 仓库的提交记录。一旦检测到新的提交（commit），它会自动触发 `codex` 工具执行预定义的任务。

主要用途包括：
- 自动化代码审查
- 自动生成文档
- 基于代码变更的自动化任务执行（如本示例中的生成小说）

## 项目结构

- `git_monitor.sh`: 主监控脚本。运行后会持续监控当前目录的 Git 状态。检测到新 commit 时，会在后台调用 `run_codex.sh`。
- `run_codex.sh`: 执行脚本。读取 `doc/flow_prompt.md` 中的提示词，并调用 `codex` 执行任务。
- `doc/flow_prompt.md`: Codex 的提示词文件。定义了 Codex 需要执行的具体任务。
- `codex_output.log`: 记录 Codex 执行过程的日志文件。

## 使用方法

### 前置条件

1. 确保已安装 `codex` 命令行工具，并已将其添加到系统 PATH 中。
2. 确保当前目录是一个 Git 仓库。

### 启动监控

在终端中运行以下命令启动监控：

```bash
./git_monitor.sh
```

脚本启动后会显示当前监控的目录和初始 Commit Hash。

### 触发任务

在仓库中进行任意更改并提交：

```bash
touch new_file.txt
git add .
git commit -m "Trigger codex"
```

监控脚本检测到新 commit 后，会自动执行 `run_codex.sh`。你可以查看 `codex_output.log` 获取执行日志。

## 配置

### 修改任务提示词

编辑 `doc/flow_prompt.md` 文件来修改 Codex 执行的任务。
默认任务是生成一段仙侠奇幻小说并保存为文件。

```markdown
帮我生成一段小说， 100字左右 

# 要求
- 简单有趣
- 仙侠，奇幻
- 生成完成后，保存成文件
```

### 安全说明

`run_codex.sh` 使用了 `--dangerously-bypass-approvals-and-sandbox` 参数。这意味着 Codex 可以直接在你的系统中执行命令和读写文件，无需再次确认。请确保提示词（Prompt）的安全，并仅在受信任的环境中使用。
