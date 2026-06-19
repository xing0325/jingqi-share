# 在惊奇分享 · chichu 的一年

单页滚动展示站。按 **7 大主题**讲 chichu 这一年的 build in public 探索 —— 既能当现场分享的**提词器**，也能直接发链接当**作品集**。零依赖，纯 HTML/CSS/JS。

## 怎么打开（⚠️ 互动画板需要本地服务器）

**方式一（最省事）**：双击 `启动.bat`，会自动开服务器并打开浏览器。

**方式二（命令行）**：
```
py -3.12 -m http.server 8123 --directory .
```
然后浏览器打开 http://localhost:8123/

> 直接双击 `index.html`（file://）也能看页面，但第 04 屏的三个答辩画板（Excalidraw / Canvas）必须通过 `http://localhost` 才能加载。讲之前先用上面的方式起服务器。

## 7 个板块（顺序 = 你原本的顺序）
1. 平面设计技术的变化（小丑牌 → YES, → 地铁人生列车）
2. 给学校做的网站（嬷法大逃杀 · 钥匙玩校）
3. 我的个人网站（兰多·诺里斯设计逻辑）
4. 介绍我的电脑（桌面排版 · Obsidian · Excalidraw · Claudian）→ 三个答辩画板可缩放拖动
5. 各种好玩儿的探索（cardputer/Bruce · CAI · 银饰「关系 ring」）
6. 支持同龄人（好奇黑客松 · 给点子 · 教 git/github）
7. 自媒体账号 + 联系方式

## 文件结构
- `index.html` — 全部内容 + 样式 + 画板渲染器
- `assets/img/` — 海报、实拍图、名片
- `assets/boards/` — 三个答辩画板数据
  - `ex_scholarship_26spring.json`（2026春 奖学金答辩 · Excalidraw，含 13 张图）
  - `ex_spark_brain.json`（个人 spark：我的外接大脑 · Excalidraw）
  - `canvas_25winter.json`（2025冬 奖学金答辩 · Obsidian Canvas，含 28 张图）
  - `img/` — 画板内引用的图片
- `*.lz.txt` — Excalidraw 原始压缩数据备份（无视即可）

## 画板是怎么渲染的
Obsidian 的 `.excalidraw.md` 是 LZString 压缩的，已解压成普通 JSON；`.canvas` 是开放 JSON 格式。`index.html` 里写了一个轻量渲染器把它们画成 SVG，并支持**滚轮缩放 / 拖拽平移 / 复位**，不用截图。
