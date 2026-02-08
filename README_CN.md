# 🚀 Cursor Reset Tool - 终极版 (Ultimate Edition)

<div align="center">

[![Version](https://img.shields.io/badge/VERSION-2.0.0-blue?style=for-the-badge&logo=github)](README.md)
[![Platform](https://img.shields.io/badge/PLATFORM-WIN%20%7C%20MAC%20%7C%20LINUX-0078D6?style=for-the-badge&logo=linux)](README.md)
[![License](https://img.shields.io/badge/LICENSE-MIT-green?style=for-the-badge)](LICENSE)
[![Safety](https://img.shields.io/badge/SAFETY-100%25-success?style=for-the-badge&color=green)](README.md)

[🇺🇸 English](README_EN.md) • [🇧🇷 Português](README.md) • [🇨🇳 中文](README_CN.md)

**重置 Cursor 试用期的终极、安全、智能且跨平台的解决方案。**
<br>
*零代码注入。零风险。自动备份您的设置。*

[📥 下载最新版](https://github.com/SnitramV/Cursor-Reset-Ultimate/archive/refs/heads/main.zip) • [⚡ 快速指南](#-使用方法) • [🆚 技术对比](#-为什么这个脚本更优越)

</div>

---

## 🧐 这个项目是做什么的？

**Cursor Reset Ultimate** 是一款专注于隐私的逆向工程工具。它移除了 Cursor 用来将您的硬件与过期账户关联的追踪标识符（指纹）。

与那些向程序核心注入代码的不稳定脚本不同，本工具**仅作用于配置文件和注册表**，确保您的编辑器在更新后永远不会崩溃。

### ⚙️ 工作原理 (安全流程)

```mermaid
graph TD
    A[开始: Script Launcher] --> B{检查权限}
    B -- 是 --> C[🛑 关闭 Cursor 进程]
    B -- 否 --> Z[❌ 请求 Admin/Sudo]
    C --> D["💾 备份: 设置, 快捷键, 插件"]
    D --> E["🧹 清理: 日志, GPU缓存, MachineID, Blob"]
    E --> F["🆔 重成: MachineGuid (Win) 或 Storage.json (Unix)"]
    F --> G[♻️ 恢复: 还原您的设置]
    G --> H[✅ 结束: 准备好注册新账号]
```

---

## ✨ "企业级" 功能

* 🛡️ **智能自动备份:** 您的配置 (`settings.json`)、快捷键、代码片段和**扩展插件**都会被保留。脚本会创建一个临时的“保险箱”，并在结束后恢复所有内容。
* 🧹 **深度清理:** 移除普通脚本容易忽略的 `blob_storage` 和 `Code Cache` 等隐蔽文件夹中的痕迹。
* 🚫 **非侵入式:** 我们不修改 `main.js` 二进制文件。Cursor 保持 100% 原生且可更新。
* 🐧 **跨平台支持:** 现已原生支持 Windows, macOS 和 Linux。
* ☢️ **硬重置模式:** 包含核弹级工具 (`tools/`)，用于解决封锁依然存在的情况。

---

## 🆚 为什么这个脚本更优越？

与基于注入（Hooking）的解决方案进行的直接技术对比：

| 功能 | 🟢 Cursor Reset Ultimate (本项目) | 🔴 其他 (注入脚本) |
| :--- | :--- | :--- |
| **架构** | **系统清理 & 身份重置** | 代码注入 (Hooking) |
| **稳定性** | **高** (适用于任何版本) | **低** (代码更新即失效) |
| **安全性** | **100% 安全** (代码可审计) | ⚠️ 修改核心文件 |
| **我的数据** | ✅ **保留设置和插件** | ❌ 丢失所有数据或损坏 |
| **运行要求** | **Windows, macOS 和 Linux** | Go, Python 或编译器 |

---

## ⚡ 使用方法

### 🪟 Windows
1. 下载项目并解压文件夹。
2. 右键点击 `Win.bat` -> **"以管理员身份运行"**。
3. 等待过程完成。

### 🍎 macOS
1. 下载项目并解压文件夹。
2. 双击 `Mac.command` 文件。
3. 终端将打开并执行重置（可能会要求输入密码以清理受保护的文件夹）。

### 🐧 Linux
1. 在项目文件夹中打开终端。
2. 运行命令：
   ```bash
   bash Linux.sh
   ```

> **重置后：** 打开光标并使用**新的电子邮件地址**注册新账号。

---

## 📂 仓库结构

```text
Cursor-Reset-Ultimate/
├── Win.bat                   # 🟢 Windows 启动器
├── Mac.command               # 🍎 macOS 启动器
├── Linux.sh                  # 🐧 Linux 启动器
├── so/
│   ├── cursor_reset_tool.ps1 # 🧠 核心脚本 (Windows)
│   └── cursor_reset.sh       # 🧠 核心脚本 (Unix)
├── tools/                    # ☢️ 硬重置工具 (完全擦除)
└── README.md                 # 📄 文档
```

---

## ❓ 常见问题 (FAQ)

<details>
<summary><strong>🔻 我的杀毒软件报毒了。它是病毒吗？</strong></summary>
<br>
不是。修改 Windows 注册表（更改 <code>MachineGuid</code> 所必需）的脚本可能会在某些杀毒软件中产生误报。代码是 100% 开源的 PowerShell/Bash。
</details>

<details>
<summary><strong>🔻 重置后 Cursor 仍然要求付费。</strong></summary>
<br>
这通常由以下两个原因之一引起：
1. 您使用了<strong>相同的旧邮箱账号</strong>登录。重置清理了机器身份，但该账号在他们的服务器上仍然是锁定的。请注册一个新账号。
2. "软"重置不够彻底。请尝试使用<strong>硬重置 (Hard Reset)</strong>（见下文）。
</details>

<details>
<summary><strong>🔻 我是否有被封禁的风险？</strong></summary>
<br>
<strong>支持！</strong> 不，与将代码注入程序核心的不稳定脚本不同，该工具仅作用于配置文件和注册表文件，因此无法被检测到。
</details>

---

### ☢️ 故障排除 (硬重置)

如果问题仍然存在或您遇到任何其他问题，请使用 `tools/` 文件夹中的工具。
* **Windows:** 运行 `tools/hard_reset_cursor_win.ps1`
* **Mac/Linux:** 运行 `bash tools/hard_reset_cursor.sh`

> ⚠️ **警告:** 完全重置会清除所有扩展程序和本地历史记录，模拟一台新电脑的状态。请务必备份您的文件。

---

## 📈 项目历史

[![Star History Chart](https://api.star-history.com/svg?repos=SnitramV/Cursor-Reset-Ultimate&type=Date)](https://star-history.com/#SnitramV/Cursor-Reset-Ultimate&Date)

---

## 📝 更新日志 (Changelog)

* **v2.0.0** - 提升用户体验
* **v1.5.0** - 新增对 macOS 和 Linux 的全面支持。
* **v1.2.0** - 改进了 `blob_storage` 的清理工作。
* **v1.0.0** - 初始版本发布。

---

## ☕ 支持本项目

如果这个工具帮您省下了数百美元，请考虑支持维护工作！

* **PIX:** `3a65e4d1-e6e4-4bb9-9544-8e71f0e7143f`
* **BTC:** `不久`

---

<div align="center">
    <i>本项目仅供教育用途。如果您从 Cursor 获得商业价值，请考虑付费订阅。</i>
</div>