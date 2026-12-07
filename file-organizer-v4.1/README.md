# 文件整理助手 v4.1 / File Organizer v4.1

面向 Wallpaper Engine 壁纸库的 Windows 桌面 GUI 工具：**批量整理壁纸文件夹 + 从 `.pkg` 场景包提取图片 + 文件夹融合去重**。深色现代界面，支持浅色切换、播放列表分组、路径自动识别、后台驻留、Windows 右键菜单。

A Windows GUI tool for Wallpaper Engine: batch organize wallpapers, extract images from `.pkg`, and merge/dedupe folders. Dark modern UI with theme switch, background tray mode, and Windows context menu.

> 版本 v4.1 · 平台 Windows 10/11（64 位） · 无需安装 Python（exe 已内置）

---

## 目录结构 / Contents

```
file-organizer-v4.1/
├── frontend/                     # GUI 界面源码（Python）
│   ├── wallpaper_organizer_gui.py
│   └── app_icon.ico
├── 壁纸整理工具.exe              # 主程序（绿色版，双击即用）
├── FileOrganizer_v4.1_Setup.exe  # 安装包（Inno Setup 向导）
├── FileOrganizer_v4.1_Portable.zip  # 绿色版压缩包
├── ContextMenu/                  # Win11 一级菜单组件（可选安装）
└── README.md
```

## 下载方式 / Download

四种方式任选（国内网络建议用加速镜像）：

| 方式 | 说明 |
|---|---|
| **GitHub Releases 直链** | https://github.com/muxiaoyuu/file-organizer/releases |
| **安装包 exe** | `FileOrganizer_v4.1_Setup.exe`（带安装向导、可卸载） |
| **绿色版 zip** | `FileOrganizer_v4.1_Portable.zip`（解压即用、免安装） |
| **国内加速镜像** | `https://gh-proxy.com/` + 原链接（或 `ghproxy.net`、`ghfast.top`） |

加速镜像示例（v4.1 绿色版）：
```
https://gh-proxy.com/https://github.com/muxiaoyuu/file-organizer/releases/download/v4.1/FileOrganizer_v4.1_Portable.zip
```

## 封闭环境 / Self-contained

- **exe 自包含**：内置 Python 解释器与全部依赖，无需安装 Python。
- **不污染系统**：配置、日志、已整理记录均存于软件自身目录，不写用户 AppData、不写系统环境变量、不依赖系统 Python 接口。
- 唯一的系统交互是右键菜单注册表项（可卸载）。

## 功能特性

- **壁纸批量整理**：扫描壁纸目录，按播放列表分组，勾选多选，改名并移动
- **pkg 多媒体提取**：从 `scene.pkg` 提取图片/动图(GIF)/视频(MP4/WebM)
- **文件夹融合去重**：按图片内容去重（非文件名），重排 001-999
- **批量改名**：加前后缀、删编号字段、删指定文字、删字数
- **后台驻留 + 托盘图标**：右键菜单设置里勾选「关闭时驻留后台」，点 X 最小化到托盘
- **Windows 右键菜单**：选中 2+ 文件夹右键「融合文件夹」「批量重命名」，与软件内功能一致
- **Win11 一级菜单**（Bandizip 式）：随包附带右键菜单组件，可装可卸
- **深色/浅色主题**：一键切换，滚动条自适应配色

## 运行方式

1. 双击 `FileOrganizer_v4.1.exe`（绿色版）或安装后从开始菜单启动
2. 首次打开自动扫描壁纸，勾选后点「开始整理」
3. 关闭窗口默认退出；在右键菜单设置里可开启「后台驻留」

## 源码运行 / 打包

```bash
pip install customtkinter pywinstyles pillow lz4 texture2ddecoder pystray
python frontend/wallpaper_organizer_gui.py
```

## License

MIT
