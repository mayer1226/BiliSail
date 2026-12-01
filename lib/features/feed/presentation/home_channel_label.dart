import '../../../l10n/app_localizations.dart';
import '../domain/home_channel.dart';

extension HomeChannelLabel on HomeChannel {
  String localized(AppLocalizations l10n) => switch (this) {
    HomeChannel.recommended => l10n.channelRecommended,
    HomeChannel.popular => l10n.channelPopular,
    HomeChannel.dynamic => l10n.channelDynamic,
    HomeChannel.videoDynamic => l10n.channelVideoDynamic,
    HomeChannel.live => l10n.channelLive,
    HomeChannel.bangumi => l10n.channelBangumi,
    HomeChannel.guochuang => l10n.channelGuochuang,
    HomeChannel.cinema => l10n.channelCinema,
    HomeChannel.categories => l10n.channelCategories,
    HomeChannel.ranking => l10n.channelRanking,
    HomeChannel.watchLater => l10n.channelWatchLater,
    HomeChannel.favorites => l10n.channelFavorites,
  };
}
