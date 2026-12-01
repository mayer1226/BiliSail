import 'package:bili_api/bili_api.dart';

import '../../../core/network/api_requests.dart';
import '../../../domain/app_failure.dart';
import '../../../domain/request_cancellation.dart';
import '../domain/favorite_folder_repository.dart';
import '../../../l10n/current_l10n.dart';

final class ApiFavoriteFolderRepository implements FavoriteFolderRepository {
  ApiFavoriteFolderRepository(
    this.client,
    this.requests, {
    required String Function() accountScope,
    // ignore: prefer_initializing_formals
  }) : _accountScope = accountScope;
  final FavoriteFolderClient client;
  final ApiRequests requests;
  final String Function() _accountScope;
  @override
  String get accountScope => _accountScope();
  @override
  int get sessionEpoch => requests.sessionEpoch;

  void _check(FavoriteFolderTarget target) {
    if (!target.scope.startsWith('user:')) {
      throw AppFailure(
        AppFailureKind.authentication,
        CurrentL10n.value.browseLoginRequired,
      );
    }
    if (target.scope != accountScope) {
      throw AppFailure(
        AppFailureKind.cancelled,
        CurrentL10n.value.browseRequestCancelled,
      );
    }
  }

  @override
  Future<FavoriteFolderInfo> load(
    FavoriteFolderTarget target,
    RequestCancellation cancellation,
  ) => requests.run((context) async {
    _check(target);
    final info = await client.load(target.id, context: context);
    _check(target);
    if (target.scope != 'user:${info.ownerMid}') {
      throw AppFailure(
        AppFailureKind.permission,
        CurrentL10n.value.browseOnlyEditOwnFolder,
      );
    }
    return FavoriteFolderInfo(
      id: info.id,
      title: info.title,
      intro: info.intro,
      isPrivate: info.isPrivate,
    );
  }, cancellation: cancellation);

  @override
  Future<void> update(
    FavoriteFolderTarget target,
    FavoriteFolderEdit edit,
    RequestCancellation cancellation,
  ) => requests.run((context) async {
    _check(target);
    try {
      await client.update(
        target.id,
        title: edit.title,
        intro: edit.intro,
        isPrivate: edit.isPrivate,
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
        throw const FavoriteFolderWriteUncertain();
      }
      if (error.category == ApiFailureCategory.permission) {
        throw AppFailure(
          AppFailureKind.permission,
          CurrentL10n.value.browseCannotEditFolder,
        );
      }
      rethrow;
    }
    _check(target);
  }, cancellation: cancellation);
}
