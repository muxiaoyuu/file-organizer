# 文件整理助手（wallpaper） / File Organizer (wallpaper)

一个面向 Wallpaper Engine 壁纸库的桌面 GUI 工具：**批量整理壁纸文件夹 + 从 `.pkg` 场景包提取图片 + 全文件类型融合去重**。深色现代界面，支持浅色切换、中英文、播放列表分组、路径自动识别、Windows 右键菜单。

A desktop GUI tool for Wallpaper Engine: batch organize wallpapers, extract images from `.pkg`, and merge/dedupe all common file types. Dark modern UI with theme switch, bilingual support, and Windows context menu integration.

> 版本：v5.0　|　平台：Windows　|　Python 3.14（exe 已内置，无需配置）

---

## 版本下载 / Downloads

所有历史版本均可在 **GitHub Releases** 下载（从 v4.0 起）：
All historical releases are available on **GitHub Releases** (from v4.0 onwards):

👉 **https://github.com/muxiaoyuu/file-organizer/releases**

### 各版本 / Available versions

| 版本 | 主要提升 | 下载 |
|---|---|---|
| **v5.0**（最新） | 更名文件整理助手；设置面板（中英文/文件类型）；全类型融合去重、大文件采样；修复右键菜单 | [Release 页面](https://github.com/muxiaoyuu/file-organizer/releases/tag/v5.0) |
| **v4.1** | Windows 右键菜单融合/批量重命名 | [Release 页面](https://github.com/muxiaoyuu/file-organizer/releases/tag/v4.1) |
| **v4.0** | 列表改虚拟滚动，499 壁纸刷新 0.02 秒，控件恒定约 20 个 | [Release 页面](https://github.com/muxiaoyuu/file-organizer/releases/tag/v4.0) |

### 四种下载方式 / Four download methods

每个版本都提供以下四种获取方式（国内网络建议优先用「方式四」加速镜像）：
Each version offers the following four ways to download (users in mainland China may prefer Method 4, the accelerator mirror):

#### 方式一：GitHub Releases 直链 / Direct link

| 类型 Type | 文件 File | 直链 Direct link |
|---|---|---|
| 安装包 Installer | `FileOrganizer_v5.0_Setup.exe`（33.9 MB） | [下载 Download](https://github.com/muxiaoyuu/file-organizer/releases/download/v5.0/FileOrganizer_v5.0_Setup.exe) |
| 绿色版 Portable | `FileOrganizer_v5.0_Portable.zip`（32.0 MB） | [下载 Download](https://github.com/muxiaoyuu/file-organizer/releases/download/v5.0/FileOrganizer_v5.0_Portable.zip) |

> 历史版本直链同理，把链接里的 `v5.0` 替换成 `v4.1` / `v4.0` 即可。Older versions follow the same pattern — replace `v5.0` in the URL with `v4.1` / `v4.0`.

#### 方式二：安装包 exe / Installer

**安装包 / Installer**（`FileOrganizer_vX.X_Setup.exe`）：带安装向导，可**选择安装位置**、创建桌面/开始菜单快捷方式，支持卸载。适合长期固定使用。
Setup wizard with **configurable install location**, desktop/Start menu shortcuts, and uninstall support. Best for permanent use.

👉 在 [Releases 页面](https://github.com/muxiaoyuu/file-organizer/releases) 下载 `FileOrganizer_vX.X_Setup.exe`。

#### 方式三：绿色版 zip / Portable ZIP

**绿色版 / Portable ZIP**（`FileOrganizer_vX.X_Portable.zip`）：解压即用，不写注册表、不留安装痕迹。适合 U 盘携带或临时使用。
Extract and run, no registry changes, no install traces. Best for USB drives or temporary use.

👉 在 [Releases 页面](https://github.com/muxiaoyuu/file-organizer/releases) 下载 `FileOrganizer_vX.X_Portable.zip`。

#### 方式四：国内加速镜像 / Accelerator mirror（国内推荐）

GitHub 直连下载慢或失败时，把任意 Release 直链前缀换成以下任一加速镜像即可（实测可用）：
If GitHub direct download is slow or failing, prepend any of the following mirrors to the direct link (verified working):

- `https://gh-proxy.com/` + 原链接（实测可用，推荐）
- `https://ghproxy.net/` + 原链接
- `https://ghfast.top/` + 原链接

**示例 / Example**（v5.0 绿色版，经 gh-proxy.com 加速）：
```
https://gh-proxy.com/https://github.com/muxiaoyuu/file-organizer/releases/download/v5.0/FileOrganizer_v5.0_Portable.zip
```

> 用法就是把完整的 GitHub 链接拼接在镜像域名后面，链接本身不用改。第一个镜像失效时换下一个即可。用法：把完整的 GitHub 链接拼接在镜像域名后面，链接本身不用改。第一个镜像失效时换下一个即可。

### 运行环境 / System requirements

- Windows 10 / 11（64 位）；**无需安装 Python**，exe 已内置解释器和全部依赖
- Windows 10/11 (64-bit); **No Python required** — the exe bundles the interpreter and all dependencies
- 约 40 MB 可用磁盘空间 / About 40 MB free disk space
- 详细的逐版本中英文说明见各 Release 页面的说明（或仓库内 `CHANGELOG.md`）
- Detailed bilingual version notes are in each release's description (or `CHANGELOG.md` in the repo)

---

## 功能特性

- **壁纸批量整理**：扫描 Wallpaper Engine 壁纸目录，勾选多选，按规则改名并移动到目标目录
- **播放列表分组**：读取 `config.json`，识别软件内的播放列表（如"新文件夹/新文件夹2"），按分组筛选
- **多来源识别**：按 `directories` → `files` → `pkg提取` → 其他文件夹（递归扫描所有图片）的优先级识别壁纸图片；自动排除 `preview.jpg` 等预览图
- **pkg 多媒体提取**：从 `scene.pkg` 提取**图片、动图(GIF)、视频(MP4/WebM)**，多帧 tex 合成 GIF，视频纹理导出 MP4，按 `001.jpg、002.gif、003.mp4…` 编号，放入 `标题-NP` 文件夹
- **拖拽提取**：把 `.pkg` 文件拖到界面标签页，单独提取图片到 `目标目录\包名\`
- **路径自动识别**：从注册表自动定位 Steam 安装目录，推导壁纸目录和配置文件，结果缓存，失效时自动重新识别
- **现代界面**：CustomTkinter 深色主题 + pywinstyles 标题栏，浅色/深色一键切换，Word 式顶部标签栏
- **安全选择**：默认全部不选；全选/全不选只作用于当前搜索结果；整理前弹窗确认份数，避免误操作
- **Windows 右键菜单**：资源管理器选中 2 个以上文件夹右键可「融合文件夹」「批量重命名」，功能与软件内一致（**打开软件默认自动注册**，可在「设置」里勾选开关或手动卸载，无需管理员权限）
- **Win11 一级菜单折叠显示（Bandizip 式）**：随包附带「右键菜单组件」，运行一次 `右键菜单组件/install_menu.ps1`（管理员），右键文件夹即在 Win11 新菜单**顶层**显示「文件整理助手（wallpaper）」→ 展开「批量重命名」「文件夹融合去重」，**常驻显示**无需点「显示更多选项」；用 `uninstall_menu.ps1`（管理员）卸载（组件会导入自签证书+安装 MSIX 包，需管理员权限）
- **设置面板**（v5.0）：主题按钮右侧「设置」可配置右键菜单开关、中英文切换、融合/去重支持的文件类型（9 大类）
- **全文件类型融合**（v5.0）：图片/动图/视频/音乐/文档/表格/演示/代码/压缩包均可融合去重，编号保留原扩展名
- **大文件采样去重**（v5.0）：10GB 以上文件用「大小+开头+中段+末尾」指纹，秒级去重不爆内存
- **整理前/整理后页面**：整理前列表标记"已整理"；整理后页可扫描目标目录的文件夹
- **文件夹融合**：勾选多个文件夹，按**图片内容**去重（非文件名）；弹窗新文件夹名默认带实际张数P，两个选项（删除原文件夹 / 重命名 001-999）默认不勾选，按需勾选
- **重命名按钮**：整理后页选中单个文件夹可重命名；融合弹窗内置重命名输入框
- **批量改名**：页面勾选≥2个文件夹后点按钮，统一加文字（开头/末尾）、删编号字段（输入 `No-123` 自动识别 `No-数字` 并删除）、删指定文字、删字数（开头/末尾）；可选"改名后保持选中"方便连续改名
- **单文件夹重排**：把文件夹内图片重命名为 001-999
- **多语言文件名**：UTF-8 / 中文 GB18030 / 日文 Shift-JIS / 韩文 EUC-KR 自适应解码
- **大文件友好**：扫描只读 pkg 文件头，不解码、不全读，实测 998 MB 的 pkg 也能秒扫不卡

## 快速开始

### 方式一：下载 exe 直接运行（推荐）

1. 从 [GitHub Releases](https://github.com/muxiaoyuu/file-organizer/releases) 下载 **安装包** 或 **绿色版**（见上文下载直链）
2. 安装包：双击安装向导，选择位置并创建快捷方式；绿色版：解压即用
3. 双击运行，无需安装 Python；首次打开自动扫描壁纸，勾选后点"开始整理"

### 方式二：源码运行

```bash
pip install customtkinter pywinstyles pillow lz4 texture2ddecoder
python wallpaper_organizer_gui.py
```

### 自行打包 exe

```bat
D:\28182\two\python.exe -m PyInstaller --clean --onefile --windowed --name "文件整理助手" ^
  --icon app_icon.ico --add-data "app_icon.ico;." ^
  --collect-all customtkinter --collect-all pywinstyles ^
  --hidden-import darkdetect --hidden-import lz4 --hidden-import PIL --hidden-import texture2ddecoder ^
  --hidden-import winreg ^
  wallpaper_organizer_gui.py
copy /Y dist\文件整理助手.exe 文件整理助手.exe
```

## 界面一览

```
壁纸整理工具（wallpaper）  v2.5      [壁纸整理][pkg提取][日志]      [☀ 浅色]

壁纸目录：[D:\steam\...\431960]       [浏览] [扫描壁纸]
目标目录：[D:\ye\good]               [浏览] [打开]
wallpaper内的分组：[全部▾]  搜索：[____]  [全选][全不选][添加图片…]

选 │ 壁纸名称              │ wallpaper内的分组 │ ID          │ 图片数 │ 来源
☑ │ NinJa阿寨寨-赎罪修女   │ 新文件夹          │ 2906473041 │ 12     │ directories
☐ │ Fantasy               │ 未分组            │ 2772653062 │ 4      │ pkg

[扫描完成：88 个壁纸（directories 17 / pkg 54）]   [仅预览] [开始整理]
```

顶部四个标签切换：**整理前**（批量整理，已整理的会标记）、**整理后**（扫描目标目录文件夹，支持 2-4 个融合去重、单文件夹重排 001-999）、**pkg提取**（拖拽单独提取）、**日志**（运行日志）。

## 命名规则

- 标题来自 `project.json`，所有符号（空格、标点、括号等）统一替换为 `-`，多个 `-` 合并为一个，只保留中/日/韩/英文字和数字；如 `云溪溪 - 奶桃桃 顺从 【横屏部分】` → `云溪溪-奶桃桃-顺从-横屏部分`
- 文件夹名：`标题-<图片数>P`，例如 `NinJa阿寨寨赎罪修女-12P`
- pkg 提取的图片：按 `01.jpg`、`02.png`… 依次编号
- 重名自动加 `_1`、`_2` 后缀

## 技术栈

| 用途 | 依赖 |
| --- | --- |
| GUI 框架 | CustomTkinter（现代深色主题） |
| 窗口美化 / 拖拽 | pywinstyles |
| pkg 解析 / 图片解码 | lz4、Pillow、texture2ddecoder |
| 打包 | PyInstaller |

## 文件说明

| 文件 | 用途 |
| --- | --- |
| `wallpaper_organizer_gui.py` | 主程序源码 |
| `app_icon.ico` / `app_icon.png` | 软件图标 |
| `壁纸整理工具-使用说明.md` | 详细使用文档 |
| `CHANGELOG.md` | 版本演进记录（中英文） |
| `wallpaper_organizer_settings.json` | 设置与路径缓存（运行时生成，已 gitignore） |

> 打包产物（exe / 安装包 / 绿色版 zip）统一发布在 [GitHub Releases](https://github.com/muxiaoyuu/file-organizer/releases)，不放入源码仓库，保持仓库轻量。

## 版本历史

- **v5.0** — 更名文件整理助手；设置面板(中英文/文件类型)；全类型融合去重+大文件采样；修复右键菜单
- **v4.1** — Windows右键菜单融合/批量重命名（单exe多身份）
- **v4.0** — 整理前页改虚拟滚动（VirtualList），控件数恒定约20个，499壁纸刷新0.02秒
- **v3.17** — 按钮"序号重排"、hover 变色、搜索标签去冒号、主题切换提速
- **v3.16** — 重命名/改名/融合/重排后不自动刷新，改手动点『刷新列表』，减少卡顿
- **v3.15** — 整理后按 Windows 名称排序(中文拼音)+升降序切换；重命名/改名/融合/重排加百分比进度弹窗
- **v3.14** — 批量改名恢复页面勾选；弹窗加"改名后仍保持选中"选项（默认不勾选）
- **v3.13** — 整理后页自然排序、默认删空文件夹、加搜索框，切换时隐藏顶部工具条上移
- **v3.12** — 对勾改蓝底白勾更清晰；表头与行对齐；批量改名弹窗内勾选（默认全不选）
- **v3.11** — 大列表性能优化：原生 tk 行控件 + 行复用 + 分批渲染，499 壁纸不卡
- **v3.10** — 批量改名新增"删编号字段"（输入 No-123 自动识别 No-数字 并删除）
- **v3.9** — 批量改名新增"删文字"模式（按指定文字删除，非按字数）
- **v3.8** — 融合弹窗默认勾选删除原文件夹；整理后页批量改名（多文件夹统一加字/删字数）
- **v3.7** — pkg 完整提取图片/动图(GIF)/视频(MP4)，多帧 tex 合成 GIF，视频纹理导出 MP4
- **v3.6** — 图片来源按 directories→files→pkg→其他文件夹 识别，排除 preview 预览图
- **v3.5** — 融合弹窗两个选项默认不勾选；新文件夹名默认带去重后实际张数P
- **v3.4** — 整理后页加重命名按钮；融合弹窗加重命名框
- **v3.3** — 命名所有符号替换为 `-`，只留文字-文字，多个 `-` 合并为一个
- **v3.2** — 融合弹窗两个默认勾选（删除原文件夹 / 重命名001-999）；单文件夹重排独立按钮
- **v3.1** — 融合保留原名改数量P；融合后默认删除原文件夹（可勾选）；融合按钮简化
- **v3.0** — 整理前/整理后页面；已整理标记；文件夹内容去重融合；单文件夹 001-999 重排；多语言文件名识别
- **v2.6** — 默认不选；分组加"主页"；搜索按钮；全选作用于当前结果；整理前确认弹窗
- **v2.5** — 表头上移，布局更紧凑
- **v2.4** — 底部栏真正固定，窗口缩放不消失
- **v2.3** — 命名空格改连字符；底部栏固定宽度
- **v2.2** — 工具条上移；搜索防抖；版本号规范化
- **v2.1** — CustomTkinter 深色界面；标签栏集成标题栏；盘符大写
- **v2.0** — 字体放大；播放列表分组；pkg 提取；拖拽提取

## License

MIT
