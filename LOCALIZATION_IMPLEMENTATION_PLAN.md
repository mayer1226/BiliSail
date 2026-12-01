# BiliSail – English & Vietnamese Localization Implementation Plan

**Project:** BiliSail
**Repository:** https://github.com/CKopoer/BiliSail
**Feature:** Multi-language UI (English + Vietnamese)
**Target platforms:** Windows, Android, iOS, macOS, Linux
**Implementation:** Flutter / Dart
**Primary execution:** GitHub Copilot Agent
**Status:** Ready for implementation

---

# 1. Project Objective

Implement a complete, maintainable, production-ready localization system for BiliSail.

The application must support:

1. English (`en`)
2. Vietnamese (`vi`)
3. System Default (automatically follows the operating system language)

The localization implementation must cover the entire application UI, including navigation, pages, dialogs, settings, video player controls, notifications, tooltips, menus, empty states, error messages, and other user-facing text.

## 1.1 Expected User Experience

- First launch: automatically detect the operating system language.
- If the system language is Vietnamese, use Vietnamese.
- If the system language is English, use English.
- If the system language is unsupported, fall back to English.
- Users can manually switch between English and Vietnamese.
- Language changes take effect immediately without restarting the application.
- The selected language persists across application restarts.
- The language setting must work consistently across all supported platforms.

## 1.2 Non-goals

This project is strictly focused on application localization.

Do NOT:

- Change Bilibili API endpoints.
- Modify API request or response structures.
- Change authentication mechanisms.
- Translate API payloads or user-generated content.
- Modify video playback engines.
- Change danmaku processing logic.
- Modify database schemas or existing stored values.
- Refactor unrelated business logic.
- Replace existing state management architecture.
- Introduce unnecessary dependencies.

---

# 2. Mandatory Repository Audit

**IMPORTANT: This phase must be completed before modifying application code.**

The agent must inspect the actual repository instead of assuming its architecture.

## 2.1 Inspect Project Structure

Identify:

- Flutter version constraints.
- Dart SDK constraints.
- Existing dependencies.
- Application entry point.
- Root MaterialApp / WidgetsApp implementation.
- Current routing architecture.
- Existing state management.
- Settings management.
- Persistent storage implementation.
- Theme management.
- Existing localization implementation, if any.
- Platform-specific UI implementations.

Inspect at minimum:

- `pubspec.yaml`
- `lib/`
- `test/`
- `android/`
- `ios/`
- `windows/`
- `macos/`
- `linux/`

Do not assume all directories exist.

## 2.2 Existing Localization Detection

Search the repository for:

- `flutter_localizations`
- `intl`
- `gen_l10n`
- `AppLocalizations`
- `Localizations.of`
- `supportedLocales`
- `localeResolutionCallback`
- `localeListResolutionCallback`
- `LocalizationsDelegate`
- `Locale`
- `languageCode`

Inspect whether the project already contains:

- ARB files.
- Generated localization classes.
- Custom localization utilities.
- Language preferences.
- Locale persistence.
- Chinese strings embedded directly in widgets.

### Audit decision

The agent must classify the existing implementation:

**Case A – No localization infrastructure**

Implement Flutter Gen-L10n using ARB files.

**Case B – Partial localization infrastructure**

Extend the existing implementation without creating duplicate localization systems.

**Case C – Existing complete localization infrastructure**

Reuse and improve it. Do not replace it without a documented technical reason.

## 2.3 Source String Inventory

Scan all Dart files for user-facing Chinese strings and hardcoded English strings.

Categorize strings into:

| Category      | Description                          |
| ------------- | ------------------------------------ |
| Navigation    | Bottom navigation, sidebar, tabs     |
| Home          | Home page, feeds, recommendations    |
| Video         | Video information and playback       |
| Player        | Playback controls and settings       |
| Danmaku       | Danmaku settings and controls        |
| Account       | Login, profile, account              |
| Search        | Search input and search results UI   |
| Download      | Download manager and download states |
| History       | Watch history and favorites          |
| Settings      | Application settings                 |
| Dialog        | Confirmation and warning dialogs     |
| Notifications | Toasts, snackbars, status messages   |
| Error         | Application and network error UI     |
| Empty State   | Empty lists and unavailable content  |
| Tooltip       | Tooltips and contextual help         |
| Desktop       | Menus, shortcuts and context menus   |

Create an audit report:

`docs/localization/LOCALIZATION_AUDIT.md`

The report must contain:

- Existing localization architecture.
- List of affected source files.
- Estimated number of hardcoded UI strings.
- Existing translation resources.
- Dependencies required.
- Potential compatibility risks.
- Recommended implementation strategy.

Do not begin bulk translation until this audit is completed.

---

# 3. Localization Architecture

## 3.1 Preferred Technology

Use Flutter's official localization infrastructure:

- `flutter_localizations`
- `intl`
- Flutter Gen-L10n
- ARB (Application Resource Bundle)

Before adding dependencies, check the existing Flutter SDK and dependency constraints.

Use the project's existing conventions whenever possible.

## 3.2 Target Directory Structure

The following is a target architecture, not an instruction to force this exact structure if the repository already has an equivalent organization.

```text
BiliSail/
│
├── lib/
│   ├── l10n/
│   │   ├── app_en.arb
│   │   └── app_vi.arb
│   │
│   ├── localization/
│   │   ├── locale_provider.dart
│   │   ├── locale_storage.dart
│   │   └── locale_controller.dart
│   │
│   └── ...
│
├── docs/
│   └── localization/
│       ├── LOCALIZATION_AUDIT.md
│       ├── TRANSLATION_GLOSSARY.md
│       └── LOCALIZATION_QA.md
│
├── l10n.yaml
└── LOCALIZATION_IMPLEMENTATION_PLAN.md
```

Adapt file names and directories to the actual project architecture.

## 3.3 ARB Configuration

Create `l10n.yaml` only if the project does not already have a compatible configuration.

Recommended configuration:

```yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
output-class: AppLocalizations
```

Use the generated localization class rather than maintaining manually duplicated string maps.

Generated files must follow the repository's existing code-generation conventions.

## 3.4 Translation Key Convention

Use descriptive camelCase keys.

Examples:

```json
{
  "appName": "BiliSail",
  "home": "Home",
  "settings": "Settings",
  "search": "Search",
  "downloads": "Downloads",
  "watchHistory": "Watch History",
  "favorites": "Favorites",
  "watchLater": "Watch Later",
  "playbackSpeed": "Playback Speed",
  "videoQuality": "Video Quality"
}
```

Vietnamese:

```json
{
  "appName": "BiliSail",
  "home": "Trang chủ",
  "settings": "Cài đặt",
  "search": "Tìm kiếm",
  "downloads": "Tải xuống",
  "watchHistory": "Lịch sử xem",
  "favorites": "Yêu thích",
  "watchLater": "Xem sau",
  "playbackSpeed": "Tốc độ phát",
  "videoQuality": "Chất lượng video"
}
```

These examples are illustrative. The complete dictionaries must be derived from the actual application UI.

---

# 4. Locale Management

## 4.1 Supported Locale Definitions

The application must support:

| Locale | Language    | Status   |
| ------ | ----------- | -------- |
| `en`   | English     | Required |
| `vi`   | Vietnamese  | Required |
| System | OS language | Required |

Use standard Flutter `Locale` objects.

## 4.2 Locale State Management

Integrate locale management with the existing state management system.

If the project uses Riverpod, prefer integrating with the existing Riverpod architecture instead of introducing another state management library.

The locale controller must support:

- Read current locale.
- Set English.
- Set Vietnamese.
- Set System Default.
- Restore saved preference.
- Notify the application when locale changes.

Avoid creating multiple independent locale states.

## 4.3 Locale Persistence

Use the existing settings persistence mechanism.

If no suitable mechanism exists, evaluate an appropriate lightweight storage solution such as SharedPreferences.

Store a preference representing:

```text
system
en
vi
```

Do not store the operating system's detected language as a manual selection.

This distinction is important because System Default must continue following OS language changes.

## 4.4 Locale Resolution

Expected behavior:

```text
User preference
      |
      v
Is manual language selected?
      |
   Yes / No
      |
      v
Manual locale / OS locale
      |
      v
Supported locale?
      |
   Yes / No
      |
      v
Use resolved locale / English fallback
```

Ensure unsupported regional variants resolve correctly.

Examples:

- `en-US` → English
- `en-GB` → English
- `vi-VN` → Vietnamese
- `zh-CN` → English fallback
- `ja-JP` → English fallback

Do not modify system locale settings.

---

# 5. Application Integration

## 5.1 Root Application

Integrate localization into the actual application root.

Configure:

- `localizationsDelegates`
- `supportedLocales`
- `locale`
- Existing theme configuration.
- Existing routing configuration.

Do not replace the existing MaterialApp or router architecture unnecessarily.

Verify compatibility with the UI package currently used by BiliSail.

## 5.2 Riverpod Integration

If Riverpod is already used:

- Implement locale state using the existing provider conventions.
- Avoid global mutable variables.
- Avoid duplicated providers.
- Ensure asynchronous preference loading is handled safely.
- Prevent unnecessary widget rebuilds.

Locale changes must propagate correctly to all localized widgets.

## 5.3 Settings Integration

Add a Language section to the existing Settings page.

Required options:

1. System Default
2. English
3. Tiếng Việt

Recommended presentation:

```text
Settings
  General
    Language
      System Default
      English
      Tiếng Việt
```

Requirements:

- Display the currently selected language.
- Clearly indicate the active selection.
- Apply changes immediately.
- Persist the selection.
- Maintain existing Settings UI conventions.
- Localize the language selector itself.
- Avoid restarting the application.

The language names should remain recognizable:

- English
- Tiếng Việt
- System Default / Theo hệ thống

---

# 6. Translation Implementation

## 6.1 Translation Coverage

All user-facing strings must be migrated to localization resources.

Priority order:

### P0 – Core navigation and application shell

- Application name.
- Main navigation.
- Home.
- Feed.
- Live.
- Profile.
- Settings.
- Search.

### P1 – Main functionality

- Video detail pages.
- Video playback controls.
- Video quality.
- Playback speed.
- Fullscreen.
- Danmaku controls.
- Download manager.
- Watch history.
- Favorites.
- Account and login.

### P2 – Secondary functionality

- Search filters.
- Comments UI.
- Notifications.
- Dialogs.
- Context menus.
- Tooltips.
- Keyboard shortcuts.
- Desktop-specific menus.

### P3 – Edge cases

- Network errors.
- Empty states.
- Loading states.
- Permission errors.
- Authentication expiration.
- API error presentation.
- Unavailable content.
- Confirmation messages.

## 6.2 Translation Quality

Translations must be natural, concise and consistent.

Do not translate word-for-word if it produces unnatural UI text.

Maintain the original functionality and meaning.

Use the following terminology guidelines:

| Chinese / Technical Concept | English        | Vietnamese               |
| --------------------------- | -------------- | ------------------------ |
| 弹幕                        | Danmaku        | Bình luận chạy (Danmaku) |
| 视频                        | Video          | Video                    |
| 直播                        | Live           | Trực tiếp                |
| 动态                        | Feed           | Bảng tin                 |
| 收藏                        | Favorites      | Yêu thích                |
| 稍后再看                    | Watch Later    | Xem sau                  |
| 历史记录                    | Watch History  | Lịch sử xem              |
| 下载                        | Download       | Tải xuống                |
| 清晰度                      | Video Quality  | Chất lượng video         |
| 倍速                        | Playback Speed | Tốc độ phát              |
| 全屏                        | Fullscreen     | Toàn màn hình            |
| 设置                        | Settings       | Cài đặt                  |
| 账号                        | Account        | Tài khoản                |
| 缓存                        | Cache          | Bộ nhớ đệm               |

The terminology glossary is a starting point. Verify terminology against actual UI context.

Create:

`docs/localization/TRANSLATION_GLOSSARY.md`

## 6.3 Dynamic Text

Support parameterized translations.

Example:

```json
{
  "videoCount": "{count} videos",
  "@videoCount": {
    "placeholders": {
      "count": {
        "type": "int"
      }
    }
  }
}
```

Vietnamese:

```json
{
  "videoCount": "{count} video",
  "@videoCount": {
    "placeholders": {
      "count": {
        "type": "int"
      }
    }
  }
}
```

Use ICU pluralization where appropriate.

Do not concatenate translated fragments to construct sentences.

Bad:

```dart
'Downloaded ' + count.toString() + ' videos'
```

Good:

```dart
AppLocalizations.of(context)!.videoCount(count)
```

Preserve number formatting, dates, times and other locale-sensitive values.

## 6.4 Text That Must Not Be Translated

Keep these unchanged:

- BiliSail.
- Bilibili.
- UID.
- BV and AV identifiers.
- API field names.
- Database keys.
- Programming identifiers.
- URLs.
- Video titles.
- Usernames.
- User-generated comments.
- Danmaku content.
- Server-returned dynamic content.

Do not translate user-generated content or API payloads.

---

# 7. Source Code Migration

## 7.1 Migration Rules

For each affected Dart file:

1. Identify user-facing hardcoded strings.
2. Determine the correct translation context.
3. Add or reuse an ARB key.
4. Replace the hardcoded string with the generated localization accessor.
5. Preserve existing widget structure.
6. Preserve business logic.
7. Run formatting and static analysis.

Example:

Before:

```dart
Text('Settings')
```

After:

```dart
Text(
  AppLocalizations.of(context)!.settings,
)
```

Use the project's existing localization access conventions if they differ.

## 7.2 Avoid Blind Replacement

The agent must not:

- Replace every Chinese string automatically without context.
- Translate API response data.
- Translate video titles or comments.
- Rename variables to English merely because they contain Chinese-related terminology.
- Modify database fields.
- Modify enum serialization values.
- Introduce localization dependencies into unrelated business logic.

## 7.3 Centralized Error Presentation

Inspect how errors are currently presented.

Where appropriate, introduce localized error messages at the UI presentation layer.

Keep internal exceptions and diagnostic logs independent from translated UI text.

Do not replace technical error details needed for debugging.

---

# 8. UI and UX Compatibility

Localization must not break the existing visual design.

## 8.1 Layout

Test:

- Longer English text.
- Vietnamese diacritics.
- Different text widths.
- Multi-line labels.
- Buttons.
- Navigation items.
- Dialog titles.
- Settings rows.
- Desktop sidebars.

Avoid hardcoded widths that cause text overflow.

Prefer:

- Flexible layouts.
- Expanded.
- Flexible.
- Wrap.
- Appropriate text overflow handling.
- Responsive constraints.

Do not indiscriminately shrink all text to fit.

## 8.2 Font Compatibility

Verify that the current font stack correctly renders:

- English.
- Vietnamese diacritics.
- All supported scripts required by existing user-generated content.

If a custom font lacks Vietnamese glyph coverage, configure a suitable fallback font.

Do not replace the entire typography system unnecessarily.

## 8.3 Date and Number Formatting

Review locale-sensitive formatting:

- Dates.
- Times.
- Numbers.
- File sizes.
- Durations.
- Relative time labels.

Use appropriate locale-aware formatting where it improves usability.

Do not change numeric values or underlying timestamps.

---

# 9. Testing Strategy

## 9.1 Unit Tests

Test locale management:

- Initial system locale.
- English selection.
- Vietnamese selection.
- System Default selection.
- Unsupported locale fallback.
- Saved preference restoration.
- Invalid preference recovery.

## 9.2 Widget Tests

Verify:

- Navigation labels.
- Settings labels.
- Language selector.
- English UI rendering.
- Vietnamese UI rendering.
- Immediate language switching.
- Dialog translations.
- Empty states.

## 9.3 Localization Integrity Tests

Verify:

- Every required ARB key exists in both files.
- No duplicate keys.
- No missing translations.
- No invalid JSON.
- Placeholder names and types match.
- Generated localization code compiles.
- No unintended hardcoded Chinese UI strings remain.

Do not flag API fixtures, test data, user-generated content or comments as untranslated UI strings.

## 9.4 Platform Testing

Test all platforms that the repository currently supports.

| Platform | Required checks                      |
| -------- | ------------------------------------ |
| Windows  | Navigation, menus, dialogs, settings |
| Android  | Navigation, dialogs, settings        |
| iOS      | Navigation, dialogs, settings        |
| macOS    | Menus, dialogs, settings             |
| Linux    | Navigation, menus, settings          |

Do not introduce platform-specific dependencies unless necessary.

## 9.5 Manual QA

Test these scenarios:

1. Launch with Windows language set to Vietnamese.
2. Launch with Windows language set to English.
3. Launch with unsupported system language.
4. Manually switch to English.
5. Manually switch to Vietnamese.
6. Restart the application.
7. Verify the selected language persists.
8. Change back to System Default.
9. Verify all major application pages.
10. Verify video playback and danmaku remain functional.

Create:

`docs/localization/LOCALIZATION_QA.md`

---

# 10. Implementation Phases

The agent must execute these phases sequentially.

## Phase 0 – Repository Audit

Tasks:

- Inspect project architecture.
- Identify existing localization implementation.
- Inventory all user-facing strings.
- Identify persistence and state management.
- Create audit report.
- Document compatibility risks.

Deliverable:

`docs/localization/LOCALIZATION_AUDIT.md`

Exit criteria:

- Existing architecture is understood.
- Localization strategy is documented.
- No unresolved architectural assumptions remain.

## Phase 1 – Localization Infrastructure

Tasks:

- Configure dependencies.
- Configure Gen-L10n if needed.
- Create ARB resources.
- Generate localization classes.
- Integrate supported locales.
- Implement locale state management.
- Implement preference persistence.
- Configure locale resolution.

Deliverables:

- Localization infrastructure.
- Locale controller/provider.
- English and Vietnamese ARB files.
- Working application compilation.

Exit criteria:

- English and Vietnamese can be selected programmatically.
- System Default works.
- Preference persistence works.

## Phase 2 – Core UI Localization

Tasks:

- Navigation.
- Application shell.
- Home.
- Search.
- Settings.
- Profile.
- Shared components.

Exit criteria:

- Main application shell contains no hardcoded user-facing Chinese strings.

## Phase 3 – Functional UI Localization

Tasks:

- Video pages.
- Player controls.
- Danmaku UI.
- Download manager.
- Watch history.
- Favorites.
- Account pages.
- Dialogs.
- Notifications.

Exit criteria:

- All major functionality is localized.
- Playback and account functionality remain unchanged.

## Phase 4 – Secondary UI Localization

Tasks:

- Context menus.
- Tooltips.
- Empty states.
- Error states.
- Keyboard shortcuts.
- Desktop-specific UI.
- Less frequently accessed settings.

Exit criteria:

- No significant untranslated UI areas remain.

## Phase 5 – UX Polish

Tasks:

- Fix text overflow.
- Verify Vietnamese font coverage.
- Review terminology consistency.
- Review English wording.
- Verify date and number formatting.
- Test all supported platforms.

Exit criteria:

- Both languages provide consistent user experience.

## Phase 6 – Final Validation

Run:

```bash
flutter pub get
flutter gen-l10n
dart format lib test
flutter analyze
flutter test
```

Adapt commands if the repository uses a different established generation workflow.

Resolve all new localization-related errors and warnings.

Do not hide errors by disabling analyzers or removing existing tests.

Deliverables:

- Completed localization implementation.
- Updated ARB files.
- Updated audit report.
- Translation glossary.
- QA report.
- Summary of changed files.
- Known limitations.

---

# 11. Git and Change Management

Use a dedicated feature branch:

```bash
git checkout -b feature/english-vietnamese-localization
```

Recommended commit sequence:

```text
chore: audit existing localization architecture
feat(i18n): introduce localization infrastructure
feat(i18n): add locale preference management
feat(i18n): localize core navigation and settings
feat(i18n): localize video and player interfaces
feat(i18n): localize remaining application interfaces
fix(i18n): resolve layout and translation issues
test(i18n): add localization tests
docs(i18n): add localization documentation
```

Do not commit generated build artifacts unless the repository already tracks them.

Do not overwrite unrelated user changes.

---

# 12. Agent Execution Rules

These rules are mandatory.

### Rule 1 – Inspect before modifying

Never assume the project architecture from documentation alone.

Inspect actual source files before implementing.

### Rule 2 – Preserve existing architecture

Reuse existing state management, routing, settings and persistence mechanisms.

Do not introduce unnecessary architectural changes.

### Rule 3 – Work incrementally

Complete one phase at a time.

Run relevant checks after each phase.

Do not attempt a massive blind translation in a single operation.

### Rule 4 – Maintain functional parity

Localization must not change application behavior.

Playback, authentication, API integration, downloads, danmaku and user data must continue working.

### Rule 5 – No fake completion

Do not report a module as localized unless its actual source code has been migrated and validated.

Do not report tests as passed unless they have actually been executed.

### Rule 6 – Keep documentation updated

Update the audit and QA reports as implementation progresses.

Track:

- Completed modules.
- Pending modules.
- Blocked modules.
- Modified files.
- Tests executed.
- Known issues.

### Rule 7 – Stop on critical architectural conflicts

If existing localization or persistence architecture conflicts with the proposed implementation:

1. Stop the affected phase.
2. Document the conflict.
3. Explain the technical options.
4. Prefer the smallest compatible change.
5. Continue only after the architecture is resolved.

Do not silently replace existing systems.

---

# 13. Definition of Done

The feature is considered complete only when all mandatory criteria are satisfied.

| Requirement            | Acceptance criteria                        |
| ---------------------- | ------------------------------------------ |
| English                | Complete user-facing UI translation        |
| Vietnamese             | Complete user-facing UI translation        |
| System Default         | Correct OS locale detection                |
| Manual switching       | Immediate UI update                        |
| Persistence            | Preference survives restart                |
| Fallback               | Unsupported locale uses English            |
| ARB integrity          | No missing keys or mismatched placeholders |
| UI layout              | No significant text overflow               |
| Font                   | Vietnamese diacritics render correctly     |
| Existing functionality | No localization-related regression         |
| Tests                  | Relevant tests pass                        |
| Documentation          | Audit, glossary and QA reports completed   |

## Final Expected Result

BiliSail should provide a fully localized experience with:

- English as the fallback language.
- Vietnamese as a first-class supported language.
- Automatic operating system language detection.
- Manual language selection.
- Persistent language preference.
- Immediate language switching.
- Consistent translations across mobile and desktop.
- No modifications to the underlying Bilibili integration or core business logic.

**Implementation priority: correctness and compatibility first, translation coverage second, visual polish third.**

**End of implementation plan.**
