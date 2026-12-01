import 'package:bili_api/bili_api.dart';

import '../../../core/network/api_requests.dart';
import '../../../domain/app_failure.dart';
import '../../../l10n/current_l10n.dart';
import '../../../domain/request_cancellation.dart';
import '../domain/playback_history_repository.dart';

final class ApiPlaybackHistoryRepository implements PlaybackHistoryRepository {
  ApiPlaybackHistoryRepository(
    this.client,
    this.requests, {
    required this.accountScope,
  });
  final PlaybackHistoryClient client;
  final ApiRequests requests;
  final String Function() accountScope;

  void _check(String scope) {
    if (scope != accountScope()) {
      throw AppFailure(
        AppFailureKind.cancelled,
        CurrentL10n.value.playbackFailRequestCancelled,
      );
    }
    if (!scope.startsWith('user:')) {
      throw AppFailure(
        AppFailureKind.authentication,
        CurrentL10n.value.playbackFailLoginRequired,
      );
    }
  }

  @override
  Future<Duration?> read(
    PlaybackHistoryTarget target, {
    required String scope,
    required RequestCancellation cancellation,
  }) => requests.run((context) async {
    _check(scope);
    final value = await client.read(
      target.video.value,
      target.cid,
      episodeId: target.episodeId,
      seasonId: target.seasonId,
      courseAid: target.courseAid,
      context: context,
    );
    _check(scope);
    return value;
  }, cancellation: cancellation);

  @override
  Future<void> report(
    PlaybackHistoryRecord record, {
    required String scope,
    required RequestCancellation cancellation,
  }) => requests.run((context) async {
    _check(scope);
    final target = record.target;
    final recommendation = record.recommendation;
    final validRecommendation =
        recommendation?.matches(
              target.video.value,
              requests.sessionEpoch,
              episode: target.episodeId,
            ) ==
            true
        ? recommendation
        : null;
    await client.report(
      target.video.value,
      target.cid,
      position: record.position,
      duration: record.duration,
      completed: record.completed,
      episodeId: target.episodeId,
      seasonId: target.seasonId,
      courseAid: target.courseAid,
      trackId: validRecommendation?.trackId,
      fromSpmid: validRecommendation?.fromSpmid,
      context: context,
    );
    _check(scope);
  }, cancellation: cancellation);
}
