# MCBE Commands Lab（基岩版纯指令研究开源库）

这里集中开源 [NEMC Studio](https://github.com/nemc-studio)（[`nemc-studio/commands-lab`](https://github.com/nemc-studio/commands-lab)）用纯原版命令方块（0 插件 / 0 行为包 / 0 资源包）探索出的 Minecraft 基岩版（网易 1.21.50+）底层机制实验与工程成品。

## 开源成品目录

| 项目 | 适用版本 | 核心机制 | 规格 | 下载 / 源码 |
|---|---|---|---|---|
| [FMBE 视角悬浮菜单 V2（TLS 8 通道轮转心跳版）](projects/fmbe-snowball-menu-v2-tls/) | 网易基岩版 `1.21.50` | `t.*` 渲染线程 TLS 跨实体透传 + 8 通道轮转 + `mod 4096` 连续步进心跳 + `12 tick` 永久冻结；第一/第三人称原地秒开、0 闪屏 | 334 命令方块 / 7 条链 | [Releases 下载](https://github.com/nemc-studio/commands-lab/releases/tag/fmbe-snowball-menu-v2-tls) · [源码目录](projects/fmbe-snowball-menu-v2-tls/) |

## 通用导入提示

- 含长 `EX-FMBE` `playanimation` 命令（单条可超 `1 KB`，远超聊天栏 460B 上限）的项目，请直接下载对应 Release 里的 `.bdx` 包导入常加载区，不要手动敲聊天栏。
- 欢迎二次魔改与基于同类底层原理整活，转载或二改保留署名即可（MIT License）。
