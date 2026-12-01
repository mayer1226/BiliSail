import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../domain/app_failure.dart';
import '../../l10n/current_l10n.dart';

/// Desktop browsing and app-owned download staging; Android selects shared folders separately.
final class FileAccessService {
  const FileAccessService();
  bool get canOpenDirectory => Platform.isWindows || Platform.isMacOS;
  bool get canChooseDownloadDirectory => canOpenDirectory;

  /// Mobile document containers can have system aliases above the app's root.
  /// Download children must still be checked without links.
  Future<String?> trustedDownloadDocumentsDirectory() async =>
      Platform.isAndroid || Platform.isIOS
      ? (await getApplicationDocumentsDirectory()).path
      : null;

  Future<String> defaultDownloadDirectory() async {
    // Flatpak exposes XDG_DATA_HOME as persistent app-owned storage. The host's
    // Documents path may be outside the sandbox, even when it can be discovered.
    final root = Platform.isLinux
        ? await getApplicationSupportDirectory()
        : await getApplicationDocumentsDirectory();
    return Platform.isLinux
        ? path.join(root.path, 'offline')
        : path.join(root.path, 'BiliSail', 'offline');
  }

  Future<void> openDirectory(String directory) async {
    if (!canOpenDirectory) return;
    try {
      final folder = Directory(directory);
      if (!await folder.exists()) {
        throw AppFailure(
          AppFailureKind.storage,
          CurrentL10n.value.miscDownloadDirMissing,
        );
      }
      final absolute = folder.absolute.path;
      if (Platform.isWindows) {
        await Process.start('explorer.exe', [
          absolute,
        ], mode: ProcessStartMode.detached);
      } else {
        final result = await Process.run('open', [absolute]);
        if (result.exitCode != 0) {
          throw AppFailure(
            AppFailureKind.storage,
            CurrentL10n.value.miscDownloadDirOpenFailed,
          );
        }
      }
    } on ProcessException {
      throw AppFailure(
        AppFailureKind.storage,
        CurrentL10n.value.miscDownloadDirOpenFailed,
      );
    } on FileSystemException {
      throw AppFailure(
        AppFailureKind.storage,
        CurrentL10n.value.miscDownloadDirAccessFailed,
      );
    }
  }
}
