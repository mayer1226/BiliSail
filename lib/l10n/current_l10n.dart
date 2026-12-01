import 'app_localizations.dart';
import 'app_localizations_zh.dart';

/// The active UI strings for code that has no [BuildContext], such as
/// controllers composing a user-visible message. Prefer `context.l10n` in
/// widgets. The app root keeps this current; before that (and in isolated
/// tests) it holds the original Chinese copy.
abstract final class CurrentL10n {
  static AppLocalizations value = AppLocalizationsZh();
}
