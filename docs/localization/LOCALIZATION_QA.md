# 本地化 QA 记录

## 已执行的自动化检查

| 检查 | 命令 | 结果 |
| --- | --- | --- |
| 生成本地化代码 | `flutter gen-l10n` | 通过 |
| 格式 | `dart format lib test` | 通过 |
| 静态分析 | `flutter analyze lib test` | 无问题 |
| 本地化与设置测试 | `flutter test test/l10n test/features/settings test/app` | 通过（语言选择器即时切换、语言偏好持久化与非法值恢复、locale 解析与英文回退、ARB 键/占位符一致性） |
| Pub 锁文件检查 | `tool/test-pub-lockfile.ps1`、`flutter pub get --enforce-lockfile` | 通过 |

完整的根应用测试套件和 CI 的各平台构建见 GitHub Actions 运行记录；未在本地全量运行的部分不视为已验证。

## 尚未验证（需要真机或运行构建）

1. Windows / iOS / Android 系统语言为越南语、英文、不支持的语言时的首次启动语言。
2. 手动切换英文、越南语、跟随系统，重启后偏好是否保留。
3. 越南语变音符号在抖音美好体、HarmonyOS Sans 和系统字体下的渲染。
4. 较长英文、越南语文案在侧栏、底栏、标签页、设置行的溢出情况。
5. 已迁移界面外的页面（见 [审计](LOCALIZATION_AUDIT.md) 进度表）仍显示中文，属于已知限制。
6. 视频播放与弹幕功能在切换语言后保持正常。
