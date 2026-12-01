import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/app_failure.dart';
import '../../../domain/user.dart';
import '../../../l10n/l10n.dart';
import '../../../shared/ui/network_avatar.dart';
import '../application/account_overview_controller.dart';
import '../application/auth_controller.dart';

class AccountMenu extends ConsumerWidget {
  const AccountMenu({
    super.key,
    this.onOpenUser,
    this.onNavigate,
    this.embedded = false,
    this.onLogin,
  });
  final ValueChanged<UserId>? onOpenUser;
  final ValueChanged<String>? onNavigate;
  final bool embedded;
  final VoidCallback? onLogin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(authControllerProvider.select((s) => (s.isSignedIn, s.mid)), (
      previous,
      next,
    ) {
      if (!embedded &&
          previous != next &&
          context.mounted &&
          ModalRoute.of(context)?.isCurrent == true) {
        Navigator.pop(context);
      }
    });
    final auth = ref.watch(authControllerProvider);
    final overview = ref.watch(accountOverviewProvider);
    final data = overview.value;
    final unread = ref.watch(accountMessageIndicatorProvider);
    final count = unread.count;
    final id = UserId.tryParse(auth.mid);
    final theme = Theme.of(context);
    void go(String path, {bool profile = false}) {
      if (!embedded) Navigator.pop(context);
      if (onNavigate != null) {
        onNavigate?.call(path);
      } else if (profile && id != null) {
        onOpenUser?.call(id);
      }
    }

    Widget item(
      String title,
      IconData icon,
      String path, {
      bool profile = false,
      Widget? trailing,
    }) => ListTile(
      minTileHeight: 48,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, size: 20),
      title: Text(title),
      trailing: trailing,
      onTap: () => go(path, profile: profile),
    );
    Widget statistic(String label, int? value, String section) => Expanded(
      child: TextButton(
        onPressed: id == null
            ? null
            : () => go('/user/${id.value}?section=$section', profile: true),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: TextStyle(color: theme.colorScheme.onSurface)),
            Text(value?.toString() ?? '—', style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
    final content = SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 8, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.accountMyAccount,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                if (!embedded)
                  IconButton(
                    tooltip: context.l10n.accountClose,
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Scrollbar(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    if (!auth.isSignedIn)
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            const Icon(Icons.account_circle_outlined, size: 48),
                            const SizedBox(height: 12),
                            Text(context.l10n.accountLoginToSync),
                            const SizedBox(height: 12),
                            FilledButton(
                              onPressed: onLogin,
                              child: Text(context.l10n.accountSignInAction),
                            ),
                          ],
                        ),
                      ),
                    if (auth.isSignedIn)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 22, 20, 8),
                        child: Column(
                          children: [
                            NetworkAvatar(
                              url: auth.avatarUrl,
                              name: auth.userName ?? '',
                              radius: 28,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              auth.userName ?? context.l10n.accountMyAccount,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            if (data?.vipLabel case final label?
                                when label.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  label,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              ),
                            const SizedBox(height: 12),
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              spacing: 12,
                              runSpacing: 4,
                              children: [
                                Text(
                                  context.l10n.accountLevel(
                                    '${data?.level ?? '—'}',
                                  ),
                                ),
                                Text(
                                  data?.level != null && (data?.level ?? 0) >= 6
                                      ? context.l10n.accountMaxLevel(
                                          '${data?.currentExperience ?? '—'}',
                                        )
                                      : '${data?.currentExperience ?? '—'} / ${data?.nextExperience ?? '—'}',
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value:
                                  data?.progress ??
                                  (overview.isLoading ? null : 0),
                              minHeight: 3,
                            ),
                            if (data?.coins case final coins?)
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  context.l10n.accountCoins('$coins'),
                                  style: theme.textTheme.bodySmall,
                                ),
                              ),
                            if (overview.hasError)
                              TextButton(
                                onPressed: () =>
                                    ref.invalidate(accountOverviewProvider),
                                child: Text(
                                  overview.error is AppFailure
                                      ? (overview.error as AppFailure).message
                                      : context.l10n.accountProfileLoadRetry,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                          ],
                        ),
                      ),
                    if (auth.isSignedIn)
                      Row(
                        children: [
                          statistic(
                            context.l10n.accountFollowing,
                            data?.following,
                            'following',
                          ),
                          statistic(
                            context.l10n.accountFollowers,
                            data?.followers,
                            'followers',
                          ),
                          statistic(
                            context.l10n.navDynamic,
                            data?.dynamics,
                            'dynamics',
                          ),
                        ],
                      ),
                    const Divider(height: 12),
                    if (id != null)
                      item(
                        context.l10n.accountPersonalCenter,
                        Icons.person_outline,
                        '/user/${id.value}',
                        profile: true,
                      ),
                    item(
                      context.l10n.accountMyMessages,
                      Icons.mail_outline,
                      '/messages',
                      trailing: count > 0
                          ? Badge(label: Text(count > 99 ? '99+' : '$count'))
                          : null,
                    ),
                    if (unread.failed)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: TextButton(
                          onPressed: unread.refresh,
                          child: Text(context.l10n.accountUnreadRetry),
                        ),
                      ),
                    item(
                      context.l10n.channelWatchLater,
                      Icons.play_circle_outline,
                      '/me?section=watchLater',
                    ),
                    item(
                      context.l10n.channelFavorites,
                      Icons.star_border,
                      '/me?section=favorites',
                    ),
                    item(
                      context.l10n.accountHistory,
                      Icons.history,
                      '/me?section=history',
                    ),
                    if (embedded)
                      item(
                        context.l10n.accountDownloadManager,
                        Icons.download_outlined,
                        '/downloads',
                      ),
                    item(
                      context.l10n.accountLiveCenter,
                      Icons.flag_outlined,
                      '/?channel=live&section=我的关注',
                    ),
                    item(
                      context.l10n.navSettings,
                      Icons.settings_outlined,
                      '/settings',
                    ),
                    const Divider(height: 12),
                    if (auth.isSignedIn)
                      ListTile(
                        minTileHeight: 48,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        leading: const Icon(Icons.logout, size: 20),
                        title: Text(context.l10n.accountSignOut),
                        onTap: () {
                          if (!embedded) Navigator.pop(context);
                          ref.read(authControllerProvider.notifier).signOut();
                        },
                      ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
    if (embedded) {
      return Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: content,
        ),
      );
    }
    return Drawer(
      width: math.min(360, MediaQuery.sizeOf(context).width * 0.8),
      semanticLabel: context.l10n.accountMyAccount,
      backgroundColor: theme.colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 16,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
      ),
      child: content,
    );
  }
}
