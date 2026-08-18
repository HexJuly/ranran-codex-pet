# 然然 Codex 宠物

[English](README.md) | **简体中文**

![九种状态总览](previews/contact-sheet.png)

## 九种动画状态

| 状态 | 预览 | 动作设计 |
| --- | --- | --- |
| `idle` | ![idle](previews/idle.gif) | 实验室偶像的待机姿势 |
| `jumping` | ![jumping](previews/jumping.gif) | 用烧杯把便便泼到屏幕上，然后顺着屏幕滑下去 |
| `waving` | ![waving](previews/waving.gif) | 偶像式挥手 |
| `running` | ![running](previews/running.gif) | 左手旋转实验室麦克风，右侧便便同步旋转 |
| `running-left` | ![running-left](previews/running-left.gif) | 放出一大团灰色的屁并向左飞走 |
| `running-right` | ![running-right](previews/running-right.gif) | 放出一大团灰色的屁并向右飞走 |
| `waiting` | ![waiting](previews/waiting.gif) | 进行奇怪的生物实验 |
| `review` | ![review](previews/review.gif) | 用比例真实的移液器戳向屏幕 |
| `failed` | ![failed](previews/failed.gif) | 实验失败后的黑色幽默结局 |

动画通过停留帧和重复关键帧控制播放速度，让重要动作能够清楚地展示出来。

## 安装

### 没有安装 Codex 也可以使用

如果没有安装 Codex，也可以在 Windows 上将然然作为独立桌面宠物使用：

1. 从 [Codex Pet Desktop 发布页面](https://github.com/jieyangxchen/codex-pet-desktop/releases)下载并安装最新版本。
2. 下载本仓库中的 **[ranran-1.0.0.petpack](petpacks/ranran-1.0.0.petpack)**。
3. 打开 Codex Pet Desktop，导入刚刚下载的 `.petpack` 文件。

如果需要在 GitHub 页面中手动寻找，请进入本仓库的 `petpacks` 文件夹，点击 `ranran-1.0.0.petpack`，然后点击页面右上角的 **Download raw file** 下载按钮。上面的粗体链接会直接打开同一个文件。

Codex Pet Desktop 是一个单独的开源桌宠程序，运行时不需要安装 Codex。

### Windows

在仓库目录中打开 PowerShell，然后执行：

```powershell
.\scripts\install.ps1
```

### macOS / Linux

```sh
sh ./scripts/install.sh
```

### 手动安装

将 `pet/` 目录中的两个文件复制到：

```text
~/.codex/pets/ranran/
|-- pet.json
`-- spritesheet.png
```

安装后打开 Codex：

1. 进入 **设置 → 个性化 → 宠物**。
2. 点击 **刷新**。
3. 选择 **然然**，然后点击 **唤醒宠物**。

## 卸载

Windows PowerShell：

```powershell
.\scripts\uninstall.ps1
```

macOS / Linux：

```sh
sh ./scripts/uninstall.sh
```

卸载脚本会先确认清单中的宠物 ID 为 `ranran`，然后只删除 `pets/ranran`。卸载完成后，请返回宠物设置并点击 **刷新**。

## 图集规格

- 图集：`1536 x 1872` RGBA PNG
- 网格：`8 列 x 9 行`
- 单格尺寸：`192 x 208`
- 未使用单格：完全透明
- 状态顺序：`idle`、`jumping`、`waving`、`running`、`running-left`、`running-right`、`waiting`、`review`、`failed`

## 许可协议

安装脚本和文档采用 [MIT License](LICENSE)。角色、美术和动画素材不属于 MIT License 的授权范围，详情请查看 [LICENSE-ASSETS.md](LICENSE-ASSETS.md)。
