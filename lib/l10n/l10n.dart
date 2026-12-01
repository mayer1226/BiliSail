import 'package:flutter/widgets.dart';

import 'app_localizations.dart';
import 'app_localizations_zh.dart';

export 'app_localizations.dart';

extension AppLocalizationsContext on BuildContext {
  /// Widgets mounted without the app's delegates (isolated widget tests) keep
  /// the original Chinese copy; the running app always installs the delegate.
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ??
      AppLocalizationsZh();
}
