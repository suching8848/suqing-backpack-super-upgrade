# 蘇清的背包超级升级模组 / SuQing’s Backpack Super Upgrades Mod

[简体中文](#中文) · [English](#english)

## B42.23.0 · 2026-12-15

[3832223700 · 1.0.0-rc.4+b42.23.0](https://steamcommunity.com/sharedfiles/filedetails/?id=3832223700) · [SHA-256](publishing/42.23.0-3832223700.json)

新增 42.23.0 分支，保留旧版分支与 Mod ID。保留 rc.4 背包识别和兼容修复。已离线检查版本选择、Lua 编译和配置，实机待验收。

[分支文件清单](publishing/branches-42.23.0.json)列出工坊文件及校验值。完整安装包请使用上面的原工坊条目。部分资源和编译产物仅随工坊包分发。

[3832223700 · 1.0.0-rc.4+b42.23.0](https://steamcommunity.com/sharedfiles/filedetails/?id=3832223700) · [SHA-256](publishing/42.23.0-3832223700.json)

Adds a 42.23.0 branch with the existing Mod IDs and keeps previous builds. Includes the rc.4 backpack recognition and compatibility fixes.Version selection, Lua and configuration were checked offline. In-game checks are pending.

The [branch manifest](publishing/branches-42.23.0.json) lists Workshop file hashes. Install the complete release from the original Workshop page linked above. Some assets and compiled files are distributed in the Workshop package only.

---

**1.0.0-rc.3 · Project Zomboid B42.21–42.22 · 单人候选版 / Single-player release candidate**

## 2026-11-24 配方修复 / Recipe update

猫猫背包专用配方和归来之地大背包超级升级已恢复。对应两个子模组为 1.0.3，主模组保持 1.0.0-rc.3。已在 B42.22.2 单人档复测恢复的升级入口。

The MaoMao backpack recipe and super upgrades for HavenFall large backpacks are available again. The two companion mods use version 1.0.3. The main mod stays at 1.0.0-rc.3. The restored entries were verified in a Build 42.22.2 single-player save.

## 中文

一次性扩充受支持容器的容量。沿用 Mod ID `ExSuQingBackpackSuperUpgrade_4221` 和原配方 ID。可与普通容器升级共存，各自还原。 [普通容器升级模组](https://github.com/suching8848/suqing-container-upgrade)

### 适配和补丁必须一起核对

新超级升级覆盖传奇背包 10 个 ID、行李袋 20 个（十色、两种位置）、腰包 22 个（含隐藏黄色、前后两位置）、挎包 11 个（含隐藏黄色）和开封刀箱 3 个。分别来自 `LBB42`、`LDB42`、`LFB42`、`LSB42`、`LKB42`、`LTWB42`。封装刀箱继续由原配方开封。已有生化背包 EX 记录可继续生效、还原。

作者当前组合还使用[蘇清的僵尸毁灭工程补丁合集 / SuQing’s Project Zomboid Patches](https://github.com/suching8848/suqing-project-zomboid-patches)。**主模组不包含这些独立兼容层；使用对应组合时需要同时安装所列补丁，不能只下载主模组并期待全部扩展生效。**

| 使用组合 | 需要核对的补丁 Mod ID | 作用和边界 |
| --- | --- | --- |
| 猫又岭 / Nekomata Ridge 的容量包装链 | `CodexNekomataEXCompat_4221` | 保留上游容量逻辑并接通已审计的 EX 包装链；未知包装链拒绝接入 |
| 猫猫背包 | `CodexNekomataEXUpgrade_4221` 1.0.3，并启用上一项兼容补丁 | 基础容量 120 → 240，支持还原 |
| 归来之地（HavenFall）大背包 | `Codex_SuQingWearableCompat_4221` 1.0.3 | 20 个基础、T1、T2、T3 背包变体可超级升级及还原，依赖普通容器升级和 HavenFall |

这些是按组合选择的补丁，不应盲目启用整个补丁集合。补丁自己的 `require`、版本检查及加载顺序仍需满足。已有普通升级的背包须先还原，才能进行超级升级。归来之地背包在使用原作者的档位进阶配方前，须先还原已有蘇清升级。

### 安装与使用

1. 正常退出游戏并保留当前进度恢复方案。
2. 复制 `mods/ExSuQingBackpackSuperUpgrade_4221` 到用户的 `Zomboid/mods`，保留 `42` 和 `common` 结构。不要把仓库根当模组目录。
3. 在目标单人档启用本 Mod ID，按来源模组及所选兼容补丁的 `loadModAfter` 加载。仅使用一种同 ID 安装来源。
4. 将容器卸下，放人物主物品栏，清空物品和全部液体，进入制作分类“蘇清·超级升级”。

单次配方要求裁缝 5、针（保留）、40 干净碎布、20 皮革、20 普通线用量、4 高级鱼线用量。普通满卷线 20 用量，高级鱼线满卷 4 用量。真实扣料验收须关闭免费制作与材料绕过。

升级时将未计角色特性的原生基础容量 B 固定为一次性目标 2B，后续取该固定目标与当前原生基础的较大值，再计算角色特性。沙盒容量按各装备来源分别读取。更换行李袋高低背、腰包前后位置和缝拆传奇背包布章时，原记录和容器内容随物品转移。

只叠加普通物品业务容量，保留自重、减重、液体升数、外观、耐久、挂点及原收纳限制。地面方格重量、人物和父容器限制仍有效；原生物理容量提示不一定是实际可用容量。

### 还原、保存与停用

清空并卸下后使用解除配方。完整真实付款返还 50%：20 碎布、10 皮革、10 普通线用量、2 高级鱼线用量。免费制作不产生返料，成功还原清除 EX 自己的状态和账本，不重复返料；普通强化账本独立。

正常保存退出后停用，会关闭 EX 容量效果但保留记录；重新启用恢复同一次强化，不再次收费或翻倍。停用不是还原，不自动返料，建议先清空背包；满载停用后的超载转出、显示与存读档仍需实机验收。

### 验证、素材与维护

这是候选版，不宣称所有特例或多人已验证。保留开发期的受控引擎 fixture 和原生配方测试；新的可移植检查入口见 [验证说明](docs/TESTING.md)。离线 Kahlua、模拟物品和原生解析不等于游戏内转移、贴布换外观、界面与保存重进验收。

仓库内含自制验证工具与 AI 辅助制作的人物样图和图标。原装备及兼容对象的权利归各作者。 [来源与素材](docs/SOURCES.md)

## English

Doubles the base capacity of eligible containers once. This release keeps Mod ID `ExSuQingBackpackSuperUpgrade_4221` and the existing recipe IDs. Ordinary and super upgrades can coexist and be restored independently. [Ordinary Container Upgrades](https://github.com/suching8848/suqing-container-upgrade)

### Check the main mod and its companion patches together

New super upgrades cover 10 Legendary backpacks, 20 duffel bag IDs, 22 waist-pack IDs, 11 satchels, and 3 opened cases. Duffels and waist packs have position variants. The waist packs and satchels include the hidden yellow color. Their original mods are `LBB42`, `LDB42`, `LFB42`, `LSB42`, `LKB42`, and `LTWB42`. Sealed cases still use their original opening recipes. Existing Raccoon City backpack EX records still apply and can be restored.

The author's current combinations also use [SuQing’s Project Zomboid Patches](https://github.com/suching8848/suqing-project-zomboid-patches). **These independent compatibility layers are not bundled with the main mod. Install the listed patches when using their matching combinations; downloading this repository alone does not provide every extension.**

| Combination | Companion patch Mod ID | Purpose and limits |
| --- | --- | --- |
| Nekomata Ridge capacity wrapper chain | `CodexNekomataEXCompat_4221` | Preserves the upstream calculation and connects the audited EX wrapper chain; unknown chains are refused |
| MaoMao backpack | `CodexNekomataEXUpgrade_4221` 1.0.3, plus the compatibility patch above | Upgrades base capacity from 120 to 240 and supports restoration |
| HavenFall large backpacks | `Codex_SuQingWearableCompat_4221` 1.0.3 | Enables super upgrades and restoration for 20 base, T1, T2, and T3 variants. Requires ordinary Container Upgrades and HavenFall |

Select patches for the actual combination; do not enable the whole collection indiscriminately. Their own `require`, version guards and load order still apply. Restore an existing ordinary upgrade before applying EX. Restore any SuQing upgrade on the bag before using the native HavenFall tier recipe.

### Installation and use

1. Exit the game normally and retain a recovery option for current progress.
2. Copy `mods/ExSuQingBackpackSuperUpgrade_4221` into your user's `Zomboid/mods`, preserving `42` and `common`. The repository root is not the installable mod directory.
3. Enable this Mod ID in the target single-player save, respecting the original equipment and selected patches' `loadModAfter`. Keep one installation source for the ID.
4. Unequip the container, place it in main inventory, empty all items and fluids, and use the “SuQing Super Upgrade” crafting category.

One upgrade requires Tailoring 5, a kept needle, 40 clean ripped sheets, 20 leather strips, 20 normal thread uses and 4 premium fishing line uses. A full normal spool has 20 uses; premium line has 4. Disable free crafting/material bypass when testing actual payment.

At upgrade time, the equipment mod's native base capacity B establishes a fixed target of 2B. Later calculations take the larger of that saved target and the current native base, then apply character traits. Duffel and waist-pack position changes and Legendary Backpack patch changes carry the original record and contents across the replacement.

Only ordinary-item business capacity is overlaid. Item weight, weight reduction, fluid liters, appearance, condition, attachments and storage filters remain. Ground-square, character and parent-container limits still apply; the native physical-capacity tooltip may differ from usable capacity.

### Restoration, saves and disabling

Empty and unequip the bag, then use the restore recipe. A fully paid upgrade refunds 50%: 20 sheets, 10 leather, 10 normal thread uses and 2 premium line uses. Free crafting earns no refund. Successful restoration clears only EX's own state/ledger and cannot refund twice; ordinary upgrades have a separate ledger.

After saving and exiting normally, disabling removes the EX capacity effect while retaining its record. Re-enabling restores that same upgrade without further payment or doubling. Disabling is not restoration and grants no automatic refund; empty the bag first. Overfilled-bag transfers, display and save/reload behavior after disabling still require in-game acceptance.

### Validation, assets and maintenance

This is a release candidate, without a claim of full edge-case or multiplayer validation. Controlled engine fixtures and native recipe tests from development are retained; see [Testing](docs/TESTING.md) for the portable entry point. Offline Kahlua, mock items and native parsing do not replace in-game transfer, patch/appearance conversion, UI and save/reload checks.

The repository includes authored validation tools and AI-assisted character sample art and icons. Original equipment and compatibility targets belong to their authors. [Sources and assets](docs/SOURCES.md)

## 相关项目与配置快照

[10 个源码仓库与 42 个 Mod ID](docs/project-index.md) · [2026-11-02 01:10 的单人档启用快照（205 项）](docs/current-single-player-modlist.md) · [作者 Steam 合集](https://steamcommunity.com/sharedfiles/filedetails/?id=3823981387)

源码索引涵盖 42 个 Mod ID。Steam 合集不附带独立本地补丁；按各项目的前置和条件兼容说明选择子项。启用快照不代表每个项目或新增版本均已通过游戏内验收。

## Related projects and setup snapshot

[Ten source repositories and 42 Mod IDs](docs/project-index.md) · [Single-player enabled snapshot: 205 IDs on 2026-11-02 01:10 UTC+08:00](docs/current-single-player-modlist.md) · [Author’s Steam collection](https://steamcommunity.com/sharedfiles/filedetails/?id=3823981387)

The source index covers 42 Mod IDs. The Steam collection does not include separately installed local patches; select entries using each project’s requirements and conditional integration notes. Enabled state does not establish in-game acceptance of every project or new version.
