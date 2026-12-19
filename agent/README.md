# DeepSeek Harness · Windows 启动器源码

[简体中文](#中文) · [English](#english)

## 中文

[返回完整说明](../README.md) · [构建步骤](src/build.md) · [启动器](src/dsh_desktop.py)

此目录包含桌面包装器的构建材料。从仓库根目录运行以下命令。构建环境需要 Windows 10/11、WebView2、Python 3.13+ 和 Node.js 22+。构建指南中的 `src` 指本目录下的 `src`。

```powershell
cd agent/src
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install pywebview pywin32 pyinstaller
```

按构建指南准备 Node 运行时和应用依赖后再打包。快捷方式脚本见 [create-shortcut.py](src/create-shortcut.py)。

## English

[Full guide](../README.md) · [Build instructions](src/build.md) · [Launcher source](src/dsh_desktop.py)

This directory contains the Windows wrapper. Use Windows 10/11, WebView2, Python 3.13+ and Node.js 22+. Run the PowerShell commands above from the repository root to prepare the environment. Follow the build guide to stage Node and the application dependencies before packaging. The [shortcut helper](src/create-shortcut.py) uses pywin32. For packaged downloads and version differences, see the main guide.
