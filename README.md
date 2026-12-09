# 小宇宙 · 播客下载器 v1.2

> **⚠️ 免责声明：本工具仅供个人学习 Python 编程、tkinter GUI 开发、API 交互、网络爬虫技术研究使用。严禁用于任何商业用途或大规模批量下载。通过本工具下载的所有音频内容，其版权及知识产权归原平台及原作者所有。下载后请在 24 小时内删除，如需长期保留请通过官方 App 购买正版或订阅。使用本工具即表示您同意承担全部法律责任。**

---

小宇宙播客批量下载器，纯 Python 标准库 + tkinter GUI。需要一个自己的登录令牌。

## 下载即用

到 [Releases](../../releases/latest) 拿 `XiaoYuZhou-DL.exe`，双击就能开，不用装 Python。
ffmpeg 已打在 exe 里，选 MP3 直接能转。

首次启动会在 exe 旁边生成 `downloads/`、`settings.json`、`xiaoyuzhou.db` 三样东西，删掉就是全新状态。

## 功能

- 自动获取节目列表（支持批量播客）
- 增量检测：已下载自动跳过
- 发现推荐页：内置 47 个精选播客
- 下载队列页：实时百分比进度
- 多线程并发下载
- ffmpeg M4A→MP3 转码
- 含 `token_helper.py` 辅助获取登录令牌
- 关于页可一键打开仓库、检查更新、跳到兰兰软件集

## 隐私

这是本软件最该说清楚的地方：

- **令牌只存在本机** `settings.json` 里，不写进日志，不上传到任何地方
- **手机号只在用短信登录时存进本机配置**，用来下次换令牌；不显示、不写日志、不发往第三方
- **下载记录只写本机**数据库，卸载或删掉即清空
- 平时不联网；只有你点「检查更新」时向 GitHub 发一次请求，不带任何标识
- 没有统计、没有广告、安装包里没有第三方 SDK
- `token_helper.py` 是抓浏览器已登录会话里的令牌，只在你本机跑，抓到就直接写进本机配置

## 运行

```bash
python xiaoyuzhou_watcher.py
```

要求：Python 3.8+，ffmpeg（可选），需手动获取 access_token。

## 获取令牌

1. 运行 `python token_helper.py` 尝试自动提取
2. 或手动获取：打开网页版 → 开发者工具 → Network → 找到任意 API 请求 → 复制 Authorization 请求头的值
3. 粘贴到设置页的 Token 框，点「Token登录」

## 使用流程

1. 设置页粘贴 access_token 并登录
2. 左侧播客列表添加播客 ID
3. 点击播客名称自动获取节目
4. 勾选 → 下载

## 版本记录

### v1.2（2026-12-09）

- **修复打不开**：双击 `run.bat` 一闪而过，是因为 PATH 里的 Python 是精简版、没有 tkinter。现在会自动挑一个带 tkinter 的解释器，找不到就给中文提示；同时提供免安装的 exe
- **exe 内嵌 ffmpeg**，选 MP3 不再需要另外放 ffmpeg.exe
- **首次运行自动建下载目录**，并生成 `settings.json`
- **关于页按新规范重做**：打开仓库 / 检查更新 / 兰兰软件集三个按钮，地址写死并做白名单
- **配置与 ID 清单不再进仓库**：`settings.json`（含令牌字段）、播客 ID 清单已从版本库移除，改为 `*.example.json` / `*.example.txt` 模板

### v1.1

- 下载队列、发现推荐、并发下载

## 技术栈

`tkinter` / `urllib` / `re` / `threading` / `sqlite3` / `json` — 纯标准库，零第三方依赖

## 许可

MIT License。

本软件以 MIT 许可发布。欢迎任何人 fork、修改、再分发——包括做成你自己的版本，都不用事先告知作者。官方构建只在本仓库的 Releases 发布；其它账号下的同名项目由各自的作者维护，版本号与构建也由他们决定。

Released under the MIT License. Forking, modifying and redistributing are all welcome — including shipping your own edition — with no need to ask first. Official builds are published only in this repository's Releases; same-named projects under other accounts are maintained by their own authors, with their own version numbers and builds.

© 永远的兰兰 · Lanlan Eternal
