# 文件整理助手 v5.0 / File Organizer v5.0

面向 Wallpaper Engine 壁纸库的 Windows 桌面 GUI 工具：**批量整理壁纸文件夹 + 从 `.pkg` 场景包提取图片 + 全文件类型融合去重**。深色现代界面，支持浅色切换、中英文、播放列表分组、路径自动识别、后台驻留、Windows 右键菜单。

A Windows GUI tool for Wallpaper Engine: batch organize wallpapers, extract images from `.pkg`, and merge/dedupe all common file types. Dark modern UI with theme switch, bilingual support, background tray mode, and Windows context menu.

> 版本 v5.0 · 平台 Windows 10/11（64 位） · 无需安装 Python（exe 已内置）

---

## 目录结构 / Contents

```
file-organizer-v5.0/
├── frontend/                     # GUI 界面源码（Python）
│   ├── wallpaper_organizer_gui.py
│   └── app_icon.ico
├── FileOrganizer_v5.0.exe        # 主程序（绿色版，双击即用）
├── FileOrganizer_v5.0_Setup.exe  # 安装包（Inno Setup 向导）
├── FileOrganizer_v5.0_Portable.zip  # 绿色版压缩包
├── 右键菜单组件/                 # Win11 一级菜单组件（可选安装）
└── README.md
```

## 下载方式 / Download

四种方式任选（国内网络建议用加速镜像）：

| 方式 | 说明 |
|---|---|
| **GitHub Releases 直链** | https://github.com/muxiaoyuu/file-organizer/releases |
| **安装包 exe** | `FileOrganizer_v5.0_Setup.exe`（带安装向导、可卸载） |
| **绿色版 zip** | `FileOrganizer_v5.0_Portable.zip`（解压即用、免安装） |
| **国内加速镜像** | `https://gh-proxy.com/` + 原链接（或 `ghproxy.net`、`ghfast.top`） |

加速镜像示例（v5.0 绿色版）：
```
https://gh-proxy.com/https://github.com/muxiaoyuu/file-organizer/releases/download/v5.0/FileOrganizer_v5.0_Portable.zip
```

## 封闭环境 / Self-contained

- **exe 自包含**：内置 Python 解释器与全部依赖（lz4、Pillow、texture2ddecoder、customtkinter、pywinstyles、pystray），无需安装 Python。
- **不污染系统**：配置、日志、已整理记录均存于软件自身目录（`wallpaper_organizer_settings.json`、`wallpaper_move_log.txt`、`wallpaper_done_records.json`），不写用户 AppData、不写系统环境变量、不依赖系统 Python 接口。
- 唯一的系统交互是右键菜单注册表项（可关闭、可卸载，属正常功能）。

## 功能特性

- **壁纸批量整理**：扫描壁纸目录，按播放列表分组，勾选多选，改名并移动到目标目录
- **pkg 多媒体提取**：从 `scene.pkg` 提取图片/动图(GIF)/视频(MP4/WebM)，多帧 tex 合成 GIF
- **全文件类型融合去重**（v5.0 新增）：图片/动图/视频/音乐/文档/表格/演示/代码/压缩包 9 大类
- **大文件采样去重**（v5.0）：10GB 以上文件用「大小+开头+中段+末尾」指纹，秒级去重
- **设置面板**（v5.0）：右键菜单开关、后台驻留、中英文切换、文件类型
- **后台驻留 + 托盘图标**：设置内勾选「关闭窗口时驻留后台」，点 X 最小化到系统托盘
- **Windows 右键菜单**：选中 2+ 文件夹右键「融合文件夹」「批量重命名」，与软件内功能一致
- **Win11 一级菜单**（Bandizip 式）：随包附带右键菜单组件，可装可卸
- **深色/浅色主题**：一键切换，滚动条自适应配色

## 运行方式

1. 双击 `FileOrganizer_v5.0.exe`（绿色版）或安装后从开始菜单启动
2. 首次打开自动扫描壁纸，勾选后点「开始整理」
3. 关闭窗口默认退出；在「设置」里可开启「后台驻留」

## 源码运行 / 打包

```bash
pip install customtkinter pywinstyles pillow lz4 texture2ddecoder pystray
python frontend/wallpaper_organizer_gui.py
```

## License

MIT
