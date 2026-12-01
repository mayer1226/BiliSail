import 'package:material_ui/material_ui.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/ui/app_dialog.dart';
import '../domain/profile_repository.dart';

Future<void> showProfileDetails(
  BuildContext context, {
  required UserProfile profile,
  ProfileSpaceDetails? details,
  String? detailsMessage,
}) => showAppDialog<void>(
  context: context,
  builder: (context) => AlertDialog(
    title: Text(context.l10n.profileDetailsTitle),
    content: SizedBox(
      width: 480,
      child: SingleChildScrollView(
        child: SelectionArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _Detail(label: context.l10n.profileNickname, value: profile.name),
              _Detail(label: 'UID', value: profile.id.value),
              if (profile.level case final level?)
                _Detail(
                  label: context.l10n.profileLevelLabel,
                  value: 'LV$level',
                ),
              if (profile.vipLabel case final value? when value.isNotEmpty)
                _Detail(label: context.l10n.profileMember, value: value),
              if (profile.verifyDescription case final value?
                  when value.isNotEmpty)
                _Detail(label: context.l10n.profileVerification, value: value),
              if (details case final value?) ...[
                if (value.gender.isNotEmpty)
                  _Detail(
                    label: context.l10n.profileGender,
                    value: value.gender,
                  ),
                if (value.birthday.isNotEmpty)
                  _Detail(
                    label: context.l10n.profileBirthday,
                    value: value.birthday,
                  ),
              ],
              for (final (label, count) in [
                (context.l10n.accountFollowing, profile.followingCount),
                (context.l10n.accountFollowers, profile.followerCount),
                (context.l10n.profileLikes, profile.likeCount),
                (context.l10n.profileUploads, profile.videoCount),
              ])
                _Detail(
                  label: label,
                  value: '${count ?? context.l10n.profileUnknown}',
                ),
              _Detail(
                label: context.l10n.profileBio,
                value: profile.signature.isEmpty
                    ? context.l10n.profileNoBio
                    : profile.signature,
              ),
              if (detailsMessage != null)
                Text(context.l10n.profileExtendedInfo(detailsMessage)),
            ],
          ),
        ),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(context.l10n.accountClose),
      ),
    ],
  ),
);

class _Detail extends StatelessWidget {
  const _Detail({required this.label, required this.value});
  final String label, value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 4),
        Text(value),
      ],
    ),
  );
}
