import 'package:bili_api/bili_api.dart';

import '../../../core/network/api_requests.dart';
import '../../../domain/app_failure.dart';
import '../../../domain/request_cancellation.dart';
import '../../../l10n/current_l10n.dart';
import '../domain/collection_subscription_repository.dart';
import '../domain/video_actions_repository.dart';

final class ApiCollectionSubscriptionRepository
    implements CollectionSubscriptionRepository {
  ApiCollectionSubscriptionRepository(
    this.client,
    this.requests, {
    required String Function() accountScope,
  }) : _scope = accountScope;

  final CollectionSubscriptionClient client;
  final ApiRequests requests;
  final String Function() _scope;

  @override
  String get accountScope => _scope();

  @override
  int get sessionEpoch => requests.sessionEpoch;

  @override
  Future<bool> isSubscribed(
    CollectionSubscriptionTarget target,
    RequestCancellation cancellation,
  ) => requests.run((context) async {
    final scope = accountScope;
    if (!scope.startsWith('user:')) {
      throw AppFailure(
        AppFailureKind.authentication,
        CurrentL10n.value.videoLoginRequired,
      );
    }
    final result = await client.isSubscribed(
      target.videoId.value,
      aid: target.aid,
      context: context,
    );
    if (scope != accountScope) {
      throw AppFailure(
        AppFailureKind.cancelled,
        CurrentL10n.value.videoRequestCancelled,
      );
    }
    return result;
  }, cancellation: cancellation);

  @override
  Future<void> setSubscribed(
    CollectionSubscriptionTarget target,
    bool subscribed,
    RequestCancellation cancellation,
  ) => requests.run((context) async {
    final scope = accountScope;
    if (!scope.startsWith('user:')) {
      throw AppFailure(
        AppFailureKind.authentication,
        CurrentL10n.value.videoLoginRequired,
      );
    }
    try {
      await client.setSubscribed(
        target.collectionId.value,
        subscribed,
        context: context,
      );
    } on ApiFailure catch (error) {
      if (context.cancellation?.isCancelled == true) rethrow;
      if (const {
        ApiFailureCategory.network,
        ApiFailureCategory.timeout,
        ApiFailureCategory.http,
        ApiFailureCategory.protocol,
      }.contains(error.category)) {
        throw const UnknownWriteOutcome();
      }
      rethrow;
    }
    if (scope != accountScope) {
      throw AppFailure(
        AppFailureKind.cancelled,
        CurrentL10n.value.videoRequestCancelled,
      );
    }
  }, cancellation: cancellation);
}
