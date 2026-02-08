# 🚀 Cursor Reset Tool - Ultimate Edition

<div align="center">

[![Version](https://img.shields.io/badge/VERSION-2.0.0-blue?style=for-the-badge&logo=github)](README.md)
[![Platform](https://img.shields.io/badge/PLATFORM-WIN%20%7C%20MAC%20%7C%20LINUX-0078D6?style=for-the-badge&logo=linux)](README.md)
[![License](https://img.shields.io/badge/LICENSE-MIT-green?style=for-the-badge)](LICENSE)
[![Safety](https://img.shields.io/badge/SAFETY-100%25-success?style=for-the-badge&color=green)](README.md)

[🇺🇸 English](README_EN.md) • [🇧🇷 Português](README.md) • [🇨🇳 中文](README_CN.md)

**The ultimate, safe, smart, and multi-platform solution to reset the Cursor Trial.**
<br>
*Zero code injection. Zero risk. Automatic backup of your settings.*

[📥 Download Latest](https://github.com/SnitramV/Cursor-Reset-Ultimate/archive/refs/heads/main.zip) • [⚡ Quick Guide](#-how-to-use) • [🆚 Tech Comparison](#-why-is-this-script-superior)

</div>

---

## 🧐 What does this project do?

**Cursor Reset Ultimate** is a privacy-focused reverse engineering tool. It removes the tracking identifiers (fingerprints) that Cursor uses to link your hardware to an expired account.

Unlike unstable scripts that inject code into the program's core, this tool operates **only on configuration files and the registry**, ensuring your editor never breaks after an update.

### ⚙️ How it works (Safe Flow)

```mermaid
graph TD
    A[Start: Script Launcher] --> B{Check Permissions}
    B -- Yes --> C[🛑 Close Cursor Processes]
    B -- No --> Z[❌ Request Admin/Sudo]
    C --> D["💾 BACKUP: Settings, Keybindings, Extensions"]
    D --> E["🧹 CLEANING: Logs, GPUCache, MachineID, Blob"]
    E --> F["🆔 REGENERATION: MachineGuid (Win) or Storage.json (Unix)"]
    F --> G[♻️ RESTORE: Recover your settings]
    G --> H[✅ END: Ready for new account]
```

---

## ✨ "Enterprise" Features

* 🛡️ **Smart Auto-Backup:** Your configuration (`settings.json`), keybindings, snippets, and **Extensions** are preserved. The script creates a temporary "safe box" and restores everything at the end.
* 🧹 **Deep Cleaning:** Removes traces in obscure folders like `blob_storage` and `Code Cache` that common scripts ignore.
* 🚫 **Non-Invasive:** We do not modify the `main.js` binary. Cursor remains 100% original and updateable.
* 🐧 **Multi-Platform:** Now works natively on Windows, macOS, and Linux.
* ☢️ **Hard Reset Mode:** Nuclear tools included (`tools/`) for cases where the block persists.

---

## 🆚 Why is this script superior?

Direct technical comparison with injection-based solutions (hooking):

| Feature | 🟢 Cursor Reset Ultimate (This) | 🔴 Others (Injection Scripts) |
| :--- | :--- | :--- |
| **Architecture** | **System Cleaning & Identity Reset** | Code Injection (Hooking) |
| **Stability** | **High** (Works on any version) | **Low** (Breaks if code changes) |
| **Security** | **100% Safe** (Auditable Code) | ⚠️ Modifies core files |
| **My Data** | ✅ **Preserves Settings & Extensions** | ❌ Lose everything or corrupt data |
| **Requirements** | **Windows, macOS, and Linux** | Go, Python, or Compilers |

---

## ⚡ How to Use

### 🪟 Windows
1. Download the project and extract the folder.
2. Right-click on `Win.bat` -> **"Run as Administrator"**.
3. Wait for the process to finish.

### 🍎 macOS
1. Download the project and extract the folder.
2. Double-click on `Mac.command`.
3. The terminal will open and perform the reset (it may ask for your password to clean protected folders).

### 🐧 Linux
1. Open the terminal in the project folder.
2. Run the command:
   ```bash
   bash Linux.sh
   ```

> **After the reset:** Open Cursor and create a new account with a **new email**.

---

## 📂 Repository Structure

```text
Cursor-Reset-Ultimate/
├── Win.bat                   # 🟢 Launcher for Windows
├── Mac.command               # 🍎 Launcher for macOS
├── Linux.sh                  # 🐧 Launcher for Linux
├── so/
│   ├── cursor_reset_tool.ps1 # 🧠 Core Script (Windows)
│   └── cursor_reset.sh       # 🧠 Core Script (Unix)
├── tools/                    # ☢️ Hard Reset Tools (Total wipe)
└── README.md                 # 📄 Documentation
```

---

## ❓ Frequently Asked Questions (FAQ)

<details>
<summary><strong>🔻 My antivirus detected something. Is it a virus?</strong></summary>
<br>
No. Scripts that modify the Windows Registry (necessary to change the <code>MachineGuid</code>) may generate false positives in some antiviruses. The code is 100% Open Source in PowerShell/Bash.
</details>

<details>
<summary><strong>🔻 Cursor continues to ask for payment after the reset.</strong></summary>
<br>
This happens for one of two reasons:
1. You logged in with the <strong>same old email account</strong>. The reset clears the machine identity, but the account remains locked on their server. Create a new account.
2. The "soft" reset wasn't enough. Try using the <strong>Hard Reset</strong> (see below).
</details>

<details>
<summary><strong>🔻 Am I at risk of being banned?</strong></summary>
<br>
<strong>Yes!</strong> No, unlike unstable scripts that inject code into the program's core, this tool only acts on configuration and registry files, therefore it is undetectable.
</details>

---

### ☢️ Troubleshooting (Hard Reset)

If the problem persists or you have any other issues, use the tools in the `tools/` folder.
* **Windows:** Run `tools/hard_reset_cursor_win.ps1`
* **Mac/Linux:** Run `bash tools/hard_reset_cursor.sh`

> ⚠️ **Warning:** A full reset erases all extensions and local history to simulate a new computer. Remember to back up your files.

---

## 📈 Project History

[![Star History Chart](https://api.star-history.com/svg?repos=SnitramV/Cursor-Reset-Ultimate&type=Date)](https://star-history.com/#SnitramV/Cursor-Reset-Ultimate&Date)

---

## 📝 Changelog

* **v2.0.0** - Quality of life improvement
* **v1.5.0** - Added full support for macOS and Linux.
* **v1.2.0** - Improved cleanup of `blob_storage`.
* **v1.0.0** - Initial release.

---

## ☕ Support the Project

If this tool helped you save hundreds of dollars, consider supporting the maintenance!

* **PIX:** `3a65e4d1-e6e4-4bb9-9544-8e71f0e7143f`
* **BTC:** `Shortly`

---

<div align="center">
    <i>This project is for educational purposes. If you get commercial value from Cursor, please consider paying for a subscription.</i>
</div>