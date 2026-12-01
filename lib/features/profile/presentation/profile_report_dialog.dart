import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/request_cancellation.dart';
import '../../../l10n/l10n.dart';
import '../application/profile_report_controller.dart';
import '../domain/profile_report.dart';
import '../domain/profile_repository.dart';

class ProfileReportDialog extends ConsumerStatefulWidget {
  const ProfileReportDialog({
    super.key,
    required this.profile,
    this.cancellation,
  });
  final UserProfile profile;
  final RequestCancellation? cancellation;

  @override
  ConsumerState<ProfileReportDialog> createState() =>
      _ProfileReportDialogState();
}

class _ProfileReportDialogState extends ConsumerState<ProfileReportDialog> {
  final _contents = <ProfileReportContent>{};
  ProfileReportReason? _reason;

  @override
  void initState() {
    super.initState();
    widget.cancellation?.onCancel(
      ref
          .read(profileReportControllerProvider(widget.profile.id).notifier)
          .cancel,
    );
  }

  Future<void> _submit() async {
    final provider = profileReportControllerProvider(widget.profile.id);
    await ref
        .read(provider.notifier)
        .submit(ProfileReport(contents: _contents, reason: _reason));
    if (mounted && ref.read(provider).status == ProfileReportStatus.submitted) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileReportControllerProvider(widget.profile.id));
    final theme = Theme.of(context);
    return AlertDialog(
      key: const ValueKey('profile-report-dialog'),
      insetPadding: const EdgeInsets.all(16),
      title: Text(context.l10n.profileReportTitle),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.profile.name),
              Text(
                context.l10n.profileUidLabel(widget.profile.id.value),
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              Text(context.l10n.profileReportContentPrompt),
              for (final content in ProfileReportContent.values)
                CheckboxListTile(
                  key: ValueKey(content),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(switch (content) {
                    ProfileReportContent.avatar =>
                      context.l10n.profileReportAvatar,
                    ProfileReportContent.nickname =>
                      context.l10n.profileReportNickname,
                    ProfileReportContent.signature =>
                      context.l10n.profileReportSignature,
                  }),
                  value: _contents.contains(content),
                  onChanged: state.canSubmit
                      ? (selected) => setState(() {
                          if (selected == true) {
                            _contents.add(content);
                          } else {
                            _contents.remove(content);
                          }
                        })
                      : null,
                ),
              const SizedBox(height: 12),
              Text(context.l10n.profileReportReasonPrompt),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final reason in ProfileReportReason.values)
                    FilterChip(
                      key: ValueKey(reason),
                      label: Text(switch (reason) {
                        ProfileReportReason.sexualContent =>
                          context.l10n.profileReasonSexual,
                        ProfileReportReason.misinformation =>
                          context.l10n.profileReasonMisinformation,
                        ProfileReportReason.prohibitedContent =>
                          context.l10n.profileReasonProhibited,
                        ProfileReportReason.personalAttack =>
                          context.l10n.profileReasonPersonalAttack,
                        ProfileReportReason.gamblingFraud =>
                          context.l10n.profileReasonGamblingFraud,
                        ProfileReportReason.illegalPromotion =>
                          context.l10n.profileReasonIllegalPromotion,
                      }),
                      selected: _reason == reason,
                      onSelected: state.canSubmit
                          ? (selected) => setState(() {
                              _reason = selected ? reason : null;
                            })
                          : null,
                    ),
                ],
              ),
              if (state.message case final message?) ...[
                const SizedBox(height: 16),
                Text(message, style: TextStyle(color: theme.colorScheme.error)),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(
            state.canSubmit
                ? context.l10n.actionCancel
                : context.l10n.accountClose,
          ),
        ),
        FilledButton(
          key: const ValueKey('profile-report-submit'),
          onPressed: state.canSubmit && _contents.isNotEmpty ? _submit : null,
          child: Text(
            state.status == ProfileReportStatus.submitting
                ? context.l10n.profileSubmitting
                : context.l10n.profileSubmitReport,
          ),
        ),
      ],
    );
  }
}
