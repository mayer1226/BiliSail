import 'package:bili_api/bili_api.dart';

import '../../../core/network/api_requests.dart';
import '../../../domain/app_failure.dart';
import '../../../l10n/current_l10n.dart';
import '../../../domain/request_cancellation.dart';
import '../../auth/domain/app_session_credentials.dart';
import '../domain/casting.dart';

final class ApiCastMediaRepository implements CastMediaRepository {
  const ApiCastMediaRepository(
    this.api,
    this.requests, {
    required this.credentials,
  });
  final BiliApiClient api;
  final ApiRequests requests;
  final AppSessionCredentials? Function() credentials;

  @override
  Future<CastMedia> resolve(
    CastMediaRequest request, {
    bool receiverResolves = false,
    required RequestCancellation cancellation,
  }) => requests.run((context) async {
    if (request.roomId case final roomId?) {
      final info = await LiveClient(api)
          .getPlayInfo(roomId, qn: request.quality, context: context);
      if (info.liveStatus != 1) {
        throw AppFailure(
          AppFailureKind.playback,
          CurrentL10n.value.playbackFailNotLive,
        );
      }
      if (receiverResolves) {
        return CastMedia(
          request: request,
          roomId: info.roomId,
          receiverResolves: true,
        );
      }
      // A renderer cannot inherit the native player's HTTP headers or decode
      // preferences. Prefer an AVC MPEG-TS HLS stream for ordinary televisions.
      final streams =
          info.streams
              .where(
                (stream) => stream.codec == 'avc' && stream.urls.isNotEmpty,
              )
              .where((stream) => _livePriority(stream) < 3)
              .toList()
            ..sort((a, b) => _livePriority(a).compareTo(_livePriority(b)));
      if (streams.isEmpty) {
        throw AppFailure(
          AppFailureKind.playback,
          CurrentL10n.value.playbackFailNoCastLiveStream,
        );
      }
      return CastMedia(
        request: request,
        roomId: info.roomId,
        uri: streams.first.urls.first,
      );
    }
    var objectId = request.episodeId ?? request.aid;
    if (objectId == null && request.bvid != null) {
      objectId = (await api.getVideoDetail(
        request.bvid!,
        context: context,
      )).aid;
    }
    if (objectId == null) {
      throw AppFailure(
        AppFailureKind.playback,
        CurrentL10n.value.playbackCastUnsupported,
      );
    }
    final aid = request.episodeId == null ? objectId : request.aid;
    if (receiverResolves) {
      return CastMedia(request: request, aid: aid, receiverResolves: true);
    }
    final cid = request.cid;
    if (cid == null) {
      throw AppFailure(
        AppFailureKind.playback,
        CurrentL10n.value.playbackFailCastMissingId,
      );
    }
    final credential = credentials();
    final token =
        credential != null &&
            !credential.invalid &&
            credential.expiresAt.isAfter(DateTime.now())
        ? credential.accessToken
        : null;
    try {
      final uri = await CastClient(api).playUrl(
        objectId: objectId,
        cid: cid,
        episode: request.episodeId != null,
        quality: request.quality,
        accessToken: token,
        context: context,
      );
      return CastMedia(request: request, aid: aid, uri: uri);
    } on ApiFailure catch (error) {
      if (error.category == ApiFailureCategory.unavailable) {
        throw AppFailure(
          AppFailureKind.playback,
          CurrentL10n.value.playbackFailCastNoFullMedia,
        );
      }
      rethrow;
    }
  }, cancellation: cancellation);

  static int _livePriority(ApiLiveStream stream) =>
      switch ((stream.protocol, stream.format)) {
        ('http_hls', 'ts') => 0,
        ('http_hls', 'fmp4') => 1,
        ('http_stream', 'flv') => 2,
        _ => 3,
      };
}
