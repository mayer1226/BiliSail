import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/app_failure.dart';
import '../../../domain/media_cdn.dart';
import '../../../domain/request_cancellation.dart';
import '../../../l10n/current_l10n.dart';
import '../domain/cdn_speed_test_repository.dart';

final cdnSpeedTestRepositoryProvider = Provider<CdnSpeedTestRepository>(
  (ref) => throw UnimplementedError('CDN speed test must be provided by app'),
);

final cdnSpeedTestControllerProvider =
    NotifierProvider.autoDispose<CdnSpeedTestController, CdnSpeedTestState>(
      CdnSpeedTestController.new,
    );

final class CdnSpeedResult {
  CdnSpeedResult({this.measurement, String? message, this.pending = false})
    : message = message ?? CurrentL10n.value.settingsCdnWaiting;

  CdnSpeedResult.waiting() : this(pending: true);
  CdnSpeedResult.testing()
    : this(message: CurrentL10n.value.settingsCdnTesting, pending: true);

  final CdnSpeedMeasurement? measurement;
  final String message;

  /// Still queued or being measured; no final outcome has been recorded.
  final bool pending;
}

final class CdnSpeedTestState {
  const CdnSpeedTestState({
    this.running = false,
    this.results = const {},
    this.message,
  });
  final bool running;
  final Map<MediaCdnPreference, CdnSpeedResult> results;
  final String? message;
}

final class CdnSpeedTestController extends Notifier<CdnSpeedTestState> {
  RequestCancellation? _cancellation;

  @override
  CdnSpeedTestState build() {
    ref.onDispose(cancel);
    return const CdnSpeedTestState();
  }

  void cancel() {
    _cancellation?.cancel();
    _cancellation = null;
  }

  void stop() {
    cancel();
    state = CdnSpeedTestState(
      results: Map.unmodifiable({
        for (final entry in state.results.entries)
          entry.key: entry.value.measurement == null && entry.value.pending
              ? CdnSpeedResult(message: CurrentL10n.value.settingsCdnStopped)
              : entry.value,
      }),
      message: CurrentL10n.value.settingsCdnTestStopped,
    );
  }

  Future<void> start() async {
    _cancellation?.cancel();
    final cancellation = RequestCancellation();
    _cancellation = cancellation;
    bool current() =>
        ref.mounted &&
        identical(_cancellation, cancellation) &&
        !cancellation.isCancelled;
    final results = {
      for (final choice in MediaCdnPreference.values)
        choice: CdnSpeedResult.waiting(),
    };
    state = CdnSpeedTestState(
      running: true,
      results: Map.unmodifiable(results),
      message: CurrentL10n.value.settingsCdnFetchingSample,
    );
    try {
      final repository = ref.read(cdnSpeedTestRepositoryProvider);
      final sample = await repository.loadSample(cancellation: cancellation);
      if (!current()) return;
      final measured = <Uri, CdnSpeedResult>{};
      for (final choice in MediaCdnPreference.values) {
        if (!current()) return;
        final target = mediaCdnProbeUrl(sample.urls, choice);
        if (target == null) {
          results[choice] = CdnSpeedResult(
            message: CurrentL10n.value.settingsCdnUnsupportedRoute,
          );
        } else if (measured[target] case final cached?) {
          results[choice] = cached;
        } else {
          results[choice] = CdnSpeedResult.testing();
          state = CdnSpeedTestState(
            running: true,
            results: Map.unmodifiable(results),
          );
          CdnSpeedResult result;
          try {
            result = CdnSpeedResult(
              measurement: await repository.measure(
                target,
                sessionEpoch: sample.sessionEpoch,
                cancellation: cancellation,
              ),
            );
          } on AppFailure catch (failure) {
            if (failure.kind == AppFailureKind.cancelled) rethrow;
            result = CdnSpeedResult(message: failure.message);
          }
          if (!current()) return;
          results[choice] = result;
          measured[target] = result;
        }
        state = CdnSpeedTestState(
          running: true,
          results: Map.unmodifiable(results),
        );
      }
      if (current()) {
        state = CdnSpeedTestState(
          results: Map.unmodifiable(results),
          message: CurrentL10n.value.settingsCdnDone,
        );
      }
    } on AppFailure catch (failure) {
      if (current()) {
        state = CdnSpeedTestState(
          results: _settledResults(results),
          message: failure.kind == AppFailureKind.cancelled
              ? CurrentL10n.value.settingsCdnAccountChanged
              : failure.message,
        );
      }
    } catch (_) {
      if (current()) {
        state = CdnSpeedTestState(
          results: _settledResults(results),
          message: CurrentL10n.value.settingsCdnFailed,
        );
      }
    }
  }

  Map<MediaCdnPreference, CdnSpeedResult> _settledResults(
    Map<MediaCdnPreference, CdnSpeedResult> results,
  ) => Map.unmodifiable({
    for (final entry in results.entries)
      entry.key: entry.value.measurement == null && entry.value.pending
          ? CdnSpeedResult(message: CurrentL10n.value.settingsCdnNotTested)
          : entry.value,
  });
}
