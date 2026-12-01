import 'package:bili_mux/bili_mux.dart';

import '../../../domain/app_failure.dart';
import '../../../l10n/current_l10n.dart';
import '../../../domain/request_cancellation.dart';
import '../domain/download_muxer.dart';
import '../domain/download_models.dart';

final class NativeDownloadMuxer implements DownloadMuxer {
  NativeDownloadMuxer({NativeMuxer? native})
    : _native = native ?? NativeMuxer();
  final NativeMuxer _native;
  @override
  bool get available => _native.available;
  @override
  Future<void> merge({
    required String videoPath,
    required String audioPath,
    required String outputPath,
    required DownloadOutput output,
    required RequestCancellation cancellation,
    required void Function(double) onProgress,
  }) async {
    final token = MuxCancellation();
    var active = true;
    // RequestCancellation is shared by queue stages; detach logically after
    // completion so a later pause cannot touch a freed native job.
    cancellation.onCancel(() {
      if (active) token.cancel();
    });
    try {
      await _native.merge(
        videoPath: videoPath,
        audioPath: audioPath,
        outputPath: outputPath,
        container: switch (output) {
          DownloadOutput.mp4 => MuxContainer.mp4,
          DownloadOutput.mkv => MuxContainer.mkv,
          DownloadOutput.separate => throw ArgumentError.value(
            output,
            'output',
          ),
        },
        cancellation: token,
        onProgress: onProgress,
      );
    } on MuxException catch (error) {
      final l10n = CurrentL10n.value;
      throw switch (error.failure) {
        MuxFailure.cancelled => AppFailure(
          AppFailureKind.cancelled,
          l10n.downloadMuxCancelled,
        ),
        MuxFailure.timeout => AppFailure(
          AppFailureKind.timeout,
          l10n.downloadMuxTimeout,
        ),
        MuxFailure.unavailable => AppFailure(
          AppFailureKind.storage,
          l10n.downloadMuxUnavailable,
        ),
        MuxFailure.input => AppFailure(
          AppFailureKind.protocol,
          l10n.downloadMuxInputInvalid,
        ),
        MuxFailure.verification => AppFailure(
          AppFailureKind.storage,
          l10n.downloadMuxVerificationFailed,
        ),
        MuxFailure.output => AppFailure(
          AppFailureKind.storage,
          l10n.downloadMuxWriteFailed,
        ),
        MuxFailure.internal => AppFailure(
          AppFailureKind.storage,
          l10n.downloadMuxFailed,
        ),
      };
    } finally {
      active = false;
    }
  }
}
