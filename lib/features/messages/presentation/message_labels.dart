import '../../../l10n/l10n.dart';
import '../domain/message_center_repository.dart';
import '../domain/message_repository.dart';

extension InboxSectionLabel on InboxSection {
  String localized(AppLocalizations l10n) => switch (this) {
    InboxSection.private => l10n.inboxSectionPrivate,
    InboxSection.replies => l10n.inboxSectionReplies,
    InboxSection.mentions => l10n.inboxSectionMentions,
    InboxSection.likes => l10n.inboxSectionLikes,
    InboxSection.system => l10n.inboxSectionSystem,
  };
}

extension MessageSettingLabel on MessageSetting {
  String localized(AppLocalizations l10n) => switch (this) {
    MessageSetting.notification => l10n.inboxSettingNotification,
    MessageSetting.receiveUnfollowed => l10n.inboxSettingReceiveUnfollowed,
    MessageSetting.foldUnfollowed => l10n.inboxSettingFoldUnfollowed,
    MessageSetting.reply => l10n.inboxSettingReply,
    MessageSetting.mention => l10n.inboxSettingMention,
    MessageSetting.like => l10n.inboxSettingLike,
    MessageSetting.smartIntercept => l10n.inboxSettingSmartIntercept,
  };
}

/// Maps a [MessageSetting.options] value label to its localized text.
String localizedMessageOption(AppLocalizations l10n, String label) =>
    switch (label) {
      '开启' => l10n.inboxOptionOn,
      '关闭' => l10n.inboxOptionOff,
      '所有人' => l10n.inboxOptionEveryone,
      '关注的人' => l10n.inboxOptionFollowing,
      '不接收' => l10n.inboxOptionNone,
      _ => label,
    };
