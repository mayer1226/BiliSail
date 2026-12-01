import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/app_failure.dart';
import '../../../domain/dynamic_post.dart';
import '../../../domain/request_cancellation.dart';
import '../../../l10n/current_l10n.dart';
import '../../auth/application/auth_controller.dart';
import 'dynamic_actions_controller.dart';

final dynamicDetailProvider = FutureProvider.autoDispose
    .family<DynamicPost, ({String id, bool byResourceId})>((
      ref,
      address,
    ) async {
      final repository = ref.watch(dynamicRepositoryProvider);
      if (repository == null) {
        throw AppFailure(
          AppFailureKind.unknown,
          CurrentL10n.value.dynamicuiServiceUnavailable,
        );
      }
      ref.watch(
        authControllerProvider.select(
          (auth) => (auth.status, auth.mid, repository.sessionEpoch),
        ),
      );
      final cancellation = RequestCancellation();
      ref.onDispose(cancellation.cancel);
      final scope = repository.accountScope;
      final epoch = repository.sessionEpoch;
      final post = await repository.detail(
        address.id,
        cancellation,
        byResourceId: address.byResourceId,
      );
      if (cancellation.isCancelled ||
          repository.accountScope != scope ||
          repository.sessionEpoch != epoch) {
        throw AppFailure(
          AppFailureKind.cancelled,
          CurrentL10n.value.dynamicuiRequestCancelled,
        );
      }
      return post;
    }, retry: (_, _) => null);
