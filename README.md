# 自然码九宫格 · Trime

本项目为同文提供自然码双拼九宫格滑动版（`zrm932_flick`），每个音节固定两击，第一击选声母，第二击选韵母，两击都可以自由选择点按或划动。

## 安装

1. 解压 `release.zip`，把其中的配置、`dicts/`、`lua/` 和 `.gram` 文件复制到同文的 Rime 用户目录。
2. 已有自己的 `default.custom.yaml` 时，在现有 `patch.schema_list` 列表中加上 `zrm932_flick`，保留自己启用的方案。已有自定义 `rime.lua` 时，把包里的日期和时间转换器合并进去。
3. 在同文中重新部署，选择「自然码双拼九宫格（滑动版）」，再到主题设置选择「自然码九宫格 · 滑动版」。

## 两击打出「装」

把手指放在 `8` 的键心，**向右一划**，选中声母 `zh`。再从 `3` 的键心**向左一划**，选中韵母 `uang`。两划拼成 `zhuang`，从候选里选「装」。

![从 8 右划选声母 zh，再从 3 左划选韵母 uang](docs/flick-zhongwen.svg)

**想少记一个方向？** 可以点按。比如第一击仍在 `8` 上右划，第二击直接点 `3`，让输入法在 `3` 的韵母组里找。两下都点也行，按 `8 → 3`，再从候选里选字。

同一个键在两击里各有一组读音。试试上面写着 `tuv`、下面写着 `8` 的键。

![tuv（8）键的四向划动与点按。中央显示点按匹配的声母和韵母](docs/flick-8-tuv.svg)

想打数字就向下划，比如从 `8` 向下划，直接输入数字 `8`。`1 qw_` 的右划留空。

## 文件

- `*.schema.yaml` 和 `*.trime.yaml` 是方案和主题。英文键盘、分类符号页等包含在主题文件中。
- `wanxiang.dict.yaml` 导入 `dicts/` 中的公共词库，`wanxiang_symbols.yaml` 提供分类符号。
- `rime.lua`、`lua/` 和 `key_bindings.yaml` 提供运行所需的脚本及按键配置。
- `release.zip` 含可部署文件及完整模型。部署后同文会重新生成 `build/`；个人词频、同步数据和打字统计由各设备保存。

手机有自定义词表时，可把对应的词表复制到 `dicts/`，再将表名加回 `wanxiang.dict.yaml` 的 `import_tables`。

## 词库和模型来源

- 词库、符号表和主题的原始署名见对应文件。
- 语法模型为 amzxyz / 万象拼音数据与工具中心发布的 `wanxiang-lts-zh-hans.gram`，采用 CC BY 4.0，随部署包原样提供。[官方模型发布页](https://github.com/amzxyz/rime-wanxiang-data/releases/tag/LTS) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

**Powered by GPT-6.2 Sol & Gemini 4 Neon**
