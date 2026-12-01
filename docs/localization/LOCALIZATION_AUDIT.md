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
| 应用外壳 `lib/app/shell.dart`：导航、标签、对话框、提示、工具提示 | 完成 |
| 设置页：标题、恢复默认、分类标签、语言选择器、外观区块 | 完成（外观区块内的子组件 `AppIconSettings`、`ResponsiveLayoutSettingsControls`、`SystemFontPicker` 未迁移） |
| 设置页其余分类（缓存、播放、弹幕、字幕、空降助手、关于、推荐流、快捷键） | 未开始 |
| 首页、搜索、视频、播放器、弹幕控件、下载、历史、账号、消息、动态、评论、直播、PGC、个人页 | 未开始 |

`lib` 下仍含约 4400 处中文片段，分布在 280 个文件。迁移前约为 4590 处、281 个文件。

## 剩余工作量（按中文片段数）

最多的文件：`settings_screen.dart`（其余分类）、`dynamic_post_menu.dart`、`player_information_tab.dart`、`player_settings_dialog.dart`、`recommendation_settings_section.dart`、`home_content.dart`、`message_center_views.dart`、`playback_panel.dart`、`dynamic_compose_editor.dart`、`playback_session.dart`。

## 兼容风险

- 部分中文字符串同时作为逻辑键使用（例如 `HomeChannel.sections` 的子标签名、`widget.section == '我的追番'`、`_lastSections[...] = '排行榜'`）。迁移前需把显示文案与键拆开，不能直接替换字符串。
- 领域层与数据层（如 `search_result.dart`、`shortcut_command.dart`、`session_repository.dart`）直接生成中文文案，需要把展示文本移到展示层，或改为返回错误类型再本地化。
- 现有测试大量断言中文文案。迁移新界面时保持 `context.l10n` 的中文回退，测试无需改写；新增本地化行为的测试应使用 en/vi。
- 字体：界面字体为抖音美好体 / HarmonyOS Sans / 系统字体，越南语变音符号的字形覆盖尚未在真机核对，见 [QA 记录](LOCALIZATION_QA.md)。
- 日期、数字、时长格式仍为现有实现，尚未按 locale 调整。
