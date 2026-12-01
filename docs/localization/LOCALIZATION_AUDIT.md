# BiliSail 本地化审计（英文 / 越南语）

对应计划：[LOCALIZATION_IMPLEMENTATION_PLAN.md](../../LOCALIZATION_IMPLEMENTATION_PLAN.md)。本文记录现状，随各阶段更新。

## 现有架构（审计结论：Case A，无本地化基础设施）

- 根组件：`lib/app/bili_app.dart` 的 `MaterialApp.router`，另有桌面独立播放窗口 `lib/app/workspace_playback_window.dart` 的嵌套 `MaterialApp`。UI 包为 `material_ui`，其 `GlobalMaterialLocalizations` 已含 `en`、`vi`、`zh`。
- 状态管理：Riverpod；路由：go_router；设置：`AppSettings` + `SettingsController` + `SqliteSettingsRepository`（`preferences.v1` JSON 快照）。
- 引入前写死 `Locale('zh', 'CN')`，无 ARB、无 `intl`/`flutter_localizations` 直接依赖，界面文案全部内嵌中文。

## 采用方案

- Flutter Gen-L10n（`l10n.yaml`、`lib/l10n/app_{en,vi,zh}.arb`，生成物提交到 `lib/l10n/`，`analysis_options.yaml` 排除生成文件的 lint）。
- 语言偏好复用 `AppSettings.language`（`AppLanguagePreference { system, english, vietnamese }`）。只保存手动选择，`system` 不保存系统语言，因此持续跟随系统；缺失或非法值回退到 `system`，不需要数据库迁移。
- `lib/app/app_locale.dart`：`localeForLanguage`（手动选择 → 固定 Locale，system → null）和 `resolveAppLocale`（按语言码匹配，其余回退英文）。
- `app_zh.arb` 仅保留原中文文案，不出现在语言选择器或 `supportedLocales` 中（`supportedAppLocales` 只含 en、vi）。`context.l10n` 在缺少应用代理时（孤立的 widget 测试）回退到该中文，因此原有测试不用改。运行中的应用总会安装代理，所以不受影响。
- 领域枚举（`WorkspaceSection`、`HomeChannel`、`SettingsCategory`、`WorkspaceTab.title`）保留原有中文 `label`，供逻辑与测试使用；展示层通过 `localized(l10n)` 扩展取译文。

## 进度（截至本次提交）

| 范围 | 状态 |
| --- | --- |
| 基础设施、语言设置存取、根应用与播放窗口 locale | 完成 |
| 越南语字体 | 随包 Be Vietnam Pro（OFL）；越南语时作为主字体，HarmonyOS Sans 回退汉字；用户选择系统字体时不改动 |
| 应用外壳、设置、搜索、首页/直播/PGC/资料库/专栏、播放器、下载、消息、个人页/视频/账号/评论、动态、共享组件、核心层 | 完成（约 3000 个键，`lib/l10n/parts/*.{en,vi,zh}.json` 合并生成 `app_*.arb`） |
| 视频标题翻译 | 设置中可选开启（默认关闭），详见下文 |

`lib` 下剩余约 543 处中文片段（65 个文件），主要是注释、领域层枚举的中文 `label`（作为逻辑键保留，展示层使用 `localized` 映射）、API 参数、`main.dart` 启动失败文案、worker isolate 内生成的日志 README、验证码页 HTML。

## 文案来源与合并

- 每个区域拥有 `lib/l10n/parts/<area>.<locale>.json`；`python tool/merge_arb.py` 合并为 `lib/l10n/app_<locale>.arb`（键冲突或 en/vi/zh 不一致会报错），再执行 `flutter gen-l10n`。
- 无 `BuildContext` 的代码（控制器、仓储）使用 `CurrentL10n.value`，应用根在构建时更新它。`lib/domain` 保持纯 Dart。

## 内容翻译（视频标题）

- 设置 → 外观 → “翻译视频标题”，默认关闭；开启后文本会发送到 Google 翻译的公开接口。
- 只翻译含汉字的文本；原文先显示，翻译到达后替换，布局不等待网络。
- 性能：同时最多 2 个请求、相同文本合并请求、512 条 LRU 缓存、失败后 1 分钟内不重试；UI 语言为中文时不翻译。
- 目前接入视频卡片、横向视频卡片、直播卡片和视频详情标题；评论、简介和弹幕不翻译。
- 未采用设备端 ML Kit：需把 iOS 最低版本从 15.0 提高，且桌面端不可用。

## 兼容风险


- 部分中文字符串同时作为逻辑键使用（例如 `HomeChannel.sections` 的子标签名、`widget.section == '我的追番'`、`_lastSections[...] = '排行榜'`）。迁移前需把显示文案与键拆开，不能直接替换字符串。
- 领域层与数据层（如 `search_result.dart`、`shortcut_command.dart`、`session_repository.dart`）直接生成中文文案，需要把展示文本移到展示层，或改为返回错误类型再本地化。
- 现有测试大量断言中文文案。迁移新界面时保持 `context.l10n` 的中文回退，测试无需改写；新增本地化行为的测试应使用 en/vi。
- 字体：界面字体为抖音美好体 / HarmonyOS Sans / 系统字体，越南语变音符号的字形覆盖尚未在真机核对，见 [QA 记录](LOCALIZATION_QA.md)。
- 日期、数字、时长格式仍为现有实现，尚未按 locale 调整。
