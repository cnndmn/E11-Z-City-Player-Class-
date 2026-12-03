# E11 NTF · 九尾狐（MTF-E11）

> Z-City 职业扩展插件（非独立插件）· Garry's Mod

把机动作战特遣队 **E11「九尾狐」** 搬进 Z-City：自带新版夜视仪、防毒面具与耳机，
在毒气、恐慌与高强度交火中保持战斗力。

## 特性

| 类别 | 内容 |
|---|---|
| 外观 | 九尾狐制式模型（外部工坊引用）；Z-City 内显示名前缀 `{MTF E11 NTF} ` + 深棕色 `#654321` |
| 体质 | 后座 ×0.78 · 近战 ×1.35 · 流血 ×0.88 · 腿力 ×1.22 · 耐力回复 ×1.35 · 移速 ×1.22 |
| 抗疼 | 每次受伤新增痛觉 ×0.85（覆盖枪击/爆炸、近战、摔伤三条路径；只削新增量、不叠加） |
| 护甲 | 分层防弹：头 13 / 上臂 10 / 颈·躯干 14；子弹/霰弹钝伤吸收 20%；爆头掉甲 + 掉夜视仪 |
| 装备 | 新版夜视仪（EYES 槽，秒开、不可脱）、防毒面具 `mask2`（face 槽仅允许 mask2）、耳机 `headphones1` |
| 语音 | 13 句战术语音轮盘；疼痛 > 60 时自动回退本体痛呼 |
| 精神 | 检测到 ISM（RemorseISM）时免疫抑郁 / 恐慌（运行时检测，不依赖加载顺序） |
| 性能 | 突甲特效节流、`EffectData` 复用、护甲板只插一次；高频射击不拖慢判定 |
| 兼容 | 不修改 Z-City 本体与任何第三方插件文件，只调用其公开 API；所有状态只写角色自己的表 |

## 前置依赖

| 依赖 | Workshop ID | 说明 |
|---|---|---|
| Z-City 本体 | `3657285193` | 必需 |
| Z-City Content | `3657294321` | 必需 |
| 九尾狐模型包 | `2900942625` | 必需（模型/材质不在本仓库） |
| RemorseISM（ISM 健康分支） | — | 可选，装了才启用精神免疫 |

> 启动时若缺少前置，控制台会打印 `[E11NTF] 未加载：缺少前置…`，不影响本体运行。

## 安装

**方式一：文件夹**
1. 把仓库放进 `garrysmod/addons/E11_NTF/`（保持 `lua/`、`sound/` 结构）；
2. 订阅并挂载上表前置；
3. 重启服务器 / 重开游戏。

**方式二：创意工坊**
订阅后由服务器端 `resource.AddWorkshop` 自动下发模型包，进服即可使用。

## 配置

改 `lua/e11ntf/sh_mtfe11.lua` 顶部的 `MTFE11.CFG`：

| 字段 | 默认 | 说明 |
|---|---|---|
| `RECOILMUL` | 0.78 | 后座 / 散布 / 换弹速度倍率 |
| `MELEESPEED` | 1.35 | 近战伤害倍率（`ply.MeleeDamageMul`） |
| `BLEEDINGMUL` | 0.88 | 流血速率 |
| `LEGSTRENGTH` | 1.22 | 踢腿伤害（`org.legstrength`） |
| `PAINMUL` | 0.85 | 新增痛觉倍率 |
| `ARMOR_BLUNT_KEEP` | 0.80 | 护甲钝伤吸收（0.80 = 吸收 20%） |
| `STAMINA_REGEN` | 1.35 | 耐力回复倍率 |
| `SPEED_MUL` | 1.22 | 移速倍率 |

护甲防弹指数在 `lua/e11ntf/sh_mtfe11_armor.lua` 顶部：
`HEAD_RATING = 13` / `ARM_RATING = 10` / `ARMOR_RATING = 14`。

## 指令

| 指令 | 说明 |
|---|---|
| `mtfe11_class [玩家名]` | 切换 / 指定九尾狐职业（调试用） |

## 目录结构

```
lua/autorun/sh_e11ntf_loader.lua    挂载入口（前置检测 + 原子加载）
lua/autorun/mwiireyesdeadnight.lua  模型登记（player_manager）
lua/e11ntf/sh_mtfe11.lua            职业主文件（体质 / 伤害 / 装备 / 语音开关）
lua/e11ntf/sh_mtfe11_armor.lua      护甲系统（分层防弹 / 碎裂 / 尸体）
lua/e11ntf/sh_mtfe11_voice.lua      语音轮盘
sound/ntf_vo/                       语音文件（第三方音频，不入库）
```

## 版权与许可

- **代码**：AGPL-3.0，见 [LICENSE](LICENSE)。
- **模型 / 材质**：不在本仓库；版权归原作者（Workshop `2900942625`），本项目仅外部引用：
- https://steamcommunity.com/sharedfiles/filedetails/?id=2900942625
- **语音**：`sound/ntf_vo/` 为第三方音频素材（不受AGPLv3保护，且禁止单独提取再分发），作者是：
- https://steamcommunity.com/id/LUAHACK3R
- 以及mod界面：
- https://steamcommunity.com/sharedfiles/filedetails/?id=2813457192
- 本项目是 Z-City 的社区扩展，与 Z-City、Garry's Mod、Valve 无隶属关系。

第三方组件与致谢见 [THIRD_PARTY.md](THIRD_PARTY.md)，版本记录见 [CHANGELOG.md](CHANGELOG.md)。
