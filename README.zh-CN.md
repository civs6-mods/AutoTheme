# 巨作一键主题化 · AutoTheme

[![Steam 创意工坊当前订阅人数及公开评分](https://raw.githubusercontent.com/civs6-mods/.github/main/assets/workshop/AutoTheme.zh-CN.svg)](https://steamcommunity.com/sharedfiles/filedetails/?id=3840337211) [![最新版本](https://img.shields.io/github/v/release/civs6-mods/AutoTheme?include_prereleases&sort=date&label=%E6%9C%80%E6%96%B0%E7%89%88%E6%9C%AC&color=2563a1)](https://github.com/civs6-mods/AutoTheme/releases) [![GitHub 下载量](https://img.shields.io/github/downloads-pre/civs6-mods/AutoTheme/total?label=GitHub%20%E4%B8%8B%E8%BD%BD%E9%87%8F&color=08765f)](https://github.com/civs6-mods/AutoTheme/releases)

[English](README.md) · **简体中文** · [Steam 创意工坊订阅](https://steamcommunity.com/sharedfiles/filedetails/?id=3840337211) · [下载 0.3.1 安装包](https://github.com/civs6-mods/AutoTheme/releases/download/v0.3.1/AutoTheme-0.3.1.zip)

**巨作一多，不用再挨个试着换。** 在《文明 VI》的巨作面板点击一次，先尝试组合新主题，再整理自己已有的其余藏品。

- **保留已有主题**，优先寻找新的主题组合。
- 整理艺术品、文物、遗物、著作、音乐和公司产品，按实际作品与合法槽位安排。
- 在面板中查看进度，点击停止或关闭窗口即可中止后续整理。

**0.3.1 · 支持单机与联机（联机测试版）。** 无需《和而不同》，游戏内支持简体中文和英语。联机时所有玩家需使用相同版本，每位玩家只整理自己的藏品。

> 如果它帮你省下了整理巨作的时间，也欢迎点一下本页右上角的 **⭐ Star**，支持这个开源项目。谢谢！

## 整理前后，一眼看懂

这次实机演示中，**同一批 24 件藏品经过三次交换，主题由 1 座变为 5 座**。实际效果取决于你拥有的作品和可用的合法槽位。

| 整理前 · 1 座主题 | 整理后 · 5 座主题 |
| --- | --- |
| ![整理前：24 件藏品，1 座主题](workshop/gallery/01-before.jpg) | ![整理后：同一批 24 件藏品，5 座主题](workshop/gallery/02-after.jpg) |

[观看 28 秒实机演示（YouTube）](https://www.youtube.com/watch?v=miwl-MJ0upk)：手动整理 → 一键整理 → 前后对照。

## 安装与使用

订阅工坊，在“额外内容 → 模组”启用“巨作一键主题化 / Great Works Auto Theming”。进入自己的回合，打开巨作窗口，点击“一键主题化”。联机前请所有玩家更新到相同版本，具体见[联机说明](docs/MULTIPLAYER.md)。

手动安装时，下载 [AutoTheme-0.3.1.zip](https://github.com/civs6-mods/AutoTheme/releases/download/v0.3.1/AutoTheme-0.3.1.zip)。退出游戏，解压后将里面的 `AutoTheme` 文件夹复制到《文明 VI》的 `Mods` 目录。安装后应能看到 `Mods/AutoTheme/AutoTheme.modinfo`。如果从源码安装，将仓库中的 `mod` 文件夹复制到同一位置并改名为 `AutoTheme`。

巨作主题化是《文明 VI》本体已有机制，并非《风云变幻》或《和而不同》特有功能。AutoTheme 不依赖《和而不同》，按当前游戏中实际作品、建筑与槽位规则整理；也可与《和而不同》搭配使用。

## 克里斯蒂娜与自动主题化

克里斯蒂娜可以一键补满享受自动主题化的建筑和奇观。例如，美术馆可以收齐同一位艺术家的三件作品，牛津大学可以用两部著作组成主题。其他来源授予的原生自动主题能力也适用。

<details>
<summary>整理规则与边界</summary>

AutoTheme 保留已有主题，遵守艺术品冷却、文物馆满槽转移及槽位类型限制。通过游戏原生移动指令逐笔交换，确认实际槽位内容后再继续。中止时等待已提交的一笔完成，已完成交换保留。整理采用有界启发式规划，不保证全局最优。详见[详细规则](docs/BEHAVIOR.zh-CN.md)与[联机说明](docs/MULTIPLAYER.md)。

</details>

<details>
<summary>开发、验证与打包</summary>

## 开发、验证与打包

参考实现与技术细节见[代码审查](docs/MULTIPLAYER_CODE_REVIEW.zh-CN.md)，验证范围见[技术记录](docs/VERIFICATION.md)。

```sh
python scripts/verify.py
npm ci
python scripts/test.py
python scripts/package.py
```

`mod/` 为可安装源码，`tests/` 为离线回归，`workshop/` 为公开版的封面、双语介绍与实机截图。生成包位于 `dist/AutoTheme-0.3.1.zip`。实现细节与测试记录见[详细规则](docs/BEHAVIOR.zh-CN.md)和[验证记录](docs/VERIFICATION.md)。

</details>

## 参与开发与许可

欢迎通过 [Issues](https://github.com/civs6-mods/AutoTheme/issues) 反馈问题与建议，提供游戏版本、DLC、启用模组、复现步骤及日志报错。也欢迎参与翻译、测试和 Lua / UI 开发并提交 Pull Request。

原创代码采用 [MIT](LICENSE)。游戏截图及游戏内容的权利归各自权利人；演示配乐另按其授权署名，见[配乐说明](docs/MUSIC-CREDIT.txt)。非 Firaxis、2K、Aspyr 或 HD 官方作品。
