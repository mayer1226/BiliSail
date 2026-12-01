import '../../../l10n/app_localizations.dart';
import '../domain/settings_category.dart';

extension SettingsCategoryLabel on SettingsCategory {
  String localized(AppLocalizations l10n) => switch (this) {
    SettingsCategory.appearance => l10n.settingsCategoryAppearance,
    SettingsCategory.cache => l10n.settingsCategoryCache,
    SettingsCategory.recommendation => l10n.settingsCategoryRecommendation,
    SettingsCategory.shortcuts => l10n.settingsCategoryShortcuts,
    SettingsCategory.playback => l10n.settingsCategoryPlayback,
    SettingsCategory.danmaku => l10n.settingsCategoryDanmaku,
    SettingsCategory.subtitles => l10n.settingsCategorySubtitles,
    SettingsCategory.sponsorBlock => l10n.settingsCategorySponsorBlock,
    SettingsCategory.about => l10n.settingsCategoryAbout,
  };
}
