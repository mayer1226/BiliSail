import '../../../l10n/l10n.dart';
import '../domain/message_center_repository.dart';

extension MarkPrivateReadResultText on MarkPrivateReadResult {
  String localizedSummary(AppLocalizations l10n) => complete
      ? l10n.inboxMarkReadAll(acknowledged)
      : uncertain
      ? l10n.inboxMarkReadPartialUncertain(acknowledged, requested)
      : l10n.inboxMarkReadPartial(acknowledged, requested);
}

extension ClearConversationsResultText on ClearConversationsResult {
  String localizedSummary(AppLocalizations l10n) => complete
      ? l10n.inboxClearAll(removed)
      : uncertain
      ? l10n.inboxClearPartialUncertain(removed, requested)
      : l10n.inboxClearPartial(removed, requested);
}
