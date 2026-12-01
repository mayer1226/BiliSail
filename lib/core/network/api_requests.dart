import 'package:bili_api/bili_api.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/app_failure.dart';
import '../../domain/request_cancellation.dart';
import '../../l10n/current_l10n.dart';
import '../logging/core_diagnostic_log.dart';

/// Read the current account-session generation without exposing ApiRequests.
final sessionEpochProvider = Provider<int Function()>(
  (ref) =>
      () => 0,
);

/// Process-owned cancellation scope. Every account transition invalidates reads.
class ApiRequests implements ApiSessionProvider {
  ApiRequests({this.diagnostics});
  final CoreDiagnosticLog? diagnostics;
  int _epoch = 0;
  final Set<ApiCancellation> _active = {};
  final Set<RequestCancellation> _lifetimes = {};

  /// Long-lived transports must be cancelled at the same instant as HTTP reads.
  void Function() trackLifetime(RequestCancellation cancellation) {
    _lifetimes.add(cancellation);
    return () => _lifetimes.remove(cancellation);
  }

  @override
  int get sessionEpoch => _epoch;

  void advanceSession() {
    diagnostics?.record(
      CoreDiagnosticEvent.sessionChanged,
      active: _active.length,
    );
    _epoch++;
    for (final lifetime in _lifetimes.toList()) {
      lifetime.cancel();
    }
    _lifetimes.clear();
    for (final operation in _active.toList()) {
      operation.cancel();
    }
    _active.clear();
  }

  Future<T> run<T>(
    Future<T> Function(ApiRequestContext) operation, {
    RequestCancellation? cancellation,
  }) async {
    final epoch = _epoch;
    final signal = ApiCancellation();
    final detach = cancellation?.onCancel(signal.cancel);
    _active.add(signal);
    final watch = Stopwatch()..start();
    var outcome = CoreDiagnosticOutcome.success;
    Object? failure;
    try {
      if (signal.isCancelled) {
        throw const AppFailure(AppFailureKind.cancelled, '请求已取消');
      }
      final result = await operation(
        ApiRequestContext(
          cancellation: signal,
          sessionEpoch: epoch,
          deadline: DateTime.now().add(const Duration(seconds: 25)),
        ),
      );
      if (signal.isCancelled || epoch != _epoch) {
        throw const AppFailure(AppFailureKind.cancelled, '请求已取消');
      }
      return result;
    } on ApiFailure catch (error) {
      failure = mapApiFailure(error);
      outcome =
          error.category == ApiFailureCategory.cancelled ||
              signal.isCancelled ||
              epoch != _epoch
          ? CoreDiagnosticOutcome.cancelled
          : CoreDiagnosticOutcome.failed;
      if (signal.isCancelled || epoch != _epoch) {
        throw const AppFailure(AppFailureKind.cancelled, '请求已取消');
      }
      throw mapApiFailure(error);
    } catch (error) {
      failure = error;
      outcome = error is AppFailure && error.kind == AppFailureKind.cancelled
          ? CoreDiagnosticOutcome.cancelled
          : CoreDiagnosticOutcome.failed;
      rethrow;
    } finally {
      detach?.call();
      _active.remove(signal);
      diagnostics?.record(
        CoreDiagnosticEvent.requestFinished,
        error: failure,
        outcome: outcome,
        elapsed: watch.elapsed,
        active: _active.length,
      );
    }
  }
}

AppFailure mapApiFailure(ApiFailure error) {
  final l10n = CurrentL10n.value;
  return switch (error.category) {
    ApiFailureCategory.cancelled => const AppFailure(
      AppFailureKind.cancelled,
      '请求已取消',
    ),
    ApiFailureCategory.timeout => AppFailure(
      AppFailureKind.timeout,
      l10n.miscErrConnectionTimeout,
    ),
    ApiFailureCategory.network => AppFailure(
      AppFailureKind.network,
      l10n.miscErrNetworkUnreachable,
    ),
    ApiFailureCategory.http =>
      error.httpStatus == 404
          ? AppFailure(AppFailureKind.notFound, l10n.miscErrContentNotFound)
          : (error.httpStatus ?? 0) >= 500
          ? AppFailure(AppFailureKind.network, l10n.miscErrServiceUnavailable)
          : AppFailure(AppFailureKind.protocol, l10n.miscErrUnsupportedStatus),
    ApiFailureCategory.authentication => AppFailure(
      AppFailureKind.authentication,
      l10n.miscErrLoginRequired,
    ),
    ApiFailureCategory.permission => AppFailure(
      AppFailureKind.permission,
      switch (error.videoAccessKind) {
        ApiVideoAccessKind.chargingExclusive => l10n.miscErrChargingExclusive,
        ApiVideoAccessKind.paid => l10n.miscErrPaidVideo,
        _ => l10n.miscErrNoWatchPermission,
      },
    ),
    ApiFailureCategory.rateLimited
        when error.requiresVerification &&
            const {
              'video_coin',
              'video_coin_app',
              'video_coin_verification',
            }.contains(error.endpointId) =>
      AppFailure(AppFailureKind.rateLimited, l10n.miscErrCoinVerification),
    ApiFailureCategory.rateLimited => AppFailure(
      AppFailureKind.rateLimited,
      error.requiresVerification
          ? l10n.miscErrVerificationRequired
          : error.retryAfter != null
          ? l10n.miscErrRateLimitedRetry(error.retryAfter!.inSeconds + 1)
          : l10n.miscErrRateLimited,
    ),
    ApiFailureCategory.notFound => AppFailure(
      AppFailureKind.notFound,
      l10n.miscErrVideoNotFound,
    ),
    ApiFailureCategory.protocol => AppFailure(
      AppFailureKind.protocol,
      l10n.miscErrUnsupportedData,
    ),
    ApiFailureCategory.unavailable
        when const {
          'video_coin',
          'video_coin_app',
        }.contains(error.endpointId) =>
      AppFailure(AppFailureKind.unknown, switch (error.businessCode) {
        -102 => l10n.miscErrCoinBanned,
        -104 => l10n.miscErrCoinInsufficient,
        10003 => l10n.miscErrCoinVideoMissing,
        34002 => l10n.miscErrCoinSelf,
        34003 => l10n.miscErrCoinLimitInvalid,
        34004 => l10n.miscErrCoinTooFast,
        34005 => l10n.miscErrCoinMaxed,
        final int code => l10n.miscErrCoinFailedCode(code),
        null => l10n.miscErrCoinUnavailable,
      }),
    ApiFailureCategory.unavailable
        when error.endpointId == 'video_coin_verification' =>
      AppFailure(AppFailureKind.unknown, l10n.miscErrCoinVerification),
    ApiFailureCategory.unavailable => AppFailure(
      AppFailureKind.playback,
      l10n.miscErrContentUnavailable,
    ),
  };
}
