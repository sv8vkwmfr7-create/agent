# DeepSeek Harness Desktop · Windows

[简体中文](#中文) · [English](#english)

## 中文

在 Windows 独立窗口里使用 [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness)。启动器用 WebView2 显示本地 `dsh web`，再次启动会聚焦已有窗口。

**[下载 Windows x64 压缩包 · v1.0.1](https://github.com/sv8vkwmfr7-create/agent/releases/download/v1.0.1/DeepSeekHarness-win64.zip)**　·　[全部发布记录](https://github.com/sv8vkwmfr7-create/agent/releases)　·　[源码构建](agent/src/build.md)

1. 在 Windows 10/11 上解压整个 ZIP，确认系统已安装 Edge WebView2，双击 `DeepSeekHarness.exe`。
2. 使用在线模型时，在程序目录的 `.env` 或用户环境变量里设置 `DEEPSEEK_API_KEY`。请勿提交密钥。离线启动仅指本地界面。
3. 如需 `Ctrl+Alt+D`，在 Windows 桌面快捷方式的「属性 → 快捷键」中绑定。关闭窗口后，本地服务可能继续运行。

**版本区别**　v1.0.3 的源码支持检查引擎更新，该标签没有附带 ZIP。需要此功能时请从源码构建。克隆后从仓库根目录进入 `agent/src`。

## English

Open [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) in a single Windows window. The launcher displays the local `dsh web` service in WebView2 and focuses the existing window on subsequent launches.

**[Download for Windows x64 · v1.0.1](https://github.com/sv8vkwmfr7-create/agent/releases/download/v1.0.1/DeepSeekHarness-win64.zip)** · [Release history](https://github.com/sv8vkwmfr7-create/agent/releases) · [Build guide](agent/src/build.md)

1. Extract the entire archive on Windows 10 or 11 with Edge WebView2 installed. Run `DeepSeekHarness.exe`.
2. For hosted models, set `DEEPSEEK_API_KEY` in a local `.env` beside the executable or in your user environment. Keep credentials private. The bundled interface can start offline, while hosted inference requires connectivity.
3. To use `Ctrl+Alt+D`, assign it in the Windows shortcut properties. Closing the window can leave the local service running.

The v1.0.3 source includes an engine update prompt. Its release has no ZIP attached. To build that version, start in `agent/src` relative to the repository root. Check `dsh-desktop.log` for launcher errors and `dsh-server.log` for service errors. The `dsh-quit.py` helper sends a quit request to the desktop instance.

The wrapper is distributed under MIT terms as stated by the project. See the upstream repository for engine licensing. The whale icon belongs to its brand owner.

---

## 排错与版本记录 · Troubleshooting and history

启动器日志：`dsh-desktop.log`
dsh web 服务日志：`dsh-server.log`

常见问题：

| 现象 | 排查 |
| --- | --- |
| 窗口空白 / 打不开 | 先看 `dsh-server.log`；v1.0.1 起已离线内置 dsh，若日志出现 npm 报错，可尝试解压到新目录后重试。 |
| 提示找不到 Node | 预编译包已自带 Node；若你是用源码构建的版本，请确保本机装有 Node.js 22+ 并在 PATH 中。 |
| 任务栏图标不是蓝鲸 | 确保你是直接运行 `DeepSeekHarness.exe`（图标已内嵌），而不是 `.py` 脚本。 |
| 快捷键没反应 | 右键快捷方式 → 属性 → 快捷键重新按一下；或注销重登一次。确认 `.lnk` 在桌面 / 开始菜单。 |
| 更新失败 | 检查网络连接；或手动在 `app` 目录执行 `npm install`。不影响正常使用。 |

---

## 📋 更新日志

### v1.0.3（2026-08-21）

- 🔄 **自动更新**：启动时自动检查 npm 上 dsh 引擎版本，发现新版本时提示一键更新
- 📦 更新只需 npm install，无需重新下载 zip 包
- 💾 24 小时内版本检查结果缓存，不重复联网

### v1.0.2（2026-08-21）

- 🐳 **dsh 引擎升级**：内置 `@deepseek-ai/dsh` 从 `0.1.0-rc.6` → `0.1.1-rc.1`
- 🆕 新增 PowerShell 持久化工具 (`dsh-tool-pwsh-persistent`)
- ⚡ agent preset 配置更新（minimal/cordis/code/standard）
- 📝 editing-cordis-compositions skill 增强

### v1.0.1（2026-08-17）

- 📡 **离线启动**：dsh 应用本体随包分发，不再依赖系统 Node/npm 版本与网络
- 🚫 **修复终端窗口闪现**：所有控制台子进程无窗口化执行
- ⚡ **启动提速**：本地模式跳过 npm 缓存校验（每次省约 10s）；窗口关闭后保留服务，再次打开秒开
- 🐛 保留 v1.0.0 全部健壮性改进（缓存损坏自愈、进度可见、错误可见、WebView2 检测）

### v1.0.0（2026-08-15）

- 首个正式版：原生桌面窗口封装 + 全局快捷键 + 单实例 + 自带 Node 运行时

---

## 🗂 仓库结构

```
├── README.md                     本说明
├── dsh_desktop.py                桌面启动器源码（Python + pywebview）
├── dsh-quit.py                   桌面窗口退出助手
├── .env.example                  环境变量模板
├── assets/
│   └── deepseek-whale.ico        DeepSeek 官方蓝鲸图标
├── agent/
│   ├── README.md                 包装器构建入口
│   ├── LICENSE                   MIT
│   ├── PUBLISH.md                发布指南
│   ├── publish.ps1               一键发布脚本
│   └─ src/
│      ├── dsh_desktop.py         桌面启动器源码
│      ├── assets/deepseek-whale.ico
│      ├── dsh-quit.py
│      ├── create-shortcut.py     生成带 Ctrl+Alt+D 热键的桌面快捷方式
│      └── build.md               从源码构建说明
└── (Releases) DeepSeekHarness-win64.zip   预编译桌面版（含 Node）
```

---

## 📜 许可证

- 本桌面包装器以 **MIT** 许可证发布。
- DeepSeek Harness 本身的许可证见其[官方仓库](https://github.com/deepseek-ai/deepseek-harness)（MIT）。
- DeepSeek 蓝鲸图标为其品牌资产，仅用于个人桌面使用。

---

## ❓ 它是怎么工作的（简述）

`dsh_desktop.py` 启动时：

1. 通过本地控制端口实现**单实例**（重复启动只聚焦已有窗口）。
2. 若 `http://127.0.0.1:3080` 尚未运行，则优先使用本地引擎。需要联网回退时执行 `npx -y @deepseek-ai/dsh@0.1.1-rc.1 web`，版本与内置引擎一致。
3. 等到服务就绪后，用 **pywebview（Edge WebView2）** 打开一个原生窗口加载该地址。
4. 蓝鲸图标内嵌在 exe 资源里，所以任务栏 / 菜单都显示鲸鱼。
