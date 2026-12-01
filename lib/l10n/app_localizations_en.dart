// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get accountLoginCancelled => 'Login cancelled';

  @override
  String get accountLoginTimedOut => 'Login timed out. Please reopen it.';

  @override
  String get accountCaptchaUnavailable =>
      'The login captcha is temporarily unavailable. Start the login again or sign in with a QR code.';

  @override
  String get accountCaptchaTypeUnavailable =>
      'This verification type is temporarily unavailable. Sign in with a QR code or on the official website.';

  @override
  String get accountWrongCredentials =>
      'Wrong account or password. Please try again.';

  @override
  String get accountNotFound =>
      'Account doesn\'t exist. Please check what you entered.';

  @override
  String get accountSmsCodeWrong => 'Wrong SMS code. Please try again.';

  @override
  String accountLoginIncompleteCode(String code) {
    return 'Login wasn\'t completed. Check your input and try again ($code).';
  }

  @override
  String get accountInputFormatInvalid =>
      'Check the format of your account, password or verification code';

  @override
  String get accountLoginIncompleteSecure =>
      'Login wasn\'t completed, or the login info couldn\'t be stored securely. Please try again.';

  @override
  String get accountGetSmsFirst => 'Get an SMS code first';

  @override
  String get accountCaptchaConfigExpired =>
      'The captcha configuration has expired. Start the login again or sign in with a QR code.';

  @override
  String get accountRestartLogin => 'Please start the login again';

  @override
  String get accountRedoCaptcha => 'Please complete the verification again';

  @override
  String get accountSessionRestoredOffline =>
      'Local session restored. Permissions will be verified again when you\'re online.';

  @override
  String get accountSessionVerifyUnavailable =>
      'Can\'t verify the local session right now. Please try again later.';

  @override
  String get accountSecureStorageUnavailable =>
      'Couldn\'t read secure storage, so guest mode is in use. Login info was not written to a regular file.';

  @override
  String get accountQrExpired => 'The QR code has expired. Please refresh.';

  @override
  String get accountLoginIncompleteNoSave =>
      'Login wasn\'t completed. Please try again. Login isn\'t kept when credentials can\'t be stored securely.';

  @override
  String get accountWebSessionInvalid =>
      'No valid web login session was obtained. Try again or sign in with a QR code.';

  @override
  String get accountSignedOutCleanupFailed =>
      'Signed out, but some session resources couldn\'t be cleaned up. Please try again.';

  @override
  String get accountSignedOutCredentialDeleteFailed =>
      'This session has ended, but the system credentials couldn\'t be deleted. Sign out again before closing the app.';

  @override
  String get accountPasswordSmsUnsupported =>
      'Password and SMS login isn\'t supported in this environment';

  @override
  String get accountMyAccount => 'My Account';

  @override
  String get accountSignIn => 'Sign In';

  @override
  String get accountSignInBilibili => 'Sign In to Bilibili';

  @override
  String get accountClose => 'Close';

  @override
  String get accountSignedIn => 'Signed in';

  @override
  String get accountProfilePage => 'Profile';

  @override
  String get accountSignOut => 'Sign Out';

  @override
  String get accountQrScanned => 'Scanned. Confirm on your phone.';

  @override
  String get accountQrScanPrompt => 'Scan with the Bilibili mobile app';

  @override
  String get accountSwitchLoginMethod => 'Switch Login Method';

  @override
  String get accountWaitingWebLogin =>
      'Waiting for the website login to finish';

  @override
  String get accountQrIntro =>
      'Scan once to sign in and get your account\'s Web and App recommendations.\nYou can also keep watching as a guest.';

  @override
  String get accountGetQrCode => 'Get Login QR Code';

  @override
  String get accountPasswordSmsLogin => 'Password / SMS Login';

  @override
  String get accountWebLogin => 'Website Login';

  @override
  String get accountLoginToSync =>
      'Sign in to sync favorites, feed and watch history';

  @override
  String get accountSignInAction => 'Sign In';

  @override
  String accountLevel(String level) {
    return 'Level $level';
  }

  @override
  String accountMaxLevel(String experience) {
    return 'Max level · $experience';
  }

  @override
  String accountExperience(String current, String next) {
    return 'EXP $current / $next';
  }

  @override
  String accountCoins(String count) {
    return 'Coins $count';
  }

  @override
  String get accountProfileLoadRetry => 'Couldn\'t load profile. Tap to retry';

  @override
  String get accountFollowing => 'Following';

  @override
  String get accountFollowers => 'Followers';

  @override
  String get accountPersonalCenter => 'Personal Center';

  @override
  String get accountMyMessages => 'My Messages';

  @override
  String get accountUnreadRetry => 'Couldn\'t get unread count. Retry';

  @override
  String get accountHistory => 'Watch History';

  @override
  String get accountDownloadManager => 'Download Manager';

  @override
  String get accountLiveCenter => 'Live Center';

  @override
  String accountRetryProfileWithReason(String reason) {
    return '$reason. Retry account profile';
  }

  @override
  String get accountRetryProfile =>
      'Couldn\'t load account profile. Retry account profile';

  @override
  String get accountCoinPrefix => 'Coins';

  @override
  String get accountBCoinPrefix => 'B-Coins';

  @override
  String get accountCoinSuffix => '';

  @override
  String get accountNotSignedIn => 'Not signed in';

  @override
  String get accountExperienceProgress => 'Experience progress';

  @override
  String get accountExperienceProgressUnknown => 'Experience progress unknown';

  @override
  String get accountLoginToSyncWatching => 'Sign in to sync your viewing';

  @override
  String get accountLoginCancelledReopen =>
      'Login cancelled. Close this and sign in again.';

  @override
  String get accountVerifyInfoIncomplete => 'Verification info is incomplete';

  @override
  String get accountCaptchaLoadFailed =>
      'Couldn\'t load the verification. Check your network and try again.';

  @override
  String get accountVerifyIncomplete =>
      'Verification wasn\'t completed. Please try again later.';

  @override
  String get accountVerifyBoundPhone => 'Verify Linked Phone Number';

  @override
  String get accountClosePasswordSmsLogin => 'Close password and SMS login';

  @override
  String get accountPasswordLogin => 'Password';

  @override
  String get accountSmsLogin => 'SMS';

  @override
  String get accountPhoneOrEmail => 'Phone number / Email';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountCountryCode => 'Country / region code';

  @override
  String get accountPhone => 'Phone number';

  @override
  String get accountSmsCode => 'SMS code';

  @override
  String accountResendIn(String seconds) {
    return 'Resend in ${seconds}s';
  }

  @override
  String get accountGetSmsCode => 'Get SMS Code';

  @override
  String get accountProcessing => 'Processing…';

  @override
  String get commentLoadFailed =>
      'Couldn\'t load comments. Please try again later.';

  @override
  String get commentLocateUnsupported =>
      'This comment section doesn\'t support locating a comment';

  @override
  String get commentEmoteUnavailable =>
      'The emote service is temporarily unavailable';

  @override
  String get commentNoEmotes => 'No emotes available';

  @override
  String get commentResultUncertain =>
      'The result can\'t be confirmed right now. Check the comments before trying again. It wasn\'t retried automatically.';

  @override
  String get commentImageRootOnly =>
      'Images are only supported on top-level comments. Cancel the reply to post.';

  @override
  String get commentImageUploadUnavailable =>
      'Can\'t upload comment images right now';

  @override
  String get commentSubmittedRestricted =>
      'Comment submitted but not public yet. Check back later.';

  @override
  String get commentReplySubmittedRestricted =>
      'Reply submitted but not public yet. Check back later.';

  @override
  String get commentSent => 'Comment sent';

  @override
  String get commentReplySent => 'Reply sent';

  @override
  String get commentSubmittedRefresh =>
      'Comment submitted. Refresh to confirm whether it\'s visible.';

  @override
  String get commentReplySubmittedRefresh =>
      'Reply submitted. Refresh to confirm whether it\'s visible.';

  @override
  String get commentImageFileLabel => 'Comment images';

  @override
  String get commentLocateTimeout =>
      'Locating the comment timed out. Please try again later.';

  @override
  String get commentVideoLinkTimeout =>
      'Resolving the video link timed out. Please try again later.';

  @override
  String get commentVideoLinkFailed =>
      'Couldn\'t resolve the video link. Check your network and try again.';

  @override
  String get commentVideoLinkInvalid => 'The video link format is invalid';

  @override
  String get commentShortLinkRedirectInvalid =>
      'The short video link redirects abnormally';

  @override
  String get commentRequestCancelled => 'Request cancelled';

  @override
  String get commentShortLinkNoTarget =>
      'The short video link has no target address';

  @override
  String get commentShortLinkUnreachable =>
      'The short video link is temporarily unreachable';

  @override
  String get commentTimeJustNow => 'Just now';

  @override
  String commentTimeMinutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String commentTimeHoursAgo(int count) {
    return '$count h ago';
  }

  @override
  String commentTimeYesterday(String time) {
    return 'Yesterday $time';
  }

  @override
  String commentTimeDaysAgo(int count) {
    return '$count days ago';
  }

  @override
  String get profileBlockActionUnconfirmed =>
      'The action wasn\'t confirmed. Refresh the blocklist status and try again.';

  @override
  String get profileBlocklistLoadFailed =>
      'Couldn\'t load the blocklist status. Please try again.';

  @override
  String get profileUploaderFallback => 'Uploader';

  @override
  String get profileFolderFallback => 'Favorite folder';

  @override
  String get profileQueueTimeout =>
      'Loading the playlist timed out. Please try again.';

  @override
  String get profileNoPlayableUploads => 'No playable public uploads';

  @override
  String get profileNoPlayableInFolder =>
      'No playable videos on this favorites page';

  @override
  String get profileVideoNotInFolder =>
      'This video is no longer on the current favorites page. Refresh and try again.';

  @override
  String get profileQueueLoadFailed =>
      'Couldn\'t load the playlist right now. Please try again.';

  @override
  String get profileLoadFailed =>
      'Couldn\'t load the user profile right now. Please try again.';

  @override
  String get profileFollowGroupsLoadFailed =>
      'Couldn\'t load follow groups right now. Please try again.';

  @override
  String get profileGroupCreateInvalid =>
      'The new group didn\'t return a valid ID';

  @override
  String get profileActionUnconfirmed =>
      'The result wasn\'t confirmed. Refresh before trying again.';

  @override
  String get profileRefreshFollowingFirst =>
      'Refresh the follow management status before trying again';

  @override
  String get profileDetailsLoadFailed =>
      'Couldn\'t load extended profile info right now';

  @override
  String get profileLiveRoomLoadFailed =>
      'Couldn\'t load live room info right now. Please try again.';

  @override
  String get profileNoNewContent =>
      'Several pages in a row had nothing new. Retry to keep loading.';

  @override
  String get profileContentLoadFailed =>
      'Couldn\'t load content right now. Please try again.';

  @override
  String get profileReportSessionChanged =>
      'Your sign-in status changed. Close this and start the report again.';

  @override
  String get profileReportCancelled => 'Report cancelled. Close this window.';

  @override
  String get profileReportUnavailable =>
      'Can\'t report right now. Please try again later.';

  @override
  String get profileReportUncertain =>
      'The report result wasn\'t confirmed. Please don\'t submit it again.';

  @override
  String get profileReportRejected =>
      'The report wasn\'t accepted. Please try again later.';

  @override
  String get profileFollowGroupsOwnerOnly =>
      'You can only view your own follow groups';

  @override
  String get profileDefaultGroup => 'Default Group';

  @override
  String get profileContentNotFound =>
      'The user or profile content doesn\'t exist. It may have been deleted.';

  @override
  String get profileContentRestricted =>
      'This profile content isn\'t visible. It may be private or restricted.';

  @override
  String get profileFolderEntryUnplayable =>
      'This favorite item can\'t be played';

  @override
  String get profileAllFollowing => 'All Following';

  @override
  String profileMessageTapRetry(String message) {
    return '$message. Tap to retry';
  }

  @override
  String get profileLibraryBangumi => 'Following Anime';

  @override
  String get profileLibraryDrama => 'Following Series';

  @override
  String get profileFolderLabel => 'Favorite Folders';

  @override
  String get profileSeriesLabel => 'Series';

  @override
  String get profileCollectionLabel => 'Collections';

  @override
  String get profileVideoCountUnknown => 'Video count unknown';

  @override
  String profileVideoCount(int count) {
    return '$count videos';
  }

  @override
  String profilePlayTitle(String title) {
    return 'Play $title';
  }

  @override
  String get profileViewOriginalPost => 'View Original Post';

  @override
  String profileManageUser(String name) {
    return 'Manage $name';
  }

  @override
  String get profileWatched => 'Watched';

  @override
  String get profileViewsLabel => 'Views';

  @override
  String get profileDanmakuLabel => 'Danmaku';

  @override
  String get profilePublishedUnknown => 'Publish date unknown';

  @override
  String profilePublishedOn(String date) {
    return 'Published $date';
  }

  @override
  String get profileDetailsTitle => 'User Profile';

  @override
  String get profileNickname => 'Nickname';

  @override
  String get profileLevelLabel => 'Level';

  @override
  String get profileMember => 'Membership';

  @override
  String get profileVerification => 'Verification';

  @override
  String get profileGender => 'Gender';

  @override
  String get profileBirthday => 'Birthday';

  @override
  String get profileLikes => 'Likes';

  @override
  String get profileUploads => 'Uploads';

  @override
  String get profileUnknown => 'Unknown';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileNoBio => 'No bio yet';

  @override
  String profileExtendedInfo(String message) {
    return 'Extended info: $message';
  }

  @override
  String get profileReportTitle => 'Report Uploader';

  @override
  String profileUidLabel(String uid) {
    return 'UID: $uid';
  }

  @override
  String get profileReportContentPrompt =>
      'What to report (required, select one or more)';

  @override
  String get profileReportAvatar => 'Inappropriate avatar';

  @override
  String get profileReportNickname => 'Inappropriate nickname';

  @override
  String get profileReportSignature => 'Inappropriate bio';

  @override
  String get profileReportReasonPrompt => 'Reason (optional, select one)';

  @override
  String get profileReasonSexual => 'Pornographic or vulgar';

  @override
  String get profileReasonMisinformation => 'Misinformation';

  @override
  String get profileReasonProhibited => 'Prohibited content';

  @override
  String get profileReasonPersonalAttack => 'Personal attacks';

  @override
  String get profileReasonGamblingFraud => 'Gambling or fraud';

  @override
  String get profileReasonIllegalPromotion => 'Illegal traffic-diverting links';

  @override
  String get profileSubmitting => 'Submitting…';

  @override
  String get profileSubmitReport => 'Submit Report';

  @override
  String get profileNewGroup => 'New Group';

  @override
  String get profileRenameGroup => 'Rename Group';

  @override
  String get profileGroupName => 'Group name';

  @override
  String get profileDeleteGroup => 'Delete Group';

  @override
  String profileDeleteGroupMessage(String name) {
    return 'Delete “$name”? Followed users in the group are kept.';
  }

  @override
  String get profileDelete => 'Delete';

  @override
  String get profileAddToBlocklist => 'Add to Blocklist';

  @override
  String get profileUserUid => 'User UID';

  @override
  String get profileBackToFollowing => 'Back to Following';

  @override
  String get profileBlocklistManage => 'Blocklist Management';

  @override
  String get profileSearchAllFollowing => 'Search all following';

  @override
  String get profileSearchFollowing => 'Search following';

  @override
  String get profileClearSearch => 'Clear search';

  @override
  String get profileFollowingSort => 'Sort following';

  @override
  String get profileRecentFollowed => 'Recently followed';

  @override
  String get profileMostVisited => 'Most visited';

  @override
  String get profileFollowingManage => 'Following management';

  @override
  String get profileGroupSort => 'Sort Groups';

  @override
  String get profileAllFollowingSearchResults =>
      'Search results in all following';

  @override
  String get profileRefreshFollowingState => 'Refresh follow management status';

  @override
  String get profileFollowAndGroupSettings => 'Follow and Group Settings';

  @override
  String get profileRemoveFromBlocklist => 'Remove from Blocklist';

  @override
  String get profileDone => 'Done';

  @override
  String get profileConfirmRemoveBlock =>
      'Remove this user from the blocklist?';

  @override
  String get profileConfirmAddBlock => 'Add this user to the blocklist?';

  @override
  String get profileConfirm => 'Confirm';

  @override
  String profileEnterField(String label) {
    return 'Please enter $label';
  }

  @override
  String profileMaxChars(int count) {
    return 'Up to $count characters';
  }

  @override
  String get profileEnterValidUid => 'Please enter a valid UID';

  @override
  String get profileSave => 'Save';

  @override
  String get profileEnterLiveRoomLive => 'Enter the live room (currently live)';

  @override
  String get profileEnterLiveRoomOffline =>
      'Enter the live room (not live right now)';

  @override
  String get profileNowLive => 'Live Now';

  @override
  String get profileLiveRoom => 'Live Room';

  @override
  String get profileMyHome => 'My profile';

  @override
  String get profileViewAvatar => 'View avatar';

  @override
  String get profileVip => 'Premium member';

  @override
  String get profileBack => 'Back';

  @override
  String get profileMoreActions => 'More profile actions';

  @override
  String get profileBlockStateLoading => 'Reading blocklist status…';

  @override
  String get profileRefreshBlockState => 'Refresh blocklist status';

  @override
  String get profileReport => 'Report';

  @override
  String get profileCopyUid => 'Copy UID';

  @override
  String get profileCopyLink => 'Copy Profile Link';

  @override
  String get profileOpenInBrowser => 'Open in Browser';

  @override
  String get profileRefreshHome => 'Refresh Profile';

  @override
  String get profileCollapseBio => 'Collapse bio';

  @override
  String get profileExpandBio => 'Expand bio';

  @override
  String profileStatTooltip(String label, String count) {
    return '$label: $count';
  }

  @override
  String get profileLoadingQueue => 'Loading playlist';

  @override
  String get profilePlayAll => 'Play All';

  @override
  String get profileSortLatest => 'Latest';

  @override
  String get profileSortMostPlayed => 'Most played';

  @override
  String get profileSortMostFavorited => 'Most favorited';

  @override
  String get profileSearchUploads => 'Search uploads';

  @override
  String get profileCollapseSearch => 'Collapse search';

  @override
  String get profileExpandSearch => 'Expand search';

  @override
  String get profileOrderDefault => 'Default order';

  @override
  String get profileOrderReversed => 'Reverse order';

  @override
  String get profileCopyFailed => 'Couldn\'t copy. Please try again.';

  @override
  String get profileOpenHomeLinkFailed => 'Couldn\'t open the profile link';

  @override
  String get profileReportSubmitted => 'Report submitted';

  @override
  String get profileBlockConfirmAdd => 'Add this user to the blocklist?';

  @override
  String get profileBlockConfirmRemove =>
      'Remove this user from the blocklist?';

  @override
  String get profileUidCopied => 'UID copied';

  @override
  String get profileLinkCopied => 'Profile link copied';

  @override
  String get profileDirectMessage => 'Message';

  @override
  String profileLiveRoomMessage(String message) {
    return 'Live room: $message';
  }

  @override
  String get profileDetailsRetry =>
      'Couldn\'t load extended info. Tap to retry';

  @override
  String get profileVideoNotInFolderQueue =>
      'This video isn\'t in the current favorites playlist. Refresh and try again.';

  @override
  String get profileOpenLinkFailed =>
      'Couldn\'t open the link. Please try again later.';

  @override
  String get profileBackToFolders => 'Back to favorite folders';

  @override
  String get profileBackToCollections => 'Back to collections';

  @override
  String profileSortBy(String order) {
    return 'Sort order ($order)';
  }

  @override
  String profileSectionNotPublic(String section) {
    return 'This user hasn\'t made the $section list public';
  }

  @override
  String profileSectionEmpty(String section) {
    return 'No public content in $section';
  }

  @override
  String get profileBlocklistEmpty => 'The blocklist is empty';

  @override
  String get profileNoMatchingFollowing => 'No matching followed users found';

  @override
  String get profileNoMatchingFavorites => 'No matching favorite videos found';

  @override
  String get profileShownCap =>
      'Showing 500 items. Use search or sort to find more.';

  @override
  String get profileShownAll => 'All visible content is shown';

  @override
  String get profileRefresh => 'Refresh';

  @override
  String get commentTitle => 'Comments';

  @override
  String get videoCollectionSubscriptionLoadFailed =>
      'Couldn\'t load the subscription status. Please refresh.';

  @override
  String get videoCollectionSubscriptionUncertain =>
      'The subscription result couldn\'t be confirmed. Refresh the status before trying again.';

  @override
  String get videoCollectionSubscriptionFailed =>
      'The collection subscription action failed. Please try again later.';

  @override
  String get videoRequestCancelled => 'Request cancelled';

  @override
  String get videoQueueTimeoutFavorites =>
      'Loading favorite videos timed out. Please try again.';

  @override
  String get videoQueueTimeoutUploads =>
      'Loading uploads timed out. Please try again.';

  @override
  String get videoQueueNothingPlayable =>
      'Nothing playable on this video\'s page';

  @override
  String get videoQueueNoNewFavorites =>
      'Several pages in a row had no new favorite videos. Retry to keep loading.';

  @override
  String get videoQueueNoNewUploads =>
      'Several pages in a row had no new uploads. Retry to keep loading.';

  @override
  String get videoQueueLoadFailedFavorites =>
      'Couldn\'t load favorite videos right now. Please try again.';

  @override
  String get videoQueueLoadFailedUploads =>
      'Couldn\'t load uploads right now. Please try again.';

  @override
  String get videoQueueSourceInvalid => 'The playlist source is invalid';

  @override
  String get videoLoginRequired => 'Please sign in first';

  @override
  String get videoActionSucceeded => 'Done';

  @override
  String get videoWatchLaterUncertain =>
      'The result of adding couldn\'t be confirmed. Refresh and check your Watch Later list, or try again.';

  @override
  String get videoResultUncertain =>
      'The result couldn\'t be confirmed and wasn\'t retried automatically. Check the status before trying again.';

  @override
  String get videoVipDanmakuRequired =>
      'Colored danmaku requires an active premium membership';

  @override
  String get videoActionFailed => 'The action failed. Please try again later.';

  @override
  String get videoFollowUncertain =>
      'The follow result couldn\'t be confirmed. Refresh the status before trying again.';

  @override
  String get videoGroupUncertain =>
      'The group result couldn\'t be confirmed. Refresh the status before trying again.';

  @override
  String get videoAuthorActionFailed =>
      'Couldn\'t load uploader info or complete the action. Please try again.';

  @override
  String videoUploadsOf(String name) {
    return '$name\'s uploads';
  }

  @override
  String videoFollowersCount(String count) {
    return '$count followers';
  }

  @override
  String videoLikesCount(String count) {
    return '$count likes';
  }

  @override
  String get videoExpandInfo => 'Expand video info';

  @override
  String get videoFeaturedLoading => 'Loading featured videos…';

  @override
  String get videoFeaturedEmpty => 'No featured videos';

  @override
  String get videoReload => 'Reload';

  @override
  String videoMessageRetry(String message) {
    return '$message · Retry';
  }

  @override
  String get videoDetailLoadFailed => 'Couldn\'t load video details';

  @override
  String get videoPartNotFound => 'This video part wasn\'t found';

  @override
  String get videoInfo => 'Video Info';

  @override
  String get videoAccessGranted =>
      'This account has watch access. The playable content is whatever the server returns.';

  @override
  String get videoAccessCharging =>
      'Watching the full video requires the charging tier set by the uploader. If you already have it, sign in with that account. To get it or watch a preview, go to the official website.';

  @override
  String get videoAccessPurchase =>
      'Watching the full video requires a purchase. If you already bought it, sign in with that account. To buy it or watch a preview, go to the official website.';

  @override
  String get videoGoToBilibili => 'Go to Bilibili';

  @override
  String get videoOpenOfficialFailed => 'Couldn\'t open the official page';

  @override
  String get videoCoinCheckFailed =>
      'Couldn\'t check the coin status right now. Please try again.';

  @override
  String get videoCoinRefreshed =>
      'Coin status refreshed. Please check it before giving coins.';

  @override
  String get videoAlreadyCoined => 'You\'ve already given coins to this video';

  @override
  String get videoCoinTitle => 'Give Coins to Video';

  @override
  String get videoCoinPrompt => 'Choose how many coins to give this time';

  @override
  String videoCoinCount(int count) {
    return '$count coins';
  }

  @override
  String get videoCoinCaptchaFailed =>
      'Couldn\'t load the coin security check. Please try again later.';

  @override
  String get videoFoldersLoadFailed =>
      'Couldn\'t load favorite folders. Please try again.';

  @override
  String get videoCopyLinkFailed => 'Couldn\'t copy the video link';

  @override
  String get videoLinkCopied => 'Video link copied';

  @override
  String get videoMore => 'More';

  @override
  String get videoStoryMode => 'Swipe to Watch';

  @override
  String get videoDownload => 'Download Video';

  @override
  String get videoAddedWatchLater => 'Added to Watch Later';

  @override
  String get videoLiked => 'Liked';

  @override
  String videoLikeWithCount(String count) {
    return 'Like $count';
  }

  @override
  String get videoCoinCheckStatus => 'Check coin status';

  @override
  String videoCoinedCount(int count) {
    return 'Gave $count coins';
  }

  @override
  String videoCoinWithCount(String count) {
    return 'Coin $count';
  }

  @override
  String get videoCheck => 'Check';

  @override
  String get videoFavorited => 'Favorited';

  @override
  String videoFavoriteWithCount(String count) {
    return 'Favorite $count';
  }

  @override
  String get videoShare => 'Share';

  @override
  String get videoOfficialPage => 'Official page';

  @override
  String get videoOfficialShort => 'Website';

  @override
  String get videoLike => 'Like';

  @override
  String get videoCoin => 'Coin';

  @override
  String get videoFavorite => 'Favorite';

  @override
  String get videoFavoriteTo => 'Save to';

  @override
  String get videoNoFavoriteFolders =>
      'You don\'t have any favorite folders yet. Create one on Bilibili first.';

  @override
  String videoAuthorStats(String followers, String likes) {
    return '$followers followers · $likes likes';
  }

  @override
  String get videoRefreshAuthor => 'Refresh uploader info';

  @override
  String get videoBranchLoading => 'Loading story options…';

  @override
  String get videoBranchLoadFailed => 'Couldn\'t load story options';

  @override
  String get videoRetry => 'Retry';

  @override
  String get videoRestart => 'Watch from the start';

  @override
  String videoPartsHeading(int count) {
    return 'Video parts · $count P';
  }

  @override
  String get videoJumpTop => 'Jump to top';

  @override
  String get videoJumpBottom => 'Jump to bottom';

  @override
  String get videoJumpCurrent => 'Jump to current';

  @override
  String get videoPlayAscending => 'Play in order';

  @override
  String get videoPlayDescending => 'Play in reverse';

  @override
  String get videoOrderAscending => 'In order';

  @override
  String get videoOrderDescending => 'Reverse';

  @override
  String videoPlayCount(String count) {
    return '$count views';
  }

  @override
  String get videoSubProcessing => 'Working';

  @override
  String get videoSubReading => 'Loading';

  @override
  String get videoSubRefreshStatus => 'Refresh status';

  @override
  String get videoSubscribed => 'Subscribed';

  @override
  String get videoSubscribeCollection => 'Subscribe to Collection';

  @override
  String get videoRefreshSubscription =>
      'Refresh collection subscription status';

  @override
  String get videoUnsubscribeCollection => 'Unsubscribe from collection';

  @override
  String get videoLoginFirst => 'Sign in first to continue';

  @override
  String get videoUnsubscribed => 'Unsubscribed';

  @override
  String get videoSubscribedCollection => 'Subscribed to the collection';

  @override
  String get videoCollapseParts => 'Collapse parts';

  @override
  String get videoExpandParts => 'Expand parts';

  @override
  String get videoPartsLoadFailed => 'Couldn\'t load parts';

  @override
  String get videoNoParts => 'No parts';

  @override
  String get videoNoCommentInfo => 'No comment info';

  @override
  String get videoPlayerNotReady => 'The player isn\'t ready yet';

  @override
  String get videoDanmakuSent => 'Danmaku sent';

  @override
  String get videoDanmakuHintSignedIn =>
      'Send a friendly danmaku to share the moment';

  @override
  String get videoDanmakuHintGuest => 'Sign in to send danmaku';

  @override
  String get videoDanmakuVerifyTooltip =>
      'Check the result of the last danmaku to resume sending';

  @override
  String get videoDanmakuVerified => 'Checked';

  @override
  String get videoSending => 'Sending';

  @override
  String get videoSend => 'Send';

  @override
  String get videoStaffTitle => 'Creators';

  @override
  String videoStaffCount(int count) {
    return '$count people';
  }

  @override
  String get videoCollapseStaff => 'Collapse creators';

  @override
  String get videoExpandStaff => 'Expand creators';

  @override
  String get videoTagsLoading => 'Loading tags…';

  @override
  String get videoTagsLoadFailed => 'Couldn\'t load tags. Tap to retry';

  @override
  String get videoTags => 'Tags';

  @override
  String videoSearchTag(String tag) {
    return 'Search: $tag';
  }

  @override
  String get videoDetailLoading => 'Loading video details…';

  @override
  String get videoDetailUnavailable => 'Video details unavailable';

  @override
  String get videoNoPlayableParts => 'This video has no playable parts';

  @override
  String get videoCollectionAndRelated => 'Collection & Related';

  @override
  String get videoRelated => 'Related';

  @override
  String get videoSynopsis => 'Description';

  @override
  String get videoCollapseInfo => 'Collapse video info';

  @override
  String get videoLoadingNext => 'Loading the next video…';

  @override
  String get videoCollapse => 'Collapse';

  @override
  String get videoExpand => 'Expand';

  @override
  String get videoInteractive => 'Interactive video';

  @override
  String get videoNoDescription => 'The uploader hasn\'t written a description';

  @override
  String get videoRelatedLoadStopped =>
      'Couldn\'t load related videos. Continuous playback stopped.';

  @override
  String get videoClosePlaylistTitle => 'Close the playlist?';

  @override
  String get videoClosePlaylistMessage =>
      'After closing, the current video plays as a regular video.';

  @override
  String get videoRemovedFromWatchLater => 'Removed from Watch Later';

  @override
  String get videoRemoveUncertain =>
      'The removal couldn\'t be confirmed. Refresh and check your Watch Later list.';

  @override
  String get videoRelatedLoading => 'Loading related videos…';

  @override
  String get videoRelatedLoadFailed => 'Couldn\'t load related videos';

  @override
  String get videoNoRelated => 'No related videos';

  @override
  String videoItemCount(int count) {
    return '$count items';
  }

  @override
  String get videoClosePlaylistTooltip => 'Close playlist';

  @override
  String get videoLoadPrevious => 'Load earlier videos';

  @override
  String get videoLoadMoreUploads => 'Load more uploads';

  @override
  String get videoLoadMoreVideos => 'Load more videos';

  @override
  String get browseAdjustSplitWidth => 'Adjust article and comment widths';

  @override
  String get browseAll => 'All';

  @override
  String get browseAllFeed => 'All feed';

  @override
  String get browseAllMyFavorites => 'All my favorites';

  @override
  String get browseAllSite => 'All';

  @override
  String get browseAppIdentityUnsupported =>
      'This environment does not support App recommendation identity settings.';

  @override
  String get browseAppLoginExpired =>
      'The App sign-in has expired. Sign in again from the account menu.';

  @override
  String get browseAppSourceUnsupported =>
      'The recommendation service doesn\'t support the App source';

  @override
  String browseAreaName(String name) {
    return 'Category $name';
  }

  @override
  String get browseArticle => 'Article';

  @override
  String get browseArticleCollection => 'Collection';

  @override
  String get browseArticleCollectionInvalid => 'Invalid collection link';

  @override
  String get browseArticleComments => 'Article Comments';

  @override
  String get browseArticleCommentsClosed =>
      'Comments are closed for this article';

  @override
  String get browseArticleCommentsUnsupported =>
      'Comments aren\'t supported for this article. View them on the official page.';

  @override
  String browseArticleCount(String count) {
    return '$count articles';
  }

  @override
  String get browseArticleLinkCopied => 'Article link copied';

  @override
  String get browseArticleLinkInvalid => 'Invalid article link';

  @override
  String get browseArticleListNotFound =>
      'The collection doesn\'t exist or was deleted';

  @override
  String get browseArticleLoadFailed =>
      'Failed to load the article. Please try again later.';

  @override
  String get browseArticleNotFound =>
      'The article doesn\'t exist or was deleted';

  @override
  String get browseArticleSaveUncertain =>
      'Couldn\'t confirm the favorite result. Refresh to check or retry manually.';

  @override
  String get browseArticleServiceUnavailable =>
      'The article service is unavailable';

  @override
  String browseArticleWithId(String id) {
    return 'Article $id';
  }

  @override
  String get browseAuthorsLoadFailedTap =>
      'Failed to load the uploader list. Tap to retry.';

  @override
  String get browseAuthorsNoNew => 'No new uploaders. Retry to keep loading.';

  @override
  String get browseAuthorsPageStalled =>
      'Uploader list paging did not advance. Please try again.';

  @override
  String get browseBack => 'Back';

  @override
  String get browseBackToChat => 'Back to chat';

  @override
  String get browseCannotEditFolder => 'This account can\'t edit this folder';

  @override
  String get browseCannotOpenBrowser =>
      'Can\'t open the browser. Please try again later.';

  @override
  String get browseCannotOpenLink =>
      'Can\'t open the link. Please try again later.';

  @override
  String get browseCannotOpenRecommendation =>
      'Can\'t open this recommendation. Please try again later.';

  @override
  String get browseCannotOpenWebsite => 'Can\'t open the official website';

  @override
  String get browseCategoriesLoadFailed => 'Failed to load categories';

  @override
  String get browseCategoryAnimals => 'Animals';

  @override
  String get browseCategoryAnimation => 'Animation';

  @override
  String get browseCategoryArticle => 'Articles';

  @override
  String get browseCategoryArticleList => 'Collections';

  @override
  String get browseCategoryCinema => 'Movies & Series';

  @override
  String get browseCategoryCourse => 'Courses';

  @override
  String get browseCategoryEntertainment => 'Entertainment';

  @override
  String get browseCategoryFashion => 'Fashion';

  @override
  String get browseCategoryFilmTv => 'Film & TV';

  @override
  String get browseCategoryFood => 'Food';

  @override
  String get browseCategoryGaming => 'Gaming';

  @override
  String get browseCategoryKichiku => 'Kichiku';

  @override
  String get browseCategoryKnowledge => 'Knowledge';

  @override
  String get browseCategoryLifestyle => 'Lifestyle';

  @override
  String get browseCategoryMusic => 'Music';

  @override
  String get browseCategoryTech => 'Tech';

  @override
  String get browseChat => 'Chat';

  @override
  String get browseClearHistory => 'Clear history';

  @override
  String get browseClearHistoryBody =>
      'This clears all cloud watch history for this account on every device, including videos, movies and series, live streams, articles and courses. This can\'t be undone.';

  @override
  String get browseClearHistoryTitle => 'Clear watch history?';

  @override
  String get browseClearSearch => 'Clear search';

  @override
  String get browseClearUncertain =>
      'Clear result unconfirmed. Refresh to check.';

  @override
  String get browseCloudHistoryCleared => 'Cloud watch history cleared';

  @override
  String get browseCollapse => 'Collapse';

  @override
  String get browseCollapseAreas => 'Collapse categories';

  @override
  String get browseCollapseLiveInfo => 'Collapse live info';

  @override
  String get browseCollapseRoomDetails => 'Collapse room details';

  @override
  String get browseCollapseSearch => 'Collapse search';

  @override
  String get browseCollection => 'Collection';

  @override
  String get browseCollectionEmpty => 'This collection has no articles';

  @override
  String get browseCollectionLoadFailed => 'Failed to load the collection';

  @override
  String browseCollectionWithId(String id) {
    return 'Collection $id';
  }

  @override
  String get browseComment => 'Comments';

  @override
  String get browseConfirmCancel => 'Confirm';

  @override
  String get browseConfirmClear => 'Clear';

  @override
  String get browseConfirmDelete => 'Delete';

  @override
  String get browseContentLoadFailed =>
      'Failed to load content. Please try again.';

  @override
  String get browseCopyFailed => 'Copy failed. Please try again.';

  @override
  String get browseCopyLink => 'Copy link';

  @override
  String browseCreatedOn(String date) {
    return 'Created $date';
  }

  @override
  String get browseCreatedUnknown => 'Creation time unknown';

  @override
  String get browseDanmakuSendFailed =>
      'Failed to send Danmaku. Please try again later.';

  @override
  String get browseDanmakuSent => 'Danmaku sent';

  @override
  String get browseDeleteFolder => 'Delete folder';

  @override
  String browseDeleteFolderConfirm(String title) {
    return 'Delete the folder “$title”? Favorites inside it will also be deleted. This can\'t be undone.';
  }

  @override
  String get browseDeleteFolderUnavailable =>
      'Deleting the folder isn\'t available right now';

  @override
  String get browseDeleteRecord => 'Delete record';

  @override
  String get browseDeleting => 'Deleting';

  @override
  String get browseDescriptionOptional => 'Description (optional)';

  @override
  String get browseDesktopSourceUnsupported =>
      'The recommendation service doesn\'t support the desktop source';

  @override
  String get browseDynamicCursorStalled =>
      'Feed paging did not advance. Please try again.';

  @override
  String get browseDynamicFilterUnavailable =>
      'Feed can\'t be filtered by uploader right now';

  @override
  String get browseEditFolderTitle => 'Edit folder';

  @override
  String get browseEditInfo => 'Edit info';

  @override
  String get browseEmoticonHint =>
      'Pick one, then tap Send. Locked emoticons depend on account permissions.';

  @override
  String get browseEmoticonsLoadFailed =>
      'Failed to load emoticons. Please try again.';

  @override
  String get browseExpand => 'Expand';

  @override
  String get browseExpandAreas => 'Expand categories';

  @override
  String get browseExpandLiveInfo => 'Expand live info';

  @override
  String get browseExpandRoomDetails => 'Expand room details';

  @override
  String get browseExpandSearch => 'Expand search';

  @override
  String get browseFavorite => 'Favorite';

  @override
  String get browseFavoriteFilterUnavailable =>
      'Favorites can\'t be filtered right now';

  @override
  String get browseFavoriteFolder => 'Folder';

  @override
  String get browseFavoriteMissingId =>
      'This favorite has no video ID. Please refresh.';

  @override
  String get browseFavoriteSnapshotExpired =>
      'The favorites snapshot has expired. Refresh and try again.';

  @override
  String get browseFavoritesLoadTimeout =>
      'Loading favorites timed out. Please try again.';

  @override
  String get browseFavoritesNoPlayable =>
      'No playable videos on this favorites page';

  @override
  String get browseFavoritesVideoGone =>
      'This video is no longer on this favorites page. Refresh and try again.';

  @override
  String get browseFeaturedLoadFailed =>
      'Failed to load Featured. Please try again.';

  @override
  String get browseFeaturedNoMatch => 'No matching videos in this batch';

  @override
  String get browseFeaturedUnavailable =>
      'The Popular Featured service is unavailable';

  @override
  String get browseFeedbackLimit =>
      'The feedback limit for this session has been reached';

  @override
  String get browseFeedbackReasonRequired =>
      'Choose a feedback reason for this video';

  @override
  String get browseFeedbackTooMany =>
      'Too many feedback actions. Please try again later.';

  @override
  String get browseFeedbackUnavailable =>
      'Recommendation feedback can\'t be submitted right now';

  @override
  String get browseFeedbackUncertain =>
      'Couldn\'t confirm the feedback result. You can retry manually.';

  @override
  String get browseFeedbackUnsupported =>
      'Feedback isn\'t supported for this recommendation. Refresh and try again.';

  @override
  String get browseFolderActionFailed =>
      'Folder action failed. Please try again.';

  @override
  String get browseFolderDeleteFailed =>
      'Failed to delete the folder. Please try again.';

  @override
  String get browseFolderDeleteUncertain =>
      'Couldn\'t confirm the folder deletion. Refresh the list to check.';

  @override
  String get browseFolderDeleted => 'Folder deleted';

  @override
  String get browseFolderName => 'Folder name';

  @override
  String get browseFolderNameRequired => 'Enter a folder name';

  @override
  String get browseFolderSaveUncertain =>
      'Couldn\'t confirm the save result. Reload the server info first.';

  @override
  String get browseFolderServerInfoLoaded =>
      'Server info loaded. Review it before saving.';

  @override
  String get browseFolderUpdated => 'Folder updated';

  @override
  String get browseFollowAnime => 'Follow anime';

  @override
  String get browseFollowDrama => 'Follow series';

  @override
  String get browseHistoryActionUncertain =>
      'Couldn\'t confirm the result. Refresh the history to check.';

  @override
  String get browseHistoryActions => 'History actions';

  @override
  String get browseHistoryCursorStalled =>
      'History paging did not advance. Refresh and try again.';

  @override
  String get browseHistoryEmptyAll => 'No cloud watch history yet';

  @override
  String browseHistoryEmptyCategory(String category) {
    return 'No $category watch history yet';
  }

  @override
  String get browseHistoryLimitReached =>
      'Showing 500 records. Try another keyword to keep searching.';

  @override
  String get browseHistoryLoadFailed => 'Failed to load history';

  @override
  String get browseHistoryLoginRequired =>
      'Sign in to view your cloud watch history';

  @override
  String get browseHistoryMissingId =>
      'This record has no history ID. Refresh and try again.';

  @override
  String get browseHistoryNoNewRecords =>
      'No new records across several pages. Retry to keep loading.';

  @override
  String get browseHistoryNoResults =>
      'No matching watch records. Try another keyword.';

  @override
  String get browseHistoryUnavailable => 'History actions are unavailable';

  @override
  String get browseIncludedInCollection => 'In collection';

  @override
  String get browseInvalidCinemaUrl => 'Invalid movie/series link';

  @override
  String get browseInvalidLiveUrl => 'Invalid live room link';

  @override
  String browseItemCount(String count) {
    return '$count items';
  }

  @override
  String get browseLastSeenHere => 'You left off here';

  @override
  String get browseLegacyLoginCleanupFailed =>
      'Couldn\'t clear the old sign-in info. Please sign in again.';

  @override
  String get browseLegacyLoginInvalid =>
      'The old sign-in info is invalid. Sign in again from the account menu.';

  @override
  String get browseLike => 'Like';

  @override
  String get browseLinkCopied => 'Link copied';

  @override
  String get browseLiveAuthFailed =>
      'Live Danmaku authentication failed. Refresh or sign in again.';

  @override
  String get browseLiveChatRefreshFailed =>
      'Chat history can\'t be updated right now';

  @override
  String get browseLiveConnectInterrupted =>
      'Live Danmaku connection interrupted';

  @override
  String get browseLiveConnectTimeout => 'Live Danmaku connection timed out';

  @override
  String get browseLiveDanmakuConnectFailed =>
      'Can\'t connect to live Danmaku right now. Please try again.';

  @override
  String get browseLiveDanmakuConnected => 'Live Danmaku connected';

  @override
  String get browseLiveDanmakuConnecting => 'Connecting to live Danmaku…';

  @override
  String get browseLiveDanmakuDisconnected => 'Live Danmaku disconnected';

  @override
  String get browseLiveDanmakuPaused => 'Live Danmaku paused';

  @override
  String get browseLiveDanmakuReconnecting => 'Reconnecting live Danmaku…';

  @override
  String get browseLiveEmoticons => 'Live emoticons';

  @override
  String get browseLiveHistoryPolling =>
      'Chat history · refreshes periodically';

  @override
  String get browseLiveHistoryReportFailed =>
      'Failed to report live watch history';

  @override
  String get browseLiveLimited =>
      'Live Danmaku requests are limited. Please try again later.';

  @override
  String get browseLiveNow => 'Live now';

  @override
  String get browseLiveNowDot => '● Live';

  @override
  String get browseLiveProtocolIncompatible =>
      'Live Danmaku data is not compatible. Please try again.';

  @override
  String get browseLiveRoomInvalid => 'Invalid live room ID';

  @override
  String get browseLiveRoomLoadFailed =>
      'The live room can\'t be loaded right now. Please try again.';

  @override
  String get browseLiveSendRejected =>
      'Sending was rejected. Check mute status, message length or emoticon permissions.';

  @override
  String get browseLiveSendUncertain =>
      'Couldn\'t confirm the send result. Check the chat before sending again.';

  @override
  String get browseLiveSuperChatRefreshFailed =>
      'Super Chats can\'t be updated right now';

  @override
  String get browseLoadMore => 'Load more';

  @override
  String get browseLoadMoreAuthors => 'Load more uploaders';

  @override
  String get browseLoadMoreFailed => 'Failed to load more';

  @override
  String get browseLoading => 'Loading';

  @override
  String get browseLoadingArticle => 'Loading article…';

  @override
  String get browseLoadingCollection => 'Loading collection…';

  @override
  String get browseLoadingLiveRoom => 'Loading live room…';

  @override
  String get browseLoadingRecentMessages => 'Loading recent messages…';

  @override
  String get browseLoadingSc => 'Loading SC…';

  @override
  String get browseLoginRequired => 'Please sign in first';

  @override
  String get browseLoginStateChanged =>
      'Sign-in status changed. Close and reopen this.';

  @override
  String get browseMoreActions => 'More actions';

  @override
  String get browseMoreContentLoadFailed => 'Failed to load more content';

  @override
  String get browseMoreHistoryLoadFailed => 'Failed to load more history';

  @override
  String get browseNoChatMessages => 'No chat messages';

  @override
  String get browseNoFeedbackReasons =>
      'No feedback reasons are available for this recommendation';

  @override
  String get browseNoLiveEmoticons => 'No emoticons available in this room';

  @override
  String get browseNoMatchingFavorites => 'No matching favorite videos found';

  @override
  String get browseNoNewContentRetry =>
      'No new content across several pages. Retry to keep loading.';

  @override
  String get browseNoNewVideosRetry =>
      'No new videos across several pages. Retry to keep loading.';

  @override
  String get browseNoSc => 'No SC';

  @override
  String get browseNoUpdates => 'No updates';

  @override
  String get browseNoVideosHere => 'No videos here yet';

  @override
  String get browseNotInterested => 'Not interested';

  @override
  String get browseNotLive => 'Not live';

  @override
  String get browseNotLiveDot => '● Not live';

  @override
  String get browseNotUnlockedYet => 'Not unlocked yet';

  @override
  String get browseNothingHere => 'Nothing here yet';

  @override
  String get browseOnlyDeleteOwnFolder =>
      'You can only delete folders you created';

  @override
  String get browseOnlyEditOwnFolder => 'You can only edit folders you created';

  @override
  String get browseOnlyOperateOwnFolder =>
      'You can only manage folders you created';

  @override
  String get browseOpenExternal => 'Open externally ↗';

  @override
  String get browseOpenInBrowser => 'Open in browser';

  @override
  String get browsePgcBusy =>
      'Too many detail requests. Please try again later.';

  @override
  String browsePgcCollapseInfo(String kind) {
    return 'Collapse $kind info';
  }

  @override
  String get browsePgcCopyLink => 'Copy playback link';

  @override
  String get browsePgcCourseBusy =>
      'Too many course detail requests. Please try again later.';

  @override
  String get browsePgcCourseCatalog => 'Course Contents';

  @override
  String get browsePgcCourseHistoryFailed =>
      'Couldn\'t read learning history. Starting from the first playable lesson.';

  @override
  String get browsePgcCourseLoadFailed =>
      'Course details can\'t be loaded right now. Please try again.';

  @override
  String browsePgcDanmakuCount(String count) {
    return '$count Danmaku';
  }

  @override
  String get browsePgcDanmakuHint =>
      'Send a friendly Danmaku to mark the moment';

  @override
  String browsePgcDetailUnavailable(String kind) {
    return 'The $kind details can\'t be loaded right now';
  }

  @override
  String get browsePgcDownloadEpisodes => 'Download episodes';

  @override
  String get browsePgcEpisodes => 'Episodes';

  @override
  String browsePgcExpandInfo(String kind) {
    return 'Expand $kind info';
  }

  @override
  String browsePgcFollowCount(String count) {
    return '$count following';
  }

  @override
  String get browsePgcFollowFailed =>
      'Follow action failed. Please try again later.';

  @override
  String get browsePgcFollowLogin => 'Sign in before following anime';

  @override
  String get browsePgcFollowLoginDrama => 'Sign in before following series';

  @override
  String get browsePgcFollowUncertain =>
      'Couldn\'t confirm the follow result. Refresh the status before trying again.';

  @override
  String get browsePgcFollowedAnime => 'Following';

  @override
  String get browsePgcFollowedDrama => 'Following';

  @override
  String get browsePgcHistoryFailed =>
      'Couldn\'t read watch history. Starting from the first episode.';

  @override
  String browsePgcInstructor(String name) {
    return 'Instructor · $name';
  }

  @override
  String get browsePgcKindCourse => 'course';

  @override
  String get browsePgcKindFilm => 'title';

  @override
  String get browsePgcLessonNotFound => 'The specified lesson was not found';

  @override
  String get browsePgcLessons => 'Lessons';

  @override
  String get browsePgcLoadFailed =>
      'Details can\'t be loaded right now. Please try again.';

  @override
  String browsePgcLoadingDetail(String kind) {
    return 'Loading $kind details…';
  }

  @override
  String get browsePgcMissingCourseId => 'Missing course or lesson ID';

  @override
  String get browsePgcMissingSeasonId => 'Missing series or title ID';

  @override
  String browsePgcMoreActions(String kind) {
    return 'More $kind actions';
  }

  @override
  String get browsePgcNoEpisodes => 'No episodes yet';

  @override
  String get browsePgcNoLessons => 'No lessons yet';

  @override
  String get browsePgcNoLessonsInCourse => 'This course has no lessons yet';

  @override
  String get browsePgcNoSelectableEpisodes =>
      'This title has no selectable episodes yet';

  @override
  String get browsePgcNoSynopsis => 'No synopsis';

  @override
  String browsePgcRating(String score) {
    return '$score pts';
  }

  @override
  String browsePgcRefreshDetail(String kind) {
    return 'Refresh $kind details';
  }

  @override
  String get browsePgcRefreshFollowAnime => 'Refresh follow status';

  @override
  String get browsePgcRefreshFollowDrama => 'Refresh follow status';

  @override
  String get browsePgcSendUncertain =>
      'Couldn\'t confirm the send result. Check before sending again. It was not retried automatically.';

  @override
  String browsePgcSeriesTitle(String title) {
    return '$title series';
  }

  @override
  String get browsePgcSignInPurchased => 'Sign in with the purchasing account';

  @override
  String get browsePgcSignInToFollowAnime => 'Sign in to follow';

  @override
  String get browsePgcSignInToFollowDrama => 'Sign in to follow';

  @override
  String get browsePgcSynopsis => 'Synopsis';

  @override
  String get browsePgcUnfollowAnime => 'Unfollow';

  @override
  String get browsePgcUnfollowDrama => 'Unfollow';

  @override
  String get browsePgcVerifyToResume =>
      'Verify the previous Danmaku result to resume sending';

  @override
  String get browsePgcVipColorDanmaku =>
      'Color Danmaku requires an active premium membership';

  @override
  String get browsePlayAll => 'Play all';

  @override
  String browsePlays(String count) {
    return '$count plays';
  }

  @override
  String get browsePopularLoadFailed => 'Failed to load Popular content';

  @override
  String browsePopularity(String value) {
    return 'Popularity $value';
  }

  @override
  String get browsePrivate => 'Private';

  @override
  String get browsePrivateFolder => 'Private folder';

  @override
  String get browseProcessing => 'Processing';

  @override
  String get browsePublic => 'Public';

  @override
  String get browsePublicVisible => 'Public, visible to everyone';

  @override
  String get browsePublishTimeRateLimited => 'Too many publish-time requests';

  @override
  String get browseRankingUnavailable => 'The rankings service is unavailable';

  @override
  String browseReadsCount(String count) {
    return '$count reads';
  }

  @override
  String get browseRecentUpdates => 'Recently updated';

  @override
  String get browseRecommendationTypeUnsupported =>
      'This recommendation type can\'t be opened yet';

  @override
  String get browseReconnectDanmaku => 'Reconnect Danmaku';

  @override
  String get browseRecordDeleted => 'Watch record deleted';

  @override
  String get browseRefresh => 'Refresh';

  @override
  String get browseRefreshAuthors => 'Refresh uploader list';

  @override
  String get browseRefreshCloudHistory => 'Refresh cloud watch history';

  @override
  String get browseRefreshLikeState => 'Refresh like status';

  @override
  String get browseRefreshMessages => 'Refresh messages';

  @override
  String get browseRefreshSc => 'Refresh SC';

  @override
  String get browseRefreshStatus => 'Refresh status';

  @override
  String get browseRefreshVideos => 'Refresh videos';

  @override
  String get browseReload => 'Reload';

  @override
  String get browseRelogForFeedback =>
      'Sign in again from the account menu before giving App recommendation feedback';

  @override
  String get browseRemoveLimit =>
      'The removal limit for this session has been reached';

  @override
  String get browseRemovedFromWatchLater => 'Removed from Watch Later';

  @override
  String get browseRequestCancelled => 'Request cancelled';

  @override
  String get browseRetry => 'Retry';

  @override
  String browseRoomId(String id) {
    return 'Room $id';
  }

  @override
  String get browseSave => 'Save';

  @override
  String get browseSaving => 'Saving…';

  @override
  String browseScTotal(String count) {
    return '$count SC in total';
  }

  @override
  String get browseSearchHistory => 'Search watch history';

  @override
  String browseSecondsLeft(String seconds) {
    return '${seconds}s left';
  }

  @override
  String get browseSectionAnimeIndex => 'Anime Index';

  @override
  String get browseSectionDefaultFolder => 'Default Folder';

  @override
  String get browseSectionDocumentary => 'Documentaries';

  @override
  String get browseSectionGuochuangIndex => 'Chinese Animation Index';

  @override
  String get browseSectionImageText => 'Posts';

  @override
  String get browseSectionLatestVideos => 'Latest Videos';

  @override
  String get browseSectionMovies => 'Movies';

  @override
  String get browseSectionMyAnime => 'My Anime';

  @override
  String get browseSectionMyDrama => 'My Series';

  @override
  String get browseSectionMyFolders => 'My Folders';

  @override
  String get browseSectionPopularAll => 'Trending';

  @override
  String get browseSectionPrecious => 'Must-Watch';

  @override
  String get browseSectionSchedule => 'Schedule';

  @override
  String get browseSectionSubscriptions => 'Collections & Subscriptions';

  @override
  String get browseSectionTv => 'TV Series';

  @override
  String get browseSectionUnfinished => 'Unfinished';

  @override
  String get browseSectionVariety => 'Variety';

  @override
  String get browseSectionVideo => 'Video';

  @override
  String get browseSectionWeekly => 'Weekly Picks';

  @override
  String get browseSend => 'Send';

  @override
  String get browseSendFriendlyDanmaku => 'Send a friendly Danmaku';

  @override
  String get browseSending => 'Sending';

  @override
  String get browseShare => 'Share';

  @override
  String get browseShareToMessages => 'Share to messages';

  @override
  String browseShowingEntries(String count) {
    return 'Showing $count items. Refresh to reload.';
  }

  @override
  String get browseSignInAccount => 'Sign in';

  @override
  String get browseSignInToGiveFeedback =>
      'Sign in before giving recommendation feedback';

  @override
  String get browseSignInToSendDanmaku => 'Sign in to send Danmaku';

  @override
  String browseSignInToView(String name) {
    return 'Sign in to view $name';
  }

  @override
  String browseSplitRatio(String percent, String rest) {
    return 'Article $percent% · Comments $rest%';
  }

  @override
  String get browseSplitSaveFailed =>
      'Failed to save the split ratio. Please try again.';

  @override
  String get browseStreamerInvalid => 'Invalid streamer account';

  @override
  String get browseStreamerOffline => 'The streamer isn\'t live yet';

  @override
  String browseSuperChatSemantics(String name, String price) {
    return '$name, Super Chat $price yuan';
  }

  @override
  String get browseSwitchToAscending => 'Switch to ascending order';

  @override
  String get browseSwitchToDescending => 'Switch to descending order';

  @override
  String get browseSwitchToGrid => 'Switch to grid';

  @override
  String get browseSwitchToList => 'Switch to list';

  @override
  String get browseUndoUncertain =>
      'Couldn\'t confirm the undo result. You can retry manually.';

  @override
  String get browseUnfavorite => 'Remove from favorites';

  @override
  String browseUnfavoriteConfirm(String title) {
    return 'Remove “$title” from this folder?';
  }

  @override
  String get browseUnfavoriteFailed =>
      'Failed to remove from favorites. Please try again.';

  @override
  String get browseUnfavoriteUnavailable =>
      'Removing from favorites isn\'t available right now';

  @override
  String get browseUnfavoriteUncertain =>
      'Couldn\'t confirm the removal from favorites. Refresh the list to check.';

  @override
  String get browseUnfavorited => 'Removed from favorites';

  @override
  String get browseUnlike => 'Unlike';

  @override
  String get browseUnsubscribe => 'Unsubscribe';

  @override
  String browseUnsubscribeConfirm(String title) {
    return 'Unsubscribe from “$title”?';
  }

  @override
  String get browseUnsubscribeUnavailable =>
      'Unsubscribing isn\'t available right now';

  @override
  String get browseUnsubscribeUncertain =>
      'Couldn\'t confirm unsubscribing. Refresh the list to check.';

  @override
  String get browseUnsubscribed => 'Unsubscribed';

  @override
  String get browseUnsubscribing => 'Unsubscribing';

  @override
  String get browseVerified => 'Verified';

  @override
  String get browseVideoLoadFailed =>
      'Failed to load videos. Please try again later.';

  @override
  String get browseVideoNotInFavoritesQueue =>
      'This video isn\'t in the folder\'s playlist. Refresh and try again.';

  @override
  String get browseVideoNotInList =>
      'This video is no longer in the list. Refresh and try again.';

  @override
  String get browseViewCollection => 'View collection';

  @override
  String browseViewImage(String index) {
    return 'View image $index';
  }

  @override
  String browseViewSuperChats(String count) {
    return 'View Super Chats, $count in total';
  }

  @override
  String get browseViewersNoData => 'No viewer count data';

  @override
  String get browseViewersUnknown => 'Viewers unknown';

  @override
  String browseViewersWatching(String value) {
    return '$value watching';
  }

  @override
  String browseViewersWatchingNow(String value) {
    return '$value watching now';
  }

  @override
  String get browseVisibleOnlyToMe => 'Only visible to you';

  @override
  String get browseWatchLaterMissingId =>
      'This Watch Later entry has no video ID. Please refresh.';

  @override
  String get browseWatchLaterRemoveUnavailable =>
      'Removing from Watch Later isn\'t available right now';

  @override
  String get browseWatchLaterRemoveUncertain =>
      'Couldn\'t confirm the removal. Refresh the Watch Later list to check.';

  @override
  String get browseWatchLaterUnrecognized =>
      'Can\'t identify the Watch Later video';

  @override
  String browseWatchedAt(String time) {
    return 'Watched $time';
  }

  @override
  String browseWatchedCount(String value) {
    return '$value watched';
  }

  @override
  String get browseWatchedNoData => 'No watched count data';

  @override
  String browseWordCount(String count) {
    return '$count words';
  }

  @override
  String get appName => 'BiliSail';

  @override
  String get playbackWindowTitle => 'BiliSail · Playback';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionExit => 'Exit';

  @override
  String get optionAutomatic => 'Automatic';

  @override
  String get navHome => 'Home';

  @override
  String get navFeatured => 'Featured';

  @override
  String get navDynamic => 'Feed';

  @override
  String get navLive => 'Live';

  @override
  String get navMine => 'Mine';

  @override
  String get navMessages => 'Messages';

  @override
  String get navDownloads => 'Downloads';

  @override
  String get navSettings => 'Settings';

  @override
  String get watchHistory => 'Watch History';

  @override
  String get channelRecommended => 'Recommended';

  @override
  String get channelPopular => 'Popular';

  @override
  String get channelDynamic => 'Feed';

  @override
  String get channelVideoDynamic => 'Video Feed';

  @override
  String get channelLive => 'Live';

  @override
  String get channelBangumi => 'Anime';

  @override
  String get channelGuochuang => 'Chinese Animation';

  @override
  String get channelCinema => 'Cinema';

  @override
  String get channelCategories => 'Categories';

  @override
  String get channelRanking => 'Rankings';

  @override
  String get channelWatchLater => 'Watch Later';

  @override
  String get channelFavorites => 'My Favorites';

  @override
  String get liveSectionRecommended => 'Recommended Live';

  @override
  String get liveSectionFollowing => 'Following';

  @override
  String get liveSectionHistory => 'Watch History';

  @override
  String get tabBrowse => 'Browse';

  @override
  String get tabSearch => 'Search';

  @override
  String tabSearchQuery(String query) {
    return 'Search: $query';
  }

  @override
  String get tabMessages => 'My Messages';

  @override
  String get tabOffline => 'Offline Playback';

  @override
  String tabCourse(String id) {
    return 'Course · $id';
  }

  @override
  String tabPgc(String id) {
    return 'Movies & Series · $id';
  }

  @override
  String tabLiveRoom(String id) {
    return 'Live · $id';
  }

  @override
  String tabProfile(String id) {
    return 'User Profile · $id';
  }

  @override
  String tabTopic(String id) {
    return 'Topic · $id';
  }

  @override
  String tabArticle(String id) {
    return 'Article · $id';
  }

  @override
  String tabArticleCollection(String id) {
    return 'Article Collection · $id';
  }

  @override
  String get tabDynamicDetail => 'Post Details';

  @override
  String tabBrowsePrefixed(String title) {
    return 'Browse · $title';
  }

  @override
  String tabClose(String title) {
    return 'Close $title';
  }

  @override
  String get tabMute => 'Mute tab';

  @override
  String get tabUnmute => 'Unmute tab';

  @override
  String get tabNew => 'New tab';

  @override
  String tabLimitReached(int count) {
    return 'You can open up to $count tabs. Close an unused tab first.';
  }

  @override
  String get exitTitle => 'Exit BiliSail?';

  @override
  String get exitMessage => 'Are you sure you want to exit the app?';

  @override
  String get playbackWindowFailed =>
      'Couldn\'t open the separate playback window. The current playback page was kept. Try again or switch the navigation mode.';

  @override
  String get backToPlayback => 'Back to playback';

  @override
  String get backToPreviousVideo => 'Back to previous video';

  @override
  String get closePlayback => 'Close playback';

  @override
  String get goToPlayerPage => 'Go to player page';

  @override
  String get backToPreviousPage => 'Back to previous page';

  @override
  String get goToHome => 'Go to home';

  @override
  String get sidebarExpand => 'Expand sidebar';

  @override
  String get sidebarCollapse => 'Collapse sidebar';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsResetDefaults => 'Restore Defaults';

  @override
  String get settingsResetMessage =>
      'All app settings, including shortcuts, will be restored to this platform\'s defaults and saved immediately. Your account, watch history and downloads are not affected.';

  @override
  String get settingsResetConfirm => 'Restore';

  @override
  String get settingsResetDone => 'Restored this platform\'s default settings';

  @override
  String get settingsResetFailed =>
      'Couldn\'t restore default settings. Please try again.';

  @override
  String get settingsSaveFailed => 'Couldn\'t save settings. Please try again.';

  @override
  String get settingsLoadFailed => 'Couldn\'t load settings';

  @override
  String get settingsCategoryAppearance => 'Appearance';

  @override
  String get settingsCategoryCache => 'Cache';

  @override
  String get settingsCategoryRecommendation => 'Recommendations';

  @override
  String get settingsCategoryShortcuts => 'Shortcuts';

  @override
  String get settingsCategoryPlayback => 'Playback';

  @override
  String get settingsCategoryDanmaku => 'Danmaku';

  @override
  String get settingsCategorySubtitles => 'Subtitles';

  @override
  String get settingsCategorySponsorBlock => 'SponsorBlock';

  @override
  String get settingsCategoryAbout => 'About';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSystem => 'System Default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageHint =>
      'System Default follows your device language. English is used when the device language isn\'t supported.';

  @override
  String get appearanceSection => 'Appearance';

  @override
  String get orientationTitle => 'App Orientation';

  @override
  String get orientationPortrait => 'Portrait';

  @override
  String get orientationLandscape => 'Landscape';

  @override
  String get orientationHint =>
      'Automatic keeps portrait for browsing on narrow mobile devices and adapts to the system orientation or window size elsewhere. Portrait or Landscape locks ordinary pages. Fullscreen playback always follows the video orientation.';

  @override
  String get navModeTitle => 'Page Navigation Mode';

  @override
  String get navModeSingle => 'Single tab';

  @override
  String get navModeDual => 'Dual tabs';

  @override
  String get navModeMultiple => 'Multiple tabs';

  @override
  String get predictiveBackTitle => 'Predictive Back Animation';

  @override
  String get predictiveBackDescription =>
      'Preview the previous page during the back gesture. Only applies to the bottom bar layout; back navigation still works when turned off.';

  @override
  String get closeTabTitle => 'Close Tabs (multi-select)';

  @override
  String get closeTabMiddleClick => 'Middle click';

  @override
  String get closeTabRightClick => 'Right click';

  @override
  String get closeTabDoubleClick => 'Double click';

  @override
  String get closeTabHint =>
      'Click a tab at the top with the selected method to close it. Pinned tabs can\'t be closed.';

  @override
  String get navModeHint =>
      'Android and iOS default to a single tab; other platforms default to dual tabs. A single tab goes back in visit order and keeps its state when returning to the player. On Windows and macOS, dual tabs use a separate playback window; on Android and iOS they switch between browsing and playback inside the app. Multiple tabs can keep several pages open. Switching modes keeps open pages. On macOS, restart the app after switching to dual tabs.';

  @override
  String get navBarModeTitle => 'Navigation Bar Mode';

  @override
  String get navBarModeBottom => 'Bottom bar';

  @override
  String get navBarModeSidebar => 'Sidebar';

  @override
  String get navBarModeHint =>
      'Automatic switches between the bottom bar and the sidebar based on window width. You can also pin either one.';

  @override
  String get featuredEntryTitle => 'Show Featured Entry';

  @override
  String get featuredEntryDescription =>
      'Show the Featured entry in the bottom bar and the sidebar.';

  @override
  String get sidebarStyleTitle => 'Sidebar Style';

  @override
  String get sidebarStyleAuto => 'Follow window width';

  @override
  String get sidebarStyleExpanded => 'Full sidebar';

  @override
  String get sidebarStyleCompact => 'Icon above label';

  @override
  String get sidebarStyleHint =>
      'Following the window width expands the sidebar at the thresholds below. Use the top-left button to collapse or expand it. On landscape mobile screens the expand button only appears while the sidebar is collapsed.';

  @override
  String get coverRatioHomeTitle => 'Home Card Cover Ratio';

  @override
  String get coverRatioHomeDescription =>
      'Applies to video and live cards in the home tabs, live and search results.';

  @override
  String get coverRatioDynamicTitle => 'Feed Card Cover Ratio';

  @override
  String get coverRatioDynamicDescription =>
      'Applies to the video card grid in Video Feed.';

  @override
  String get coverRatioMineTitle => 'Mine Card Cover Ratio';

  @override
  String get coverRatioMineDescription =>
      'Applies to Watch Later, My Favorites, Watch History, and videos in favorite folders on profile and uploader pages.';

  @override
  String get playbackSidebarWidthTitle => 'Playback Page Sidebar Width';

  @override
  String get playbackSidebarWidthUnit => ' logical px';

  @override
  String get splitLayoutHint =>
      'Shared by the side-by-side layouts of videos, movies and series, live streams and courses. Defaults to 380. On narrow windows space is reserved for the player.';

  @override
  String get splitVideoTitle => 'Video Page Split Layout';

  @override
  String get splitPgcTitle => 'Series Page Split Layout';

  @override
  String get splitCourseTitle => 'Course Page Split Layout';

  @override
  String get splitLiveTitle => 'Live Page Split Layout';

  @override
  String get splitInfoRight => 'Info on the right';

  @override
  String get splitInfoBelow => 'Info below';

  @override
  String get splitAutoHint =>
      'In the side-by-side layout, Automatic moves the info below the picture when there is enough blank space above and below it.';

  @override
  String get defaultFeedTabTitle => 'Default Feed Tab';

  @override
  String get defaultFeedTabHint =>
      'The selected tab opens the first time you enter the feed page. Manual switches are kept for this session. Changes apply the next time you enter the feed page.';

  @override
  String get themeTitle => 'App Theme';

  @override
  String get themeSystem => 'Follow system';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get interfaceScaleTitle => 'Interface Scale';

  @override
  String get interfaceScaleHint =>
      'Automatic follows the desktop or system scale. A manual scale is relative to the platform\'s original interface size.';

  @override
  String get fontTitle => 'Interface Font';

  @override
  String get fontDouyinSans => 'Douyin Sans';

  @override
  String get fontSystemDefault => 'System default';

  @override
  String get fontPreview => 'Font preview: Bilibili BiliSail · Aa 0123456789';

  @override
  String get scrollAnimationTitle => 'Scroll Animation';

  @override
  String get scrollAnimationSpring => 'Classic spring';

  @override
  String get scrollAnimationChromium => 'Chromium smooth';

  @override
  String get scrollAnimationMultiplatform => 'Multi-platform smooth';

  @override
  String get scrollAnimationHint =>
      'Used for the desktop mouse wheel. The current scroll position is kept when switching.';

  @override
  String get chromiumCurveTitle => 'Chromium Animation Type';

  @override
  String get multiplatformHint =>
      'smooth_scroll_multiplatform: base duration 380 ms and 2× distance. The multipliers below adjust on top of that.';

  @override
  String get scrollDistanceTitle => 'Scroll Distance Multiplier';

  @override
  String get scrollDurationTitle => 'Animation Duration Multiplier';

  @override
  String get scrollDurationHint =>
      'The default multiplier is 1.30; 1.00 is the original animation duration. Higher values give a gentler transition. Only affects the mouse wheel.';

  @override
  String get scrollResetParameters => 'Restore Default Scroll Parameters';

  @override
  String get wheelDampingTitle => 'Wheel Damping Ratio';

  @override
  String get wheelDampingHint =>
      'Used by the classic spring animation and applied when you release the slider. Defaults to 1.30. Below 1 is bouncier; above 1 settles more gently.';

  @override
  String get wheelDampingReset => 'Restore Default Damping Ratio';

  @override
  String get dynamicuiAccountChanged => 'Account changed. Please reopen.';

  @override
  String get dynamicuiActionFailedLater =>
      'Post action failed. Please try again later.';

  @override
  String get dynamicuiActionFailedRetry =>
      'Post action failed. Please try again.';

  @override
  String get dynamicuiActionUncertain =>
      'The result cannot be confirmed yet. Please verify before trying again. It was not retried automatically.';

  @override
  String get dynamicuiAddImage => 'Add image';

  @override
  String get dynamicuiAddOption => 'Add option';

  @override
  String get dynamicuiAddOptionImage => 'Add option image';

  @override
  String get dynamicuiAlreadyBlocked => 'This uploader is already blocked';

  @override
  String get dynamicuiArticleLinkCopied => 'Article link copied';

  @override
  String get dynamicuiBack => 'Back';

  @override
  String get dynamicuiBackToVerify => 'Go back to verify';

  @override
  String get dynamicuiBilibiliEmotes => 'Bilibili emotes';

  @override
  String dynamicuiBlockConfirm(String name) {
    return 'Block $name?';
  }

  @override
  String get dynamicuiBlockUploader => 'Block this uploader';

  @override
  String get dynamicuiBlockUploaderTitle => 'Block Uploader';

  @override
  String get dynamicuiCannotEditAccount => 'This account cannot edit this post';

  @override
  String get dynamicuiCannotOpenLink =>
      'Unable to open the link. Please try again later.';

  @override
  String get dynamicuiChangeOptionImage => 'Change option image';

  @override
  String get dynamicuiCheckPublicVisibility => 'Check public visibility';

  @override
  String get dynamicuiChoiceCount => 'Number of choices';

  @override
  String get dynamicuiChooseDateTime => 'Choose date and time';

  @override
  String get dynamicuiChooseTopic => 'Choose topic';

  @override
  String get dynamicuiClearDraft => 'Clear draft';

  @override
  String get dynamicuiClearSearch => 'Clear search';

  @override
  String get dynamicuiClose => 'Close';

  @override
  String get dynamicuiCloseEdit => 'Close editor';

  @override
  String get dynamicuiCloseKeepDraft => 'Close and keep draft';

  @override
  String get dynamicuiClosePoll => 'Close poll';

  @override
  String get dynamicuiCollapse => 'Collapse';

  @override
  String get dynamicuiCommentPermission => 'Comment permission';

  @override
  String get dynamicuiCommentsClosed => 'Comments closed';

  @override
  String get dynamicuiCommentsClosedPost => 'Comments are closed for this post';

  @override
  String get dynamicuiCommentsUnsupported =>
      'Comments are not supported for this post yet. Please view it on the official page.';

  @override
  String get dynamicuiComposerImageLimit =>
      'Up to 18 images, each no larger than 10 MB';

  @override
  String get dynamicuiComposerPublishFailed =>
      'Publishing failed. Your draft was kept. Please try again later.';

  @override
  String get dynamicuiComposerTimeInvalid =>
      'Check the scheduled time (6 minutes to 7 days), poll deadline, and reservation time. Attachment times must be later than the publish time.';

  @override
  String get dynamicuiComposerUncertain =>
      'The result of creating the post or its attachments cannot be confirmed yet. Check your own posts, polls, and reservations, and continue only after confirming nothing was created.';

  @override
  String get dynamicuiConfirm => 'OK';

  @override
  String get dynamicuiConfirmNotPublished => 'Confirm not published';

  @override
  String get dynamicuiConfirmNotSentRetry => 'Confirm not sent and retry';

  @override
  String get dynamicuiConfirmPublishBody =>
      'Check your own posts, polls, and live reservations first, and continue only after confirming nothing was created, to avoid duplicates.';

  @override
  String get dynamicuiConfirmPublishResult => 'Confirm publish result';

  @override
  String get dynamicuiCopied => 'Copied';

  @override
  String get dynamicuiCopyArticleLink => 'Copy article link';

  @override
  String get dynamicuiCopyFailed => 'Copy failed. Please try again.';

  @override
  String get dynamicuiCopyFailedLater => 'Copy failed. Please try again later.';

  @override
  String get dynamicuiCopyPostLink => 'Copy post link';

  @override
  String get dynamicuiCopyPostText => 'Copy post text';

  @override
  String get dynamicuiCrop => 'Crop';

  @override
  String get dynamicuiCropApply => 'Apply crop';

  @override
  String get dynamicuiCropCancel => 'Cancel crop';

  @override
  String get dynamicuiCropFailed =>
      'Unable to crop this image. The original was kept.';

  @override
  String get dynamicuiCropHint => 'Drag to select the area to keep';

  @override
  String get dynamicuiCropTooLarge =>
      'The cropped image exceeds 10 MB. Please select a smaller area.';

  @override
  String get dynamicuiDeleteConfirm =>
      'Delete this post? This cannot be undone.';

  @override
  String dynamicuiDeleteOption(int index) {
    return 'Delete option $index';
  }

  @override
  String get dynamicuiDeletePost => 'Delete post';

  @override
  String get dynamicuiDescriptionOptional => 'Description (optional)';

  @override
  String get dynamicuiDetailInvalidAddress => 'Invalid post address';

  @override
  String get dynamicuiDetailLoadFailed =>
      'Failed to load the post. Please try again later.';

  @override
  String get dynamicuiDetailLoading => 'Loading post…';

  @override
  String get dynamicuiEditPost => 'Edit post';

  @override
  String get dynamicuiEditSaved => 'Post changes saved';

  @override
  String get dynamicuiEditUnavailable =>
      'The editing service is temporarily unavailable';

  @override
  String get dynamicuiEditUnsupported =>
      'This post contains content that cannot be edited here yet. Please use the official app to edit it.';

  @override
  String get dynamicuiEmotesEmpty => 'No emotes available';

  @override
  String get dynamicuiEmotesLoadFailed =>
      'Failed to load emotes. Please try again.';

  @override
  String get dynamicuiExpandFull => 'Show more';

  @override
  String get dynamicuiGuardLive => 'Captain-only live stream';

  @override
  String get dynamicuiHour => 'Hour';

  @override
  String get dynamicuiIdentityMismatch => 'Post identity does not match';

  @override
  String dynamicuiImageCountHint(int count) {
    return '$count/18 images · Tap to preview or crop';
  }

  @override
  String get dynamicuiImagePoll => 'Image poll';

  @override
  String get dynamicuiImagePreview => 'Image preview';

  @override
  String get dynamicuiImagePreviewFailed => 'Unable to preview the image';

  @override
  String get dynamicuiImageReadFailed =>
      'Unable to read the image. Please choose again.';

  @override
  String get dynamicuiImageReadFailedShort => 'Unable to read the image';

  @override
  String get dynamicuiInsertEmoji => 'Insert emote';

  @override
  String get dynamicuiInteractionSettings => 'Interaction settings';

  @override
  String get dynamicuiKeptLiveReservation =>
      'The original live reservation is kept';

  @override
  String get dynamicuiKindArticle => 'Article';

  @override
  String get dynamicuiKindCommon => 'Related content';

  @override
  String get dynamicuiKindCourse => 'Course';

  @override
  String get dynamicuiKindGoods => 'Merchandise';

  @override
  String get dynamicuiKindLottery => 'Giveaway';

  @override
  String get dynamicuiKindMatch => 'Match';

  @override
  String get dynamicuiKindMedialist => 'Favorites list';

  @override
  String get dynamicuiKindMusic => 'Music';

  @override
  String get dynamicuiKindPgc => 'Film & TV';

  @override
  String get dynamicuiKindReservation => 'Reservation';

  @override
  String get dynamicuiKindSeason => 'Collection';

  @override
  String get dynamicuiKindUgc => 'Related video';

  @override
  String get dynamicuiKindUnknown => 'More content';

  @override
  String get dynamicuiLikePost => 'Like post';

  @override
  String get dynamicuiLikeUncertainRefresh =>
      'Like result unconfirmed. Refresh status';

  @override
  String get dynamicuiLiveReservation => 'Live reservation';

  @override
  String dynamicuiLiveStartTime(String time) {
    return 'Start time $time';
  }

  @override
  String get dynamicuiLoadFailedRetry => 'Failed to load. Retry';

  @override
  String dynamicuiLocalTime(String time) {
    return 'Local time $time';
  }

  @override
  String get dynamicuiLocksNotice =>
      'Some action results need to be verified, and duplicate submissions are blocked. Refresh the post and check what has been published first.';

  @override
  String get dynamicuiLoginRequired => 'Please sign in first';

  @override
  String get dynamicuiLoginToBlock => 'Please sign in before blocking';

  @override
  String get dynamicuiLoginToPublish => 'Please sign in before posting';

  @override
  String get dynamicuiLoginToReport => 'Please sign in before reporting';

  @override
  String get dynamicuiLoginToRepost => 'Sign in to repost';

  @override
  String get dynamicuiManagementUnavailable =>
      'The post management service is temporarily unavailable';

  @override
  String get dynamicuiManagementUncertain =>
      'The result is unconfirmed. Please verify before trying again. It was not retried automatically.';

  @override
  String get dynamicuiManageTempBlocks => 'Manage temporary blocks';

  @override
  String get dynamicuiMentionUser => '@User';

  @override
  String get dynamicuiMinute => 'Minute';

  @override
  String get dynamicuiMorePostActions => 'More post actions';

  @override
  String get dynamicuiMoreRepostsHint =>
      'View more reposted content in the original post';

  @override
  String get dynamicuiMoveEarlier => 'Move earlier';

  @override
  String get dynamicuiMoveLater => 'Move later';

  @override
  String get dynamicuiNoTempBlockedUploaders =>
      'No temporarily blocked uploaders';

  @override
  String dynamicuiOptionLabel(int index) {
    return 'Option $index';
  }

  @override
  String get dynamicuiOriginalUnavailable =>
      'The original post is no longer available';

  @override
  String get dynamicuiPinned => 'Pinned';

  @override
  String get dynamicuiPinPost => 'Pin post';

  @override
  String get dynamicuiPinUpdated => 'Pin setting updated';

  @override
  String get dynamicuiPoll => 'Poll';

  @override
  String get dynamicuiPollAnonymous => 'Anonymous vote';

  @override
  String dynamicuiPollAttachment(String title) {
    return 'Poll: $title';
  }

  @override
  String dynamicuiPollChoiceLimit(int count) {
    return 'Up to $count choices';
  }

  @override
  String get dynamicuiPollConfirmBody =>
      'No vote record was found after refreshing. Confirm that this vote did not go through before lifting the retry restriction.';

  @override
  String get dynamicuiPollConfirmNotVoted => 'Confirm not voted';

  @override
  String get dynamicuiPollConfirmNotVotedChecked =>
      'Verified, confirm not voted';

  @override
  String get dynamicuiPollConfirmTitle => 'Confirm vote result';

  @override
  String dynamicuiPollDeadline(String time) {
    return 'Deadline $time';
  }

  @override
  String get dynamicuiPollDetail => 'Poll details';

  @override
  String get dynamicuiPollEnded => 'Ended';

  @override
  String dynamicuiPollEndsAt(String time) {
    return 'Ends $time';
  }

  @override
  String get dynamicuiPollFailed =>
      'Failed to load or submit the poll. Please try again later.';

  @override
  String get dynamicuiPollFolloweeVotes => 'Votes from people you follow';

  @override
  String get dynamicuiPollInvalid =>
      'Enter a title and 2 to 20 complete options. The deadline must be within the next 90 days.';

  @override
  String get dynamicuiPollKeepChecking => 'Keep checking';

  @override
  String get dynamicuiPollLoginToVote => 'Sign in to vote';

  @override
  String dynamicuiPollMaxChoices(int count) {
    return 'Select up to $count';
  }

  @override
  String get dynamicuiPollMismatch => 'Poll information does not match';

  @override
  String dynamicuiPollParticipants(int count) {
    return '$count participants';
  }

  @override
  String get dynamicuiPollRefresh => 'Refresh poll';

  @override
  String get dynamicuiPollSave => 'Save poll';

  @override
  String get dynamicuiPollShowRatio => 'Show percentages';

  @override
  String get dynamicuiPollSingleChoice => 'Single choice';

  @override
  String get dynamicuiPollSuccess => 'Vote submitted';

  @override
  String get dynamicuiPollTitleLabel => 'Poll title';

  @override
  String get dynamicuiPollUnavailable =>
      'The poll service is temporarily unavailable';

  @override
  String get dynamicuiPollUncertain =>
      'The vote result cannot be confirmed yet. Please refresh and verify before trying again.';

  @override
  String get dynamicuiPollVoted => 'Voted';

  @override
  String dynamicuiPollVotes(int count, String percent) {
    return '$count votes · $percent%';
  }

  @override
  String get dynamicuiPollVoting => 'Voting…';

  @override
  String get dynamicuiPostActions => 'Post actions';

  @override
  String get dynamicuiPostDeleted => 'Post deleted';

  @override
  String get dynamicuiPostImageSaved => 'Post image saved';

  @override
  String get dynamicuiPostImageSaveFailed =>
      'Unable to save the post image. Please try again later or copy the post link.';

  @override
  String get dynamicuiPostLinkCopied => 'Post link copied';

  @override
  String get dynamicuiPostReasonAbuse => 'Personal attack';

  @override
  String get dynamicuiPostReasonFalseInfo => 'False information';

  @override
  String get dynamicuiPostReasonFlameWar => 'Inciting conflict';

  @override
  String get dynamicuiPostReasonIllegal => 'Illegal content';

  @override
  String get dynamicuiPostReasonIllegalLink => 'Illegal external links';

  @override
  String get dynamicuiPostReasonOther => 'Other (please add details)';

  @override
  String get dynamicuiPostReasonPoliticalRumor => 'Political rumors';

  @override
  String get dynamicuiPostReasonSocialRumor => 'Rumors about social events';

  @override
  String get dynamicuiPostReasonSpam => 'Spam or ads';

  @override
  String get dynamicuiPostStateRefreshed => 'Post status refreshed';

  @override
  String get dynamicuiPostSubmitted => 'Post submitted';

  @override
  String get dynamicuiProcessing => 'Processing…';

  @override
  String get dynamicuiPublicNotVisible =>
      'Guests cannot read this post right now. This can also happen when it is visible only to you or under content review.';

  @override
  String get dynamicuiPublicVisibility => 'Public visibility';

  @override
  String get dynamicuiPublicVisible => 'Guests can read this post.';

  @override
  String get dynamicuiPublish => 'Post';

  @override
  String get dynamicuiPublishing => 'Publishing…';

  @override
  String get dynamicuiPublishingShort => 'Posting…';

  @override
  String get dynamicuiPublishPost => 'Create post';

  @override
  String get dynamicuiReadFullArticle => 'Read full article';

  @override
  String get dynamicuiReadingBlocklist => 'Reading block list status…';

  @override
  String get dynamicuiReasonAds => 'Ads';

  @override
  String get dynamicuiReasonOther => 'Other issue';

  @override
  String get dynamicuiReasonPorn => 'Pornography';

  @override
  String get dynamicuiRefreshPostState => 'Refresh post status';

  @override
  String get dynamicuiRefreshReservationState => 'Refresh reservation status';

  @override
  String get dynamicuiRefreshSettings => 'Refresh settings';

  @override
  String get dynamicuiRefreshStatus => 'Refresh status';

  @override
  String dynamicuiRemoveAttachment(String title) {
    return 'Remove $title';
  }

  @override
  String dynamicuiRemoveExistingImage(int index) {
    return 'Remove existing image $index';
  }

  @override
  String dynamicuiRemoveImage(int index) {
    return 'Remove image $index';
  }

  @override
  String dynamicuiReorderImage(int index) {
    return 'Reorder image $index';
  }

  @override
  String get dynamicuiReplyAllow => 'Allow comments';

  @override
  String get dynamicuiReplyClose => 'Turn off comments';

  @override
  String get dynamicuiReplySelected => 'Selected comments';

  @override
  String get dynamicuiReport => 'Report';

  @override
  String get dynamicuiReportDetail => 'Details';

  @override
  String get dynamicuiReportDetailOptional => 'Details (optional)';

  @override
  String get dynamicuiReportDetailRequired => 'Please describe the report';

  @override
  String get dynamicuiReported => 'Reported';

  @override
  String get dynamicuiReportLocked =>
      'The report was submitted or its result is unconfirmed. Please do not report again.';

  @override
  String get dynamicuiReportPost => 'Report post';

  @override
  String get dynamicuiReportReason => 'Report reason';

  @override
  String get dynamicuiReportSubmitted => 'Report submitted';

  @override
  String get dynamicuiRepostAcknowledge =>
      'I have verified the result. Allow reposting again';

  @override
  String get dynamicuiRepostArticle => 'Repost article';

  @override
  String get dynamicuiReposted => 'Post reposted';

  @override
  String get dynamicuiRepostForbidden => 'Reposting is disabled for this post';

  @override
  String get dynamicuiReposting => 'Reposting…';

  @override
  String get dynamicuiRepostPost => 'Repost';

  @override
  String get dynamicuiRepostReasonHint =>
      'Say why you are reposting (optional)';

  @override
  String get dynamicuiRequestCancelled => 'Request cancelled';

  @override
  String dynamicuiReservationAttachment(String title) {
    return 'Live reservation: $title';
  }

  @override
  String get dynamicuiReservationFailed =>
      'Reservation action failed. Please try again later.';

  @override
  String get dynamicuiReservationHint =>
      'The reservation is created when you post. Make sure your account has live streaming permission.';

  @override
  String get dynamicuiReservationInvalid =>
      'Enter a title and choose a start time within the next 90 days';

  @override
  String get dynamicuiReservationSave => 'Save reservation';

  @override
  String get dynamicuiReservationStateUnknown =>
      'The reservation status cannot be confirmed yet. Please refresh later.';

  @override
  String get dynamicuiReservationTitleLabel => 'Reservation title';

  @override
  String get dynamicuiReservationUncertain =>
      'The reservation result cannot be confirmed yet. Please refresh the status before trying again. It was not retried automatically.';

  @override
  String dynamicuiReservedCount(int count) {
    return '$count reserved';
  }

  @override
  String get dynamicuiRestoreVisible => 'Show again';

  @override
  String get dynamicuiRetry => 'Retry';

  @override
  String get dynamicuiSaveChanges => 'Save changes';

  @override
  String get dynamicuiSaveImage => 'Save image';

  @override
  String get dynamicuiSavePost => 'Save post';

  @override
  String get dynamicuiSaving => 'Saving…';

  @override
  String dynamicuiScheduledAt(String time) {
    return 'Scheduled $time';
  }

  @override
  String get dynamicuiSchedulePublish => 'Schedule post';

  @override
  String get dynamicuiScheduleRange =>
      'Choose a time between 6 minutes and 7 days from now';

  @override
  String get dynamicuiSearchTopic => 'Search topics';

  @override
  String get dynamicuiSearchUser => 'Search users';

  @override
  String get dynamicuiSelectedComments => 'Selected comments';

  @override
  String get dynamicuiSentToMessage => 'Sent to messages';

  @override
  String get dynamicuiServiceUnavailable =>
      'The post service is temporarily unavailable';

  @override
  String dynamicuiShareConfirmArticle(String name) {
    return 'Send this article to $name?';
  }

  @override
  String dynamicuiShareConfirmPost(String name) {
    return 'Send this post to $name?';
  }

  @override
  String get dynamicuiSharePost => 'Share post';

  @override
  String dynamicuiShareRetryArticle(String name) {
    return 'The last send to $name is unconfirmed. Check that conversation first, and try again only after confirming this article was not sent.';
  }

  @override
  String dynamicuiShareRetryPost(String name) {
    return 'The last send to $name is unconfirmed. Check that conversation first, and try again only after confirming this post was not sent.';
  }

  @override
  String get dynamicuiShareToMessage => 'Share to messages';

  @override
  String get dynamicuiSignedOutDraftCleared =>
      'You have signed out and the draft was cleared. Please sign in again.';

  @override
  String get dynamicuiSubmitReport => 'Submit report';

  @override
  String get dynamicuiSubmitting => 'Submitting…';

  @override
  String get dynamicuiTempBlocksRestoreHint =>
      'Restored after restarting the app or switching accounts.';

  @override
  String get dynamicuiTempBlockUploader => 'Temporarily block this uploader';

  @override
  String get dynamicuiTemporaryBlockedUploaders =>
      'Temporarily blocked uploaders';

  @override
  String get dynamicuiTextHint => 'Share something new…';

  @override
  String get dynamicuiTitleHint => 'Title (optional, up to 20 characters)';

  @override
  String get dynamicuiTopic => 'Topic';

  @override
  String get dynamicuiTopicActionFailed =>
      'Action failed. Please try again later.';

  @override
  String get dynamicuiTopicActions => 'Topic actions';

  @override
  String get dynamicuiTopicCreator => 'Topic creator';

  @override
  String get dynamicuiTopicFavorite => 'Favorite';

  @override
  String get dynamicuiTopicFavoriteUncertain =>
      'The favorite result is unconfirmed. Refresh the topic and check.';

  @override
  String get dynamicuiTopicFoldedFailed =>
      'Failed to load collapsed content. Please try again.';

  @override
  String get dynamicuiTopicIdentityMismatch => 'Topic identity does not match';

  @override
  String get dynamicuiTopicInvalidAddress => 'Invalid topic address';

  @override
  String get dynamicuiTopicJoin => 'Join topic';

  @override
  String get dynamicuiTopicLimitReached =>
      '500 posts shown. Refresh to see more.';

  @override
  String get dynamicuiTopicLoadFailed =>
      'Failed to load the topic. Please try again.';

  @override
  String get dynamicuiTopicLoadFailedShort => 'Failed to load the topic';

  @override
  String get dynamicuiTopicLoadMore => 'Load more posts';

  @override
  String get dynamicuiTopicNoMore => 'No more posts';

  @override
  String get dynamicuiTopicNoNewPosts =>
      'No new posts. Please refresh or try again.';

  @override
  String get dynamicuiTopicNoPosts => 'No posts under this topic yet';

  @override
  String get dynamicuiTopicNotFound => 'No topics found';

  @override
  String get dynamicuiTopicPagingStalled =>
      'Topic paging did not advance. Please try again.';

  @override
  String get dynamicuiTopicReasonFlameWar => 'Topic inciting conflict';

  @override
  String get dynamicuiTopicReasonViolation => 'Rule-breaking topic';

  @override
  String get dynamicuiTopicRefresh => 'Refresh topic';

  @override
  String get dynamicuiTopicReportTitle => 'Report topic';

  @override
  String get dynamicuiTopicReportUncertain =>
      'The report result is unconfirmed. Please do not submit again.';

  @override
  String get dynamicuiTopicServiceUnavailable =>
      'The topic service is temporarily unavailable';

  @override
  String dynamicuiTopicStartedBy(String name) {
    return 'Started by $name';
  }

  @override
  String dynamicuiTopicStats(String views, String discuss) {
    return '$views views · $discuss discussions';
  }

  @override
  String get dynamicuiTopicSubmitFailed =>
      'Submission failed. Check your sign-in status and try again.';

  @override
  String get dynamicuiTopicUnfavorite => 'Remove from favorites';

  @override
  String get dynamicuiUnlikePost => 'Unlike post';

  @override
  String get dynamicuiUnpin => 'Unpin';

  @override
  String dynamicuiUploadedPublishing(int uploaded, int total) {
    return 'Uploaded $uploaded/$total images. Publishing…';
  }

  @override
  String get dynamicuiUploaderBlocked => 'This uploader is temporarily blocked';

  @override
  String get dynamicuiUserNotFound => 'No users found';

  @override
  String get dynamicuiVerifyPublishResult => 'Verify publish result';

  @override
  String dynamicuiVideoStats(String plays, String danmaku) {
    return '$plays views · $danmaku danmaku';
  }

  @override
  String get dynamicuiViewComments => 'View comments';

  @override
  String get dynamicuiViewPostDetail => 'View post details';

  @override
  String get dynamicuiViewPostImage => 'View post image';

  @override
  String dynamicuiViewTopic(String name) {
    return 'View topic $name';
  }

  @override
  String get dynamicuiVisibility => 'Visibility';

  @override
  String get dynamicuiVisibilityUpdated => 'Visibility updated';

  @override
  String get dynamicuiVisibleEveryone => 'Visible to everyone';

  @override
  String get dynamicuiVisibleOnlyMe => 'Only visible to me';

  @override
  String get downloadErrIndexInitFailed =>
      'Couldn\'t initialize the download index';

  @override
  String get downloadErrFolderPickerUnavailable =>
      'Folder selection is unavailable';

  @override
  String get downloadErrServiceNotInitialized =>
      'The download service isn\'t ready yet';

  @override
  String get downloadErrOfflineNotFound =>
      'This offline download doesn\'t exist';

  @override
  String get downloadErrPublicLocationUnavailable =>
      'The public download location is unavailable. Re-authorize it or connect the storage device.';

  @override
  String get downloadErrFolderInfoInvalid => 'Invalid folder information';

  @override
  String get downloadErrFolderUnreadable => 'Couldn\'t read the folder';

  @override
  String get downloadErrPickPublicLocationFirst =>
      'Choose a public download location first';

  @override
  String get downloadErrSaveCancelled => 'Saving was cancelled';

  @override
  String get downloadErrBackgroundUnavailable =>
      'The background download service is unavailable';

  @override
  String get downloadErrBackgroundNotAllowed =>
      'Background downloads aren\'t allowed by the system. Return to the app and try again.';

  @override
  String get downloadErrBackgroundResponseInvalid =>
      'Invalid background download response';

  @override
  String get downloadErrCancelled => 'Download cancelled';

  @override
  String get downloadErrBackgroundTempUnavailable =>
      'The temporary file for the background download is unavailable';

  @override
  String get downloadErrBackgroundRequestInvalid =>
      'Invalid background download request or response';

  @override
  String get downloadMuxCancelled => 'Merge cancelled';

  @override
  String get downloadMuxTimeout => 'Merge timed out. Please try again.';

  @override
  String get downloadMuxUnavailable =>
      'Audio and video can\'t be merged right now';

  @override
  String get downloadMuxInputInvalid =>
      'The audio/video format isn\'t supported or the file is incomplete';

  @override
  String get downloadMuxVerificationFailed =>
      'Merged file verification failed. The separate tracks were kept.';

  @override
  String get downloadMuxWriteFailed =>
      'Couldn\'t write the merged file. Check the remaining storage space.';

  @override
  String get downloadMuxFailed =>
      'Merge failed. The separate tracks were kept; you can retry.';

  @override
  String get downloadErrNoMediaUrl => 'No media download URL is available';

  @override
  String get downloadErrTimeLimit => 'The download exceeded the time limit';

  @override
  String downloadErrMediaUrlExpired(String status) {
    return 'The media URL has expired (HTTP $status)';
  }

  @override
  String downloadErrMediaDownloadHttp(String status) {
    return 'Media download failed (HTTP $status)';
  }

  @override
  String get downloadErrResumeRangeInvalid => 'Invalid media resume range';

  @override
  String get downloadErrResponseLengthMissing =>
      'The media response has no valid length';

  @override
  String get downloadErrResponseLengthMismatch =>
      'The media response length doesn\'t match';

  @override
  String get downloadErrResponseTooLong =>
      'The media response exceeded its declared length';

  @override
  String get downloadErrResponseEndedEarly => 'The media response ended early';

  @override
  String get downloadErrSegmentValidatorMissing =>
      'The media segment response has no resume validator';

  @override
  String get downloadErrMediaTimeout => 'Media download timed out';

  @override
  String get downloadErrConnectionInterrupted =>
      'The media connection was interrupted';

  @override
  String get downloadErrConnectionFailed => 'The media connection failed';

  @override
  String get downloadErrMediaDownloadFailed => 'Media download failed';

  @override
  String get downloadErrExtrasTooLarge =>
      'Offline extras exceed the size limit';

  @override
  String get downloadErrOfflineVideoUnreadable =>
      'The offline video file is missing or unreadable';

  @override
  String get downloadErrOfflineAudioUnreadable =>
      'The offline audio file is missing or unreadable';

  @override
  String get downloadErrAppDirUnavailable =>
      'The app download folder is missing or inaccessible';

  @override
  String get downloadErrDirCreateFailed =>
      'Couldn\'t access or create the download folder';

  @override
  String get downloadErrDirUnavailable =>
      'The download folder is missing or inaccessible';

  @override
  String get downloadErrMediaLengthIncomplete =>
      'The media file length is incomplete';

  @override
  String get downloadErrPreviewOnly =>
      'This account can only play preview clips and can\'t download the full episode';

  @override
  String get downloadErrNoAudioTrack =>
      'No audio track is available to download';

  @override
  String get downloadErrQualityUnavailable =>
      'The selected quality or video codec is currently unavailable';

  @override
  String downloadWarnCoverInfoFailed(String reason) {
    return 'Couldn\'t get cover info: $reason';
  }

  @override
  String downloadWarnCoverSaveFailed(String reason) {
    return 'Couldn\'t save the cover: $reason';
  }

  @override
  String get downloadWarnSubtitleTracksCapped =>
      'More than 16 subtitle tracks; only the first 16 were saved';

  @override
  String downloadWarnSubtitleTooLarge(String label) {
    return 'Subtitle content exceeds the offline limit; skipped \"$label\"';
  }

  @override
  String downloadWarnSubtitleSaveFailed(String label, String reason) {
    return 'Couldn\'t save subtitle \"$label\": $reason';
  }

  @override
  String downloadWarnSubtitleListFailed(String reason) {
    return 'Couldn\'t get the subtitle list: $reason';
  }

  @override
  String get downloadWarnDanmakuSegmentsCapped =>
      'Danmaku spans more than 120 segments; only the first 120 were saved';

  @override
  String downloadWarnDanmakuSegmentTooMany(int segment) {
    return 'Danmaku segment $segment has more than 6000 entries; only the first 6000 were saved';
  }

  @override
  String downloadWarnDanmakuLongSkipped(int segment) {
    return 'Danmaku segment $segment has overly long entries; they were skipped';
  }

  @override
  String get downloadWarnDanmakuCapacity =>
      'Danmaku exceeds the offline storage limit; the rest weren\'t saved';

  @override
  String get downloadWarnDanmakuCapped =>
      'More than 60000 danmaku; only the first 60000 were saved';

  @override
  String downloadWarnDanmakuSegmentFailed(int segment, String reason) {
    return 'Couldn\'t get danmaku segment $segment: $reason';
  }

  @override
  String get downloadErrContentFormat => 'Network or content format error';

  @override
  String get downloadErrCoverUrlInvalid => 'Invalid cover URL';

  @override
  String get downloadErrCoverResponseInvalid =>
      'The cover response is invalid or larger than 4 MiB';

  @override
  String get downloadErrCoverTooLarge => 'The cover is larger than 4 MiB';

  @override
  String get downloadErrCoverTimeout => 'Reading the cover timed out';

  @override
  String get downloadErrCoverRedirects => 'Too many cover redirects';

  @override
  String get downloadErrPublicOpenUnsupported =>
      'This platform can\'t open this public download';

  @override
  String get downloadErrOfflineFileUnreadable =>
      'The offline file is missing or unreadable';

  @override
  String get downloadErrOfflineDirUnavailable =>
      'The offline folder is unavailable';

  @override
  String get downloadErrServiceClosed => 'The download service has been closed';

  @override
  String get downloadErrMergeUnavailableChooseSeparate =>
      'Audio and video can\'t be merged right now. Choose to save separate tracks.';

  @override
  String get downloadErrQueueLimit =>
      'The download queue keeps at most 500 items';

  @override
  String get downloadErrTrackUnavailable =>
      'The selected quality or audio/video tracks are unavailable';

  @override
  String get downloadErrRefreshedTrackUnavailable =>
      'The selected tracks are unavailable after refresh';

  @override
  String get downloadErrIndexWriteFailed =>
      'Couldn\'t write the download index';

  @override
  String get downloadErrFileIoFailed =>
      'Couldn\'t read or write the offline file';

  @override
  String get downloadErrGeneric => 'Download failed. Please try again.';

  @override
  String get downloadErrMediaFileUnreadable =>
      'The media file is missing or unreadable';

  @override
  String downloadWarnExtrasFailedWith(String reason) {
    return 'Couldn\'t download extras: $reason';
  }

  @override
  String get downloadWarnExtrasFailed => 'Couldn\'t download extras';

  @override
  String get downloadErrPublicDeleteUnsupported =>
      'This platform can\'t delete this public download';

  @override
  String get downloadErrIndexSwitchFailed =>
      'Couldn\'t switch the download index';

  @override
  String get downloadErrAccountSwitched => 'The account has changed';

  @override
  String get downloadFolderAccessRequired =>
      'File access permission is required to choose and save downloads. Allow access and try again.';

  @override
  String get downloadFolderReadFailed =>
      'Couldn\'t read the folder. Please try again.';

  @override
  String get downloadFolderSaveFailed =>
      'Couldn\'t save to this folder. Please try again.';

  @override
  String get downloadFolderDialogTitle => 'Choose Download Folder';

  @override
  String get downloadFolderParent => 'Up one level';

  @override
  String get downloadFolderChooseLocation => 'Choose a storage location';

  @override
  String get downloadFolderReauthorize => 'Re-authorize';

  @override
  String get downloadFolderReload => 'Reload';

  @override
  String get downloadFolderNoStorage => 'No storage device available';

  @override
  String get downloadFolderEmpty => 'This folder has no subfolders';

  @override
  String get downloadFolderTruncated =>
      'Too many subfolders; showing only the first 2000.';

  @override
  String get downloadFolderAffectsNewOnly =>
      'Only affects tasks added afterwards.';

  @override
  String get downloadFolderChooseThis => 'Choose This Folder';

  @override
  String get downloadDialogNoVideoTrack =>
      'This episode has no video track available to download';

  @override
  String get downloadDialogNoAudioTrack =>
      'This episode has no audio track available to download';

  @override
  String get downloadDialogOptionsFailed =>
      'Couldn\'t load download options. Please try again.';

  @override
  String get downloadDialogAccountChanged =>
      'The account has changed. Reopen the download dialog.';

  @override
  String downloadDialogAdded(int count) {
    return 'Added $count download tasks';
  }

  @override
  String get downloadDialogAddFailed =>
      'Couldn\'t add the tasks. Please try again.';

  @override
  String get downloadDialogTitle => 'Download Video';

  @override
  String downloadDialogSelectHint(int selected, int total) {
    return 'Choose parts or episodes · $selected / $total selected';
  }

  @override
  String get downloadDialogSelectAll => 'Select All';

  @override
  String get downloadDialogClear => 'Clear';

  @override
  String downloadEpisodeNumber(String number) {
    return 'Episode $number';
  }

  @override
  String get downloadDialogNotDownloadable => 'Not downloadable';

  @override
  String get downloadDialogLoadingOptions =>
      'Loading available video and audio qualities…';

  @override
  String get downloadDialogQuality => 'Video Quality';

  @override
  String get downloadDialogCodec => 'Video Codec';

  @override
  String get downloadDialogAudioQuality => 'Audio Quality';

  @override
  String get downloadDialogAudioFallbackHint =>
      'If another episode lacks the selected audio quality, an available tier is chosen automatically';

  @override
  String get downloadDialogOutput => 'Save Format';

  @override
  String get downloadDialogMergeHint =>
      'Keeps the original quality; subtitles and danmaku are saved separately';

  @override
  String get downloadDialogMergeUnavailableHint =>
      'Merging isn\'t available right now; save as separate tracks';

  @override
  String get downloadDialogSaveDanmaku => 'Save Danmaku';

  @override
  String get downloadDialogSaveSubtitles => 'Save Subtitles';

  @override
  String get downloadDialogReloadOptions => 'Reload Download Options';

  @override
  String get downloadDialogAdding => 'Adding…';

  @override
  String get downloadDialogStart => 'Start Download';

  @override
  String get downloadOutputSeparate => 'Separate audio/video tracks';

  @override
  String get downloadOutputMp4 => 'Merge to MP4';

  @override
  String get downloadOutputMkv => 'Merge to MKV';

  @override
  String get downloadCategoryAll => 'All';

  @override
  String get downloadCategoryVideo => 'Video';

  @override
  String get downloadCategoryBangumi => 'Anime';

  @override
  String get downloadCategoryGuochuang => 'Chinese Animation';

  @override
  String get downloadCategoryCinema => 'Movies & Series';

  @override
  String get downloadGroupSeason => 'This Season';

  @override
  String get downloadGroupCollection => 'Video Collection';

  @override
  String get downloadGroupVideo => 'Video Parts';

  @override
  String downloadCountEpisodes(int count) {
    return '$count episodes';
  }

  @override
  String downloadCountCollection(int posts, int parts) {
    return '$posts videos · $parts P';
  }

  @override
  String downloadCountParts(int count) {
    return '$count P';
  }

  @override
  String get downloadCountOneVideo => '1 video';

  @override
  String get downloadDolbyVision => 'Dolby Vision';

  @override
  String get downloadQuality1080p60 => '1080P 60 fps';

  @override
  String get downloadQuality720p60 => '720P 60 fps';

  @override
  String downloadQualityFallback(int quality) {
    return 'Quality $quality';
  }

  @override
  String get downloadNoticeFailed => 'Operation failed. Please try again.';

  @override
  String get downloadScreenRefresh => 'Refresh downloads';

  @override
  String get downloadScreenSettings => 'Download Settings';

  @override
  String get downloadTabCompleted => 'Completed';

  @override
  String get downloadTabQueue => 'Queue';

  @override
  String get downloadSearchHint => 'Search titles or episodes';

  @override
  String get downloadPauseAll => 'Pause All';

  @override
  String get downloadResumeAll => 'Resume All';

  @override
  String get downloadEmptyNoMatch => 'No matching download tasks';

  @override
  String get downloadEmptyNoCompleted => 'No completed downloads yet';

  @override
  String downloadEmptyNoCompletedCategory(String category) {
    return 'No completed $category downloads yet';
  }

  @override
  String get downloadEmptyNone => 'No download tasks yet';

  @override
  String downloadTransferred(String bytes) {
    return 'Transferred $bytes';
  }

  @override
  String get downloadStatusQueued => 'Waiting';

  @override
  String get downloadStatusResolving => 'Resolving';

  @override
  String get downloadStatusDownloading => 'Downloading';

  @override
  String get downloadStatusVerifying => 'Saving';

  @override
  String get downloadStatusMuxing => 'Merging';

  @override
  String get downloadStatusPaused => 'Paused';

  @override
  String get downloadStatusFailed => 'Failed';

  @override
  String get downloadStatusCompleted => 'Completed';

  @override
  String get downloadActionPlay => 'Play';

  @override
  String get downloadActionPause => 'Pause';

  @override
  String get downloadActionRetry => 'Retry';

  @override
  String get downloadActionResume => 'Resume';

  @override
  String get downloadActionOpenFolder => 'Open Folder';

  @override
  String get downloadActionDeleteTask => 'Delete Task';

  @override
  String downloadWarningPrefix(String warning) {
    return 'Note: $warning';
  }

  @override
  String get downloadDeleteTitle => 'Delete Download Task';

  @override
  String get downloadDeleteFilesToo => 'Also delete downloaded files';

  @override
  String get downloadSettingsAbsolutePath => 'Enter an absolute path';

  @override
  String get downloadSettingsSaveFailed => 'Couldn\'t save. Please try again.';

  @override
  String get downloadSettingsConcurrency => 'Simultaneous downloads';

  @override
  String get downloadSettingsPublicLocation =>
      'Public download location (changes only affect new tasks)';

  @override
  String get downloadSettingsDefaultLocationHint =>
      'Downloads are saved by default in the offline folder of the app documents directory. Folder changes only affect tasks added afterwards.';

  @override
  String get downloadSettingsCustomDirectory => 'Custom download folder';

  @override
  String get downloadSettingsCustomDirectoryHint =>
      'Leave empty to use the default folder';

  @override
  String get downloadSettingsSaving => 'Saving…';

  @override
  String get downloadSettingsSave => 'Save';

  @override
  String get downloadLocalLabel => 'Local';

  @override
  String get downloadSummaryCollapse => 'Collapse description';

  @override
  String get downloadSummaryExpand => 'Expand description';

  @override
  String downloadOfflineExtrasWarning(String warning) {
    return 'Offline extras note: $warning';
  }

  @override
  String get downloadUnsectioned => 'Uncategorized';

  @override
  String get downloadBackToDownloads => 'Back to Downloads';

  @override
  String get downloadAllDownloads => 'All Downloads';

  @override
  String downloadGroupDownloaded(String count) {
    return 'Downloaded $count';
  }

  @override
  String downloadGroupDownloadedWithTitle(String title, String count) {
    return '$title · Downloaded $count';
  }

  @override
  String get downloadNowPlaying => 'Now playing';

  @override
  String downloadLocalVersionsTooltip(int count) {
    return '$count local versions';
  }

  @override
  String downloadVersionsCount(int count) {
    return '$count versions';
  }

  @override
  String get downloadLocalFileUnavailable => 'The local file is unavailable';

  @override
  String get downloadOpeningLocal => 'Opening the local file…';

  @override
  String get downloadOfflineUnavailable =>
      'This offline download is no longer available. It may have been deleted or the account switched.';

  @override
  String get downloadInfoCollapse => 'Collapse offline info';

  @override
  String get downloadInfoExpand => 'Expand offline info';

  @override
  String get inboxErrWriteUncertainRetry =>
      'The result of the action hasn\'t been confirmed. Refresh to check before deciding whether to retry.';

  @override
  String get inboxErrWriteIncomplete =>
      'The action didn\'t complete. Refresh to check, then try again.';

  @override
  String get inboxErrCenterLoadFailed =>
      'Couldn\'t load message features. Please try again.';

  @override
  String get inboxSettingsSaved => 'Settings saved';

  @override
  String inboxWordInvalid(int length, int limit) {
    return 'Enter a unique blocked word of up to $length characters; at most $limit words are allowed';
  }

  @override
  String get inboxWordAdded => 'Blocked word added';

  @override
  String get inboxWordRemoved => 'Blocked word deleted';

  @override
  String get inboxBlacklistRemoved => 'Removed from the blocklist';

  @override
  String get inboxContentPushSaved => 'Content push settings saved';

  @override
  String get inboxBlacklistAdded => 'Added to the blocklist';

  @override
  String get inboxReportSubmitted => 'Report submitted';

  @override
  String inboxMarkReadAll(int count) {
    return 'Marked $count loaded private conversations as read';
  }

  @override
  String inboxMarkReadPartialUncertain(int acknowledged, int requested) {
    return 'Confirmed $acknowledged/$requested conversations as read and stopped further actions. The result of the last action hasn\'t been confirmed; refresh to check.';
  }

  @override
  String inboxMarkReadPartial(int acknowledged, int requested) {
    return 'Confirmed $acknowledged/$requested conversations as read and stopped further actions. Refresh to check before continuing.';
  }

  @override
  String inboxClearAll(int count) {
    return 'Removed $count confirmed conversations';
  }

  @override
  String inboxClearPartialUncertain(int removed, int requested) {
    return 'Confirmed removal of $removed/$requested conversations and stopped further actions. The result of the last action hasn\'t been confirmed; refresh to check.';
  }

  @override
  String inboxClearPartial(int removed, int requested) {
    return 'Confirmed removal of $removed/$requested conversations and stopped further actions. Refresh to check before continuing.';
  }

  @override
  String get inboxErrLoadFailed => 'Couldn\'t load messages. Please try again.';

  @override
  String get inboxErrWriteIncompleteRetry =>
      'The action didn\'t complete. Refresh to check before trying again.';

  @override
  String inboxUserFallback(String id) {
    return 'User $id';
  }

  @override
  String get inboxEmotesEmpty => 'No emotes available';

  @override
  String get inboxMessageLengthInvalid =>
      'Enter a message of 1–1000 characters';

  @override
  String get inboxConversationRemoved => 'Conversation removed';

  @override
  String get inboxConversationPinned => 'Conversation pinned';

  @override
  String get inboxConversationUnpinned => 'Unpinned';

  @override
  String get inboxMuteOn => 'Do Not Disturb turned on';

  @override
  String get inboxMuteOff => 'Do Not Disturb turned off';

  @override
  String get inboxSent => 'Sent';

  @override
  String get inboxMarkedRead => 'Marked as read';

  @override
  String get inboxErrLoginToManage => 'Log in to manage messages';

  @override
  String get inboxErrChatSettingsUnsupported =>
      'Chat settings aren\'t supported for this conversation';

  @override
  String get inboxErrLoginToView => 'Log in to view your messages';

  @override
  String get inboxErrMessageInaccessible =>
      'This message is inaccessible, or the account can\'t perform this action right now';

  @override
  String get inboxErrSendUnsupported =>
      'Sending isn\'t supported for this conversation';

  @override
  String get inboxErrManageUnsupported =>
      'Managing isn\'t supported for this conversation';

  @override
  String get inboxComposerImageReadFailed =>
      'Couldn\'t read the image. Please choose it again.';

  @override
  String get inboxComposerTooLong =>
      'Private messages can be at most 1000 characters';

  @override
  String get inboxEmotesTitle => 'Message Emotes';

  @override
  String get inboxPickImageTooltip => 'Choose an image to send';

  @override
  String get inboxImageSendSeparately => 'The image will be sent separately';

  @override
  String get inboxImageRemove => 'Remove Image';

  @override
  String get inboxImageSend => 'Send Image';

  @override
  String get inboxComposerHint => 'Type a private message';

  @override
  String get inboxSending => 'Sending';

  @override
  String get inboxSend => 'Send';

  @override
  String get inboxImageNoPreview => 'No preview';

  @override
  String get inboxEmotesDialogEmpty => 'No message emotes available';

  @override
  String get inboxVoiceMessage => 'Voice message';

  @override
  String inboxVoiceSeconds(int seconds) {
    return 'Voice $seconds s';
  }

  @override
  String get inboxViewPrivateImage => 'View private message image';

  @override
  String get inboxViewMessageImage => 'View message image';

  @override
  String get inboxViewDetails => 'View Details';

  @override
  String get inboxViewSharedContent => 'View Shared Content';

  @override
  String get inboxViewContent => 'View Content';

  @override
  String get inboxImageLoadFailed => 'The image can\'t be loaded right now';

  @override
  String inboxReplyTo(String author) {
    return 'Reply to @$author';
  }

  @override
  String get inboxReplyClose => 'Close reply';

  @override
  String get inboxReplyViewOriginal => 'View Original Video or Content';

  @override
  String get inboxSectionPrivate => 'Private Messages';

  @override
  String get inboxSectionReplies => 'Replies to Me';

  @override
  String get inboxSectionMentions => '@Me';

  @override
  String get inboxSectionLikes => 'Likes Received';

  @override
  String get inboxSectionSystem => 'System Notifications';

  @override
  String get inboxSettingNotification => 'Message notifications';

  @override
  String get inboxSettingReceiveUnfollowed =>
      'Receive messages from people I don\'t follow';

  @override
  String get inboxSettingFoldUnfollowed =>
      'Fold messages from people I don\'t follow';

  @override
  String get inboxSettingReply => 'Reply notifications';

  @override
  String get inboxSettingMention => '@Me notifications';

  @override
  String get inboxSettingLike => 'Like notifications';

  @override
  String get inboxSettingSmartIntercept => 'Smart private message filtering';

  @override
  String get inboxOptionOn => 'On';

  @override
  String get inboxOptionOff => 'Off';

  @override
  String get inboxOptionEveryone => 'Everyone';

  @override
  String get inboxOptionFollowing => 'People I follow';

  @override
  String get inboxOptionNone => 'Don\'t receive';

  @override
  String get inboxPeopleFans => 'New Followers';

  @override
  String get inboxReadAllTooltip => 'Mark loaded private messages as read';

  @override
  String get inboxReadAllNone =>
      'No unread conversations to confirm among the loaded private messages';

  @override
  String get inboxReadAllConfirmTitle =>
      'Mark loaded private messages as read?';

  @override
  String inboxReadAllConfirmBody(int count) {
    return 'This confirms the last known message of $count loaded conversations. New messages that haven\'t loaded and other message categories aren\'t included.';
  }

  @override
  String get inboxMoreTooltip => 'More message actions';

  @override
  String get inboxMenuSettings => 'Message Settings';

  @override
  String get inboxMenuContacts => 'Contacts';

  @override
  String get inboxMenuUpAssistant => 'Uploader Assistant';

  @override
  String get inboxMenuFanGroups => 'Fan Group Assistant';

  @override
  String get inboxMenuReload => 'Reload Messages';

  @override
  String get inboxMenuClear => 'Clear Loaded Private Conversations';

  @override
  String get inboxClearNone =>
      'Load the conversations to remove in the private message list first';

  @override
  String get inboxClearConfirmTitle => 'Clear loaded private conversations?';

  @override
  String inboxClearConfirmBody(int count) {
    return 'This removes $count loaded one-on-one conversations. Messages already sent aren\'t recalled, and conversations that haven\'t loaded aren\'t affected.';
  }

  @override
  String get inboxChatSettingsTitle => 'Chat Settings';

  @override
  String get inboxClose => 'Close';

  @override
  String get inboxBlacklist => 'Blocklist';

  @override
  String get inboxBlockedWords => 'Blocked Words';

  @override
  String get inboxBlockedWordsTitle => 'Private Message Blocked Words';

  @override
  String get inboxBlockedWordAdd => 'Add a blocked word';

  @override
  String get inboxAdd => 'Add';

  @override
  String get inboxBlockedWordDelete => 'Delete blocked word';

  @override
  String get inboxPeopleEmpty => 'No records yet';

  @override
  String get inboxUnblockConfirmTitle => 'Remove from the blocklist?';

  @override
  String get inboxUnblockConfirmBody =>
      'This user will be able to contact you according to your message settings.';

  @override
  String get inboxUnblock => 'Unblock';

  @override
  String get inboxSendMessage => 'Message';

  @override
  String get inboxLoadMore => 'Load More';

  @override
  String get inboxAssistantsEmpty =>
      'No conversations available for this account';

  @override
  String get inboxReload => 'Reload';

  @override
  String get inboxChatPin => 'Pin Conversation';

  @override
  String get inboxChatMute => 'Do Not Disturb';

  @override
  String get inboxChatContentPush => 'Receive content pushes';

  @override
  String get inboxChatBlock => 'Add to Blocklist';

  @override
  String get inboxBlockConfirmTitle => 'Add to the blocklist?';

  @override
  String get inboxBlockConfirmBody =>
      'This unfollows the user and removes collection subscriptions, and restricts the user from interacting with you or viewing your space.';

  @override
  String get inboxChatMarkRead => 'Mark as Read';

  @override
  String get inboxChatReload => 'Reload Conversation';

  @override
  String get inboxChatReport => 'Report Conversation';

  @override
  String get inboxChatRemove => 'Remove This Conversation';

  @override
  String get inboxChatRemoveSubtitle =>
      'Removes it from the list; sent messages aren\'t recalled';

  @override
  String get inboxChatRemoveConfirmTitle => 'Remove this conversation?';

  @override
  String get inboxChatRemoveConfirmBody =>
      'Messages already sent aren\'t recalled.';

  @override
  String get inboxReportReasonPorn => 'Pornographic or vulgar';

  @override
  String get inboxReportReasonPolitical => 'Politically sensitive';

  @override
  String get inboxReportReasonIllegal => 'Illegal or harmful';

  @override
  String get inboxReportReasonSpam => 'Ads or harassment';

  @override
  String get inboxReportReasonAbuse => 'Personal attacks';

  @override
  String get inboxReportReasonFraud => 'Fraud';

  @override
  String get inboxReportReasonOther => 'Other';

  @override
  String get inboxReportDetails => 'Additional details';

  @override
  String get inboxReportOtherRequired => 'Add details when choosing Other';

  @override
  String get inboxReportSubmit => 'Submit Report';

  @override
  String get inboxRetry => 'Retry';

  @override
  String get inboxConfirm => 'Confirm';

  @override
  String get inboxMyMessages => 'My Messages';

  @override
  String get inboxLogin => 'Log In';

  @override
  String get inboxSelectConversation =>
      'Select a conversation to view messages';

  @override
  String get inboxTabReplies => 'Replies';

  @override
  String get inboxTabMentions => 'Mine';

  @override
  String get inboxTabMentionsShort => '@Me';

  @override
  String get inboxBackToHome => 'Back to messages home';

  @override
  String get inboxEmpty => 'No messages yet';

  @override
  String get inboxNoMatches => 'No matches among the loaded conversations';

  @override
  String get inboxSearchClose => 'Close conversation search';

  @override
  String get inboxSearch => 'Search conversations';

  @override
  String get inboxUnread => 'Unread';

  @override
  String get inboxSearchHint => 'Search loaded conversations';

  @override
  String get inboxConvPin => 'Pin Conversation';

  @override
  String get inboxConvUnpin => 'Unpin';

  @override
  String get inboxConvMute => 'Do Not Disturb';

  @override
  String get inboxConvUnmute => 'Turn off Do Not Disturb';

  @override
  String get inboxConvRemove => 'Remove Conversation';

  @override
  String get inboxConvRemoveTitle => 'Remove conversation?';

  @override
  String inboxConvRemoveBody(String title) {
    return 'This removes “$title” from the conversation list. Messages already sent aren\'t recalled.';
  }

  @override
  String get inboxConvRemoveConfirm => 'Remove';

  @override
  String get inboxConvPinnedTooltip => 'Pinned';

  @override
  String get inboxConvMutedTooltip => 'Do Not Disturb';

  @override
  String get inboxConvManage => 'Manage conversation';

  @override
  String get inboxNotificationReply => 'Reply';

  @override
  String get inboxViewOriginal => 'View Original';

  @override
  String get inboxEndSystem =>
      'Showing the latest 20 system notifications. Open the official messages page for more';

  @override
  String get inboxEndLoaded500 => '500 messages loaded';

  @override
  String get inboxEndNoMore => 'No more messages';

  @override
  String get inboxBackToList => 'Back to conversation list';

  @override
  String get inboxViewOnly => 'This conversation is view-only';

  @override
  String get inboxThreadEmpty => 'No messages in this conversation';

  @override
  String get inboxMe => 'Me';

  @override
  String get inboxLoadEarlier => 'Load earlier messages';

  @override
  String get inboxEndNoEarlier => 'No earlier messages';

  @override
  String get searchHistoryTitle => 'Search History';

  @override
  String get searchHistoryClear => 'Clear';

  @override
  String get searchHistoryRecord => 'Save search history';

  @override
  String get searchHistoryDisabledNote =>
      'History is off. New searches won\'t be saved.';

  @override
  String get searchHistorySettingFailed =>
      'Couldn\'t save the search history setting. Please try again.';

  @override
  String get searchHistoryAccessFailed =>
      'Couldn\'t read or write search history. Please try again later.';

  @override
  String get searchHistoryEmpty => 'No search history';

  @override
  String searchHistoryDelete(String query) {
    return 'Delete history entry: $query';
  }

  @override
  String get searchCollapse => 'Show less';

  @override
  String get searchExpandMore => 'Show more';

  @override
  String get searchTrendingTitle => 'Trending';

  @override
  String get searchTrendingFailed => 'Couldn\'t load trending searches';

  @override
  String get searchTrendingEmpty => 'No trending searches';

  @override
  String get searchRetry => 'Retry';

  @override
  String get searchSuggestionsTitle => 'Suggestions';

  @override
  String get searchSuggestionsFailed => 'Couldn\'t load suggestions';

  @override
  String get searchSuggestionsEmpty =>
      'No suggestions. You can search directly.';

  @override
  String get searchHint => 'Search videos, uploaders, anime';

  @override
  String get searchClearInput => 'Clear input';

  @override
  String get searchAction => 'Search';

  @override
  String get searchSortTitle => 'Sort By';

  @override
  String get searchSortClose => 'Close sorting';

  @override
  String get searchFilterButton => 'Filter';

  @override
  String searchFilterRemove(String label) {
    return 'Remove filter: $label';
  }

  @override
  String get searchDatePickHelp => 'Select publication date';

  @override
  String get searchDateConfirm => 'OK';

  @override
  String get searchFilterTitle => 'Search Filters';

  @override
  String get searchFilterClose => 'Close filters';

  @override
  String get searchFilterGroupSort => 'Sort';

  @override
  String get searchFilterGroupDuration => 'Duration';

  @override
  String get searchFilterGroupPublished => 'Published';

  @override
  String get searchFilterGroupVideoZone => 'Category';

  @override
  String get searchFilterGroupArticleZone => 'Article Category';

  @override
  String get searchFilterGroupUserType => 'User Type';

  @override
  String get searchFilterReset => 'Reset';

  @override
  String get searchFilterApply => 'Apply Filters';

  @override
  String searchSeeMore(String category) {
    return 'See more $category ›';
  }

  @override
  String get searchEnterProfile => 'Open profile ›';

  @override
  String searchUserStats(String fans, String videos) {
    return 'Followers: $fans  ·  Videos: $videos';
  }

  @override
  String get searchSeeAllUploads => 'See all their videos ›';

  @override
  String searchScore(String score) {
    return '$score pts';
  }

  @override
  String searchArticleStats(String views, String likes, String replies) {
    return '$views reads · $likes likes · $replies comments';
  }

  @override
  String get searchReadArticle => 'Read Article';

  @override
  String get searchRefreshTooltip => 'Refresh search results';

  @override
  String get searchPromptEmpty => 'Enter a keyword to start searching';

  @override
  String get searchFailed => 'Search failed. Please try again.';

  @override
  String get searchNoResultsAll =>
      'No related content found. Try other keywords or filters.';

  @override
  String searchNoResultsCategory(String category) {
    return 'No related $category found. Try other keywords or filters.';
  }

  @override
  String get searchNextPageFailed => 'Couldn\'t load the next page';

  @override
  String get searchLoadMore => 'Load more';

  @override
  String get searchEndReached => 'You\'ve reached the end';

  @override
  String get searchCategoryAll => 'All';

  @override
  String get searchCategoryVideo => 'Video';

  @override
  String get searchCategoryAnime => 'Anime';

  @override
  String get searchCategoryFilm => 'Film & TV';

  @override
  String get searchCategoryLive => 'Live';

  @override
  String get searchCategoryArticle => 'Articles';

  @override
  String get searchCategoryUser => 'Users';

  @override
  String get searchOrderRelevance => 'Best Match';

  @override
  String get searchOrderViews => 'Most Views';

  @override
  String get searchOrderLatest => 'Newest';

  @override
  String get searchOrderDanmaku => 'Most Danmaku';

  @override
  String get searchOrderFavorites => 'Most Favorites';

  @override
  String get searchOrderReads => 'Most Reads';

  @override
  String get searchOrderLikes => 'Most Likes';

  @override
  String get searchOrderComments => 'Most Comments';

  @override
  String get searchOrderFansDescending => 'Followers: High to Low';

  @override
  String get searchOrderFansAscending => 'Followers: Low to High';

  @override
  String get searchOrderLevelDescending => 'Level: High to Low';

  @override
  String get searchOrderLevelAscending => 'Level: Low to High';

  @override
  String get searchDurationAny => 'Any Length';

  @override
  String get searchDurationUnderTen => 'Under 10 min';

  @override
  String get searchDurationTenToThirty => '10–30 min';

  @override
  String get searchDurationThirtyToSixty => '30–60 min';

  @override
  String get searchDurationOverSixty => 'Over 60 min';

  @override
  String get searchUserTypeAny => 'All Users';

  @override
  String get searchUserTypeUploader => 'Uploaders';

  @override
  String get searchUserTypeOrdinary => 'Regular Users';

  @override
  String get searchUserTypeVerified => 'Verified Users';

  @override
  String get searchZoneAny => 'All Categories';

  @override
  String get searchZoneAnimation => 'Animation';

  @override
  String get searchZoneAnime => 'Anime';

  @override
  String get searchZoneChineseAnimation => 'Chinese Animation';

  @override
  String get searchZoneMusic => 'Music';

  @override
  String get searchZoneDance => 'Dance';

  @override
  String get searchZoneGaming => 'Gaming';

  @override
  String get searchZoneKnowledge => 'Knowledge';

  @override
  String get searchZoneTechnology => 'Technology';

  @override
  String get searchZoneSports => 'Sports';

  @override
  String get searchZoneCars => 'Cars';

  @override
  String get searchZoneLife => 'Life';

  @override
  String get searchZoneFood => 'Food';

  @override
  String get searchZoneAnimals => 'Animals';

  @override
  String get searchZoneRemix => 'Remix';

  @override
  String get searchZoneFashion => 'Fashion';

  @override
  String get searchZoneNews => 'News';

  @override
  String get searchZoneEntertainment => 'Entertainment';

  @override
  String get searchZoneFilmAndTv => 'Film & TV';

  @override
  String get searchZoneDocumentary => 'Documentary';

  @override
  String get searchZoneMovies => 'Movies';

  @override
  String get searchZoneTelevision => 'TV Shows';

  @override
  String get searchZoneInterests => 'Interests';

  @override
  String get searchZoneLightNovels => 'Light Novels';

  @override
  String get searchZoneNotes => 'Notes';

  @override
  String get searchPeriodAny => 'Any Time';

  @override
  String get searchPeriodDay => 'Past Day';

  @override
  String get searchPeriodWeek => 'Past Week';

  @override
  String get searchPeriodHalfYear => 'Past 6 Months';

  @override
  String get searchPeriodCustomRange => 'Custom Dates';

  @override
  String get imageViewerSessionChanged =>
      'The account session changed. Please reload the image.';

  @override
  String get imageViewerOriginalUnknown =>
      'The original size is unknown or exceeds the automatic loading limit. Please view it manually.';

  @override
  String get imageViewerLoadCancelled => 'Image loading was cancelled';

  @override
  String get imageViewerOriginalTooLarge =>
      'The original image exceeds the safe loading limit (32 MiB / about 67.11 megapixels). Please view it on the official page.';

  @override
  String get imageViewerPreviewTooLarge =>
      'The preview image exceeds the safe loading limit (32 MiB / about 67.11 megapixels). Please view it on the official page.';

  @override
  String get imageViewerOriginalTimeout =>
      'Loading the original image timed out. Please try again.';

  @override
  String get imageViewerPreviewTimeout =>
      'Loading the preview image timed out. Please try again.';

  @override
  String get imageViewerOriginalDownloadFailed =>
      'Couldn\'t download the original image. Please try again.';

  @override
  String get imageViewerPreviewDownloadFailed =>
      'Couldn\'t download the preview image. Please try again.';

  @override
  String get imageViewerOriginalUnreadable =>
      'Couldn\'t read the original image. Please try again.';

  @override
  String get imageViewerPreviewUnreadable =>
      'Couldn\'t read the preview image. Please try again.';

  @override
  String imageViewerSaved(String path) {
    return 'Saved to $path';
  }

  @override
  String get imageViewerCopied => 'Image copied to clipboard';

  @override
  String get imageViewerSaveTimeout =>
      'Saving timed out. Check your system pictures folder first.';

  @override
  String get imageViewerCopyTimeout =>
      'Copying timed out. Try pasting to confirm the result.';

  @override
  String get imageViewerSaveFailed =>
      'Couldn\'t save the image. Check folder permissions and free space, then try again.';

  @override
  String get imageViewerCopyFailed =>
      'Couldn\'t copy the image. Please try again.';

  @override
  String get miscPageNotFound => 'Page not found';

  @override
  String get miscSidebarSaveFailed =>
      'Couldn\'t save the sidebar setting. Please try again.';

  @override
  String get miscOpenLinkFailed =>
      'Couldn\'t open the link. Please try again later.';

  @override
  String get miscFeaturedUnavailable => 'The Featured service is unavailable';

  @override
  String get miscVideoAddressInvalid => 'Invalid video address';

  @override
  String get miscHistoryLoginPrompt => 'Sign in to view your watch history';

  @override
  String get miscSignInAction => 'Sign In';

  @override
  String get miscOfflineServiceMissing => 'Offline playback isn\'t configured';

  @override
  String get miscCourseAddressInvalid => 'Invalid course address';

  @override
  String get miscCinemaAddressInvalid => 'Invalid movie or series address';

  @override
  String get miscCoursePlaybackMissing => 'Course playback isn\'t configured';

  @override
  String get miscCinemaPlaybackMissing =>
      'Movie and series playback isn\'t configured';

  @override
  String get miscLivePlaybackMissing => 'Live playback isn\'t configured';

  @override
  String get miscUserAddressInvalid => 'Invalid user address';

  @override
  String get miscLiveRoomTitle => 'Live Room';

  @override
  String get miscDynamicImagesLabel => 'Feed images';

  @override
  String get miscImagesLabel => 'Images';

  @override
  String get miscWatchLaterIncomplete =>
      'The Watch Later list is incomplete. Please refresh.';

  @override
  String get miscErrConnectionTimeout =>
      'Connection timed out. Please try again later.';

  @override
  String get miscErrNetworkUnreachable =>
      'Couldn\'t reach Bilibili. Check your network and try again.';

  @override
  String get miscErrContentNotFound => 'The requested content doesn\'t exist';

  @override
  String get miscErrServiceUnavailable =>
      'The service is temporarily unavailable. Please try again later.';

  @override
  String get miscErrUnsupportedStatus =>
      'The service returned an unsupported status. Please try again later.';

  @override
  String get miscErrLoginRequired =>
      'Sign-in is required, or your sign-in has expired';

  @override
  String get miscErrChargingExclusive =>
      'This is a charging-exclusive video, and this account doesn\'t have the full playback content. Sign in with an account that has the required charging tier, or subscribe on the official Bilibili website and try again. For previews, visit the official website.';

  @override
  String get miscErrPaidVideo =>
      'This is a paid video, and this account doesn\'t have the full playback content. Sign in with an account that has purchased it, or purchase it on the official Bilibili website and try again. For previews, visit the official website.';

  @override
  String get miscErrNoWatchPermission =>
      'This account doesn\'t have permission to watch this, or the content is region-restricted';

  @override
  String get miscErrCoinVerification =>
      'Couldn\'t complete the coin security check. Please try again later.';

  @override
  String get miscErrVerificationRequired =>
      'This request needs security verification. Complete it on the official Bilibili website and try again.';

  @override
  String miscErrRateLimitedRetry(int seconds) {
    return 'The request was rate limited or flagged. Wait $seconds seconds and try again. If it persists, check your sign-in and verification status on the official Bilibili website.';
  }

  @override
  String get miscErrRateLimited =>
      'The request was rate limited or flagged. Please try again later. If it persists, check your sign-in and verification status on the official Bilibili website.';

  @override
  String get miscErrVideoNotFound =>
      'The video doesn\'t exist or has been deleted';

  @override
  String get miscErrUnsupportedData =>
      'The service returned unsupported data. Please try again later.';

  @override
  String get miscErrCoinBanned =>
      'Your account has been suspended and can\'t give coins';

  @override
  String get miscErrCoinInsufficient => 'Not enough coins';

  @override
  String get miscErrCoinVideoMissing =>
      'The video doesn\'t exist, so coins can\'t be given';

  @override
  String get miscErrCoinSelf => 'You can\'t give coins to your own video';

  @override
  String get miscErrCoinLimitInvalid =>
      'The selected number of coins isn\'t allowed for this video';

  @override
  String get miscErrCoinTooFast =>
      'Coins were given too quickly. Please try again later.';

  @override
  String get miscErrCoinMaxed => 'This video has reached its coin limit';

  @override
  String miscErrCoinFailedCode(int code) {
    return 'Couldn\'t give coins (Bilibili error code $code)';
  }

  @override
  String get miscErrCoinUnavailable =>
      'Giving coins is unavailable right now. Please try again later.';

  @override
  String get miscErrContentUnavailable =>
      'This content is unavailable. Please try again later.';

  @override
  String get miscWindowMinimize => 'Minimize';

  @override
  String get miscWindowRestore => 'Restore';

  @override
  String get miscWindowMaximize => 'Maximize';

  @override
  String get miscWindowClose => 'Close window';

  @override
  String get miscWindowPin => 'Pin on top';

  @override
  String get miscWindowUnpin => 'Unpin';

  @override
  String get miscWindowMiniPlayer => 'Mini player';

  @override
  String get miscMediaChannelName => 'Video Playback';

  @override
  String get miscMediaChannelDescription =>
      'Playback status and media controls';

  @override
  String get miscMediaRewind10 => 'Rewind 10 seconds';

  @override
  String get miscMediaForward10 => 'Forward 10 seconds';

  @override
  String get miscMediaPlaybackFailed => 'Video playback failed';

  @override
  String get miscDownloadDirMissing => 'The download folder no longer exists';

  @override
  String get miscDownloadDirOpenFailed => 'Couldn\'t open the download folder';

  @override
  String get miscDownloadDirAccessFailed =>
      'Couldn\'t access the download folder';

  @override
  String miscPickerTooMany(int limit) {
    return 'You can add up to $limit images this time. Please choose again.';
  }

  @override
  String get miscPickerTooBig => 'Each image must be 10 MB or smaller';

  @override
  String get miscPickerEmptyOrTooBig =>
      'The image is empty or larger than 10 MB';

  @override
  String get miscPickerBadFormat => 'Please choose a JPG, PNG or GIF image';

  @override
  String get miscPickerDimensionsTooLarge =>
      'The image dimensions are too large. Please shrink it and add it again.';

  @override
  String get miscPickerWindowUnknown =>
      'Couldn\'t determine the picker window. Please reopen the page.';

  @override
  String get miscPickerReadFailed => 'Couldn\'t read the selected images';

  @override
  String get miscLogNameInvalid => 'Invalid log file name';

  @override
  String get miscLogLocationMissing =>
      'No save location was provided for the log';

  @override
  String get miscCaptchaExpired =>
      'Verification timed out. Please close and try again.';

  @override
  String get miscCaptchaLoadTimeout =>
      'The captcha timed out while loading. Please close and try again.';

  @override
  String get miscCaptchaLoadFailed =>
      'Couldn\'t load the human verification. Please close and try again.';

  @override
  String get miscCaptchaTitle => 'Security Verification';

  @override
  String get miscCaptchaClose => 'Close security verification';

  @override
  String get miscWebLoginTimeout =>
      'The sign-in page timed out. Please close and try again.';

  @override
  String get miscWebLoginWebViewIncomplete =>
      'The system WebView can\'t read the full session. Update it and try again, or sign in with a QR code.';

  @override
  String get miscWebLoginWindowFailedWindows =>
      'Couldn\'t create the web sign-in window. Install or update Microsoft Edge WebView2 Runtime, or sign in with a QR code.';

  @override
  String get miscWebLoginOpenFailed =>
      'Couldn\'t open web sign-in. Try again or sign in with a QR code.';

  @override
  String get miscWebLoginSessionFailed =>
      'Couldn\'t read the web sign-in session. Try again or sign in with a QR code.';

  @override
  String get miscWebLoginPageFailed =>
      'The sign-in page failed to load. Check your network and try again.';

  @override
  String get miscWebLoginTitle => 'Sign In on the Bilibili Website';

  @override
  String get miscWebLoginClose => 'Close web sign-in';

  @override
  String get miscWebLoginReopen => 'Reopen sign-in page';

  @override
  String get miscMouseBackButton => 'Mouse side button (Back)';

  @override
  String get miscMouseForwardButton => 'Mouse side button (Forward)';

  @override
  String get playbackYes => 'Yes';

  @override
  String get playbackNo => 'No';

  @override
  String get playbackPlay => 'Play';

  @override
  String get playbackPause => 'Pause';

  @override
  String get playbackLive => 'Live';

  @override
  String get playbackListenVideo => 'Listen to Video';

  @override
  String get playbackAudioVideo => 'Audio & video';

  @override
  String get playbackPlayMode => 'Playback mode';

  @override
  String get playbackInfoCopied => 'Playback information copied';

  @override
  String get playbackInfoCopyFailed => 'Copy failed. Please try again.';

  @override
  String get playbackInfoNoSession => 'No playback session';

  @override
  String get playbackInfoWaiting => 'Waiting for playback information…';

  @override
  String get playbackInfoSummaryLoaded =>
      'Refreshes about every second · Unavailable values show as —';

  @override
  String get playbackInfoSummaryEmpty => 'No media loaded';

  @override
  String get playbackInfoNotes =>
      'Frame rates are player estimates; cache speed is not total network speed. A/V offset is the audio clock minus the video clock; a positive value means audio leads. Dropped-frame counts reset when the media source is rebuilt.';

  @override
  String get playbackInfoTitle => 'Live Playback Information';

  @override
  String get playbackInfoCopyAll => 'Copy all';

  @override
  String playbackInfoCopyRow(String label, String value) {
    return '$label: $value';
  }

  @override
  String get playbackInfoSectionPlayback => 'Playback State';

  @override
  String get playbackInfoBackend => 'Playback backend';

  @override
  String get playbackInfoStatus => 'Status';

  @override
  String get playbackInfoIntent => 'Playback intent';

  @override
  String get playbackInfoMediaType => 'Media type';

  @override
  String get playbackInfoCurrentQuality => 'Current quality';

  @override
  String get playbackInfoPosition => 'Position';

  @override
  String get playbackInfoDuration => 'Media duration';

  @override
  String get playbackInfoRate => 'Playback speed';

  @override
  String get playbackInfoVolume => 'Player volume';

  @override
  String get playbackInfoBufferSeek => 'Buffering / seeking';

  @override
  String get playbackInfoSectionVideo => 'Video & Output';

  @override
  String get playbackInfoVideoCodec => 'Video codec';

  @override
  String get playbackInfoHwDecoder => 'Hardware decoder in use';

  @override
  String get playbackInfoSoftwareDecode => 'Software decoding';

  @override
  String get playbackInfoDecodedSize => 'Decoded size';

  @override
  String get playbackInfoDisplaySize => 'Display size';

  @override
  String get playbackInfoOutputSize => 'Output size';

  @override
  String get playbackInfoSourceFps => 'Source frame rate';

  @override
  String get playbackInfoFilterFps => 'Filter output frame rate (estimated)';

  @override
  String get playbackInfoVideoBitrateLive => 'Video bitrate (live)';

  @override
  String get playbackInfoVideoBitrateNominal => 'Video bitrate (nominal)';

  @override
  String get playbackInfoPixelFormat => 'Pixel format';

  @override
  String get playbackInfoHwPixelFormat => 'Hardware decode pixel format';

  @override
  String get playbackInfoColorMatrix => 'Color matrix';

  @override
  String get playbackInfoColorLevels => 'Color range';

  @override
  String get playbackInfoColorPrimaries => 'Color primaries';

  @override
  String get playbackInfoTransfer => 'Transfer function';

  @override
  String get playbackInfoVideoOutput => 'Video output';

  @override
  String get playbackInfoVideoDecodedOutput => 'Video decoded / output';

  @override
  String get playbackInfoSectionAudio => 'Audio';

  @override
  String get playbackInfoAudioCodec => 'Audio codec';

  @override
  String get playbackInfoAudioBitrateLive => 'Audio bitrate (live)';

  @override
  String get playbackInfoAudioBitrateNominal => 'Audio bitrate (nominal)';

  @override
  String get playbackInfoSampleRate => 'Sample rate';

  @override
  String get playbackInfoChannels => 'Channels';

  @override
  String get playbackInfoEqGain => 'Equalizer gain';

  @override
  String get playbackInfoRequestedAudioOutput => 'Requested audio output';

  @override
  String get playbackInfoAudioOutput => 'Audio output';

  @override
  String get playbackInfoOpenSlRequested => 'OpenSL ES requested mode';

  @override
  String get playbackInfoOpenSlActual => 'OpenSL ES actual mode';

  @override
  String get playbackInfoNotApplicable => 'Not applicable';

  @override
  String get playbackInfoAudioProcessor => 'Audio processor';

  @override
  String get playbackInfoAudioDecoder => 'Audio decoder';

  @override
  String get playbackInfoTrackFormat => 'Track format';

  @override
  String get playbackInfoAudioOutputFormat => 'Audio output format';

  @override
  String get playbackInfoAudioTransport => 'Audio transport';

  @override
  String get playbackInfoAppleJoc => 'Apple system-rendered JOC';

  @override
  String get playbackInfoPassthrough => 'Compressed bitstream passthrough';

  @override
  String get playbackInfoAudioDecoded => 'Audio decoded';

  @override
  String get playbackInfoSectionCache => 'Cache & Sync';

  @override
  String get playbackInfoBufferedTo => 'Buffered to';

  @override
  String get playbackInfoBufferAhead => 'Forward buffer (from position)';

  @override
  String get playbackInfoCacheDuration => 'Native cache duration';

  @override
  String get playbackInfoCacheSize => 'Forward cache size';

  @override
  String get playbackInfoCacheSpeed => 'Cache read speed';

  @override
  String get playbackInfoAvSync => 'A/V offset (A−V)';

  @override
  String get playbackInfoAudioClock => 'Audio clock';

  @override
  String get playbackInfoVideoClock => 'Video clock';

  @override
  String get playbackInfoFrameDrops => 'Output dropped frames (total)';

  @override
  String get playbackInfoDecoderDrops => 'Decoder dropped frames (total)';

  @override
  String get playbackPhaseIdle => 'Idle';

  @override
  String get playbackPhaseOpening => 'Loading';

  @override
  String get playbackPhaseReady => 'Ready';

  @override
  String get playbackPhasePlaying => 'Playing';

  @override
  String get playbackPhasePaused => 'Paused';

  @override
  String get playbackPhaseBuffering => 'Buffering';

  @override
  String get playbackPhaseEnded => 'Ended';

  @override
  String get playbackPhaseFailed => 'Playback failed';

  @override
  String get playbackPhaseClosed => 'Closed';

  @override
  String get playbackClose => 'Close';

  @override
  String get playbackOff => 'Off';

  @override
  String get playbackRestoreAuto => 'Restore automatic';

  @override
  String get playbackQualityTitle => 'Quality';

  @override
  String get playbackQualityDolbyVision => 'Dolby Vision';

  @override
  String playbackLabelAiTranslated(String label) {
    return '$label · AI translation';
  }

  @override
  String get playbackAudioLossless => 'Hi-Res / FLAC Lossless';

  @override
  String get playbackAudioDolby => 'Dolby Audio';

  @override
  String playbackAudioDefaultSuffix(String label) {
    return '$label (Default)';
  }

  @override
  String get playbackModePause => 'Pause when finished';

  @override
  String get playbackModeContinuous => 'Play continuously';

  @override
  String get playbackModeListLoop => 'Loop list';

  @override
  String get playbackModeSingleLoop => 'Loop single episode';

  @override
  String get playbackNormStandard => 'Standard';

  @override
  String get playbackNormHighDynamic => 'High dynamic';

  @override
  String get playbackLiveStreamAuto => 'Automatic (API order)';

  @override
  String get playbackLiveQualityNetwork => 'Follow network (default)';

  @override
  String get playbackLiveQualitySmooth => 'Smooth';

  @override
  String get playbackLiveQualityHd => 'HD';

  @override
  String get playbackLiveQualityUhd => 'Ultra HD';

  @override
  String get playbackLiveQualityBluRay => 'Blu-ray';

  @override
  String get playbackLiveQualityOriginal => 'Original';

  @override
  String get playbackLiveQualityDolby => 'Dolby';

  @override
  String get playbackLiveLineMain => 'Main line';

  @override
  String playbackLiveLineBackup(int line) {
    return 'Backup line $line';
  }

  @override
  String get playbackSponsorAd => 'Sponsored ads';

  @override
  String get playbackSponsorIntro => 'Intro';

  @override
  String get playbackSponsorOutro => 'Outro';

  @override
  String get playbackSponsorSelfPromo => 'Self-promotion';

  @override
  String get playbackSponsorInteraction => 'Interaction reminder';

  @override
  String get playbackSponsorPreview => 'Preview';

  @override
  String get playbackFontInterface => 'Follow interface font';

  @override
  String get playbackFontSystem => 'System default';

  @override
  String get playbackFontDouyin => 'Douyin Sans';

  @override
  String get playbackFontInstalled => 'Installed font';

  @override
  String get playbackSettingsSaveFailed =>
      'Unable to save settings. Please try again.';

  @override
  String get playbackSettingsTitle => 'Player Settings';

  @override
  String get playbackSettingsTabPlayback => 'Playback';

  @override
  String get playbackSettingsTabDanmaku => 'Danmaku';

  @override
  String get playbackSettingsTabSubtitle => 'Subtitles';

  @override
  String get playbackSettingsTabSponsor => 'SponsorBlock';

  @override
  String get playbackSettingsAutoPlay => 'Autoplay';

  @override
  String get playbackSettingsSkipOfficial => 'Auto-skip official intro / outro';

  @override
  String get playbackSettingsSkipOfficialHint =>
      'For anime, Chinese animation and series. When SponsorBlock auto-skips intros and outros, official ranges take priority and community data is used when they are missing.';

  @override
  String get playbackSettingsFeaturedLoop =>
      'Featured always loops a single episode.';

  @override
  String get playbackSettingsPinchShrink => 'Pinch to shrink video (0.75–2x)';

  @override
  String get playbackSettingsFullscreenSwipe =>
      'Swipe in the middle to toggle fullscreen';

  @override
  String get playbackSettingsGestureReverse => 'Reverse fullscreen gesture';

  @override
  String get playbackSettingsSwipeControls =>
      'Swipe to adjust brightness and volume (brightness left, volume right)';

  @override
  String get playbackSettingsCollapsedProgress =>
      'Show bottom progress bar when controls are hidden';

  @override
  String get playbackSettingsResume =>
      'Remember playback progress (local first, cloud as backup)';

  @override
  String get playbackSettingsHighEnergy =>
      'High-energy progress bar (hidden when chapters exist)';

  @override
  String get playbackSettingsDefaultQuality => 'Default video quality';

  @override
  String get playbackSettingsDefaultLiveQuality => 'Default live quality';

  @override
  String get playbackSettingsLiveQualityHint =>
      'Applies to newly opened live rooms. Automatic lets the server choose the quality; permissions and stream limits still apply. Manual choices in the current room are unchanged.';

  @override
  String get playbackSettingsLiveStream => 'Live stream preference';

  @override
  String get playbackSettingsAudioQuality => 'Preferred audio quality';

  @override
  String get playbackSettingsDefaultRate => 'Default playback speed';

  @override
  String get playbackSettingsNormalization => 'Volume normalization';

  @override
  String get playbackSettingsNormalizationHint =>
      'For regular videos and films; takes effect immediately. Standard suits everyday viewing; High dynamic is quieter and suits quiet environments. Original sound is kept when no valid loudness data exists.';

  @override
  String get playbackSettingsDefaultVolume => 'Default volume';

  @override
  String get playbackSettingsDefaultsHint =>
      'Default quality, autoplay and resume apply to newly opened on-demand content. New live rooms start playing automatically. Speed and volume changed on the playback page carry over to later playback in this session and reset to defaults after a restart. If not changed on the playback page, changing the defaults also applies to current playback.';

  @override
  String get playbackSettingsSubtitlesDefault => 'Turn on subtitles by default';

  @override
  String get playbackSettingsSubtitleFont => 'Subtitle font';

  @override
  String get playbackSettingsSubtitleSize => 'Subtitle size';

  @override
  String get playbackSettingsBackgroundOpacity => 'Background opacity';

  @override
  String get playbackSettingsBottomPadding => 'Bottom distance';

  @override
  String get playbackSettingsSubtitleHint =>
      'The first available subtitle is selected automatically; use the control bar to switch language or turn them off.';

  @override
  String get playbackSettingsSkipMode => 'Skip mode';

  @override
  String get playbackSettingsSkipManual => 'Prompt and skip manually';

  @override
  String get playbackSettingsSkipAuto => 'Skip automatically';

  @override
  String get playbackSettingsSkipButtonPadding => 'Skip button bottom distance';

  @override
  String get playbackSettingsSponsorHint =>
      'When enabled, community segments for the current BV / CID are requested from bsbsb.top. No account cookie is sent, skip counts are not reported, and no segments are submitted. Segments you skipped and then rewatched manually are not skipped again.';

  @override
  String get playbackApply => 'Apply';

  @override
  String get playbackSaving => 'Saving…';

  @override
  String get playbackRetry => 'Retry';

  @override
  String get playbackBack => 'Back';

  @override
  String get playbackReload => 'Reload';

  @override
  String get playbackReloadLive => 'Reload live stream';

  @override
  String get playbackSpeed => 'Playback speed';

  @override
  String get playbackVolume => 'Volume';

  @override
  String playbackVolumePercent(int value) {
    return 'Volume $value%';
  }

  @override
  String playbackBrightnessPercent(int value) {
    return 'Brightness $value%';
  }

  @override
  String get playbackBrightnessFailed => 'Couldn\'t adjust brightness';

  @override
  String get playbackVolumeFailed => 'Couldn\'t adjust volume';

  @override
  String playbackSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String playbackMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get playbackCustom => 'Custom';

  @override
  String get playbackFullscreen => 'Fullscreen';

  @override
  String get playbackExitFullscreen => 'Exit fullscreen';

  @override
  String get playbackFullscreenPlayer => 'Fullscreen player';

  @override
  String get playbackVideoPlayer => 'Video player';

  @override
  String get playbackReturnExpandInfo =>
      'Return to the playback page and expand info';

  @override
  String get playbackReturnVideo => 'Back to video';

  @override
  String get playbackGoHome => 'Go to home';

  @override
  String get playbackOpenDetails => 'Open video details';

  @override
  String get playbackHideOverlays => 'Hide video info and interaction buttons';

  @override
  String get playbackShowOverlays => 'Show video info and interaction buttons';

  @override
  String get playbackLiveNow => 'Live';

  @override
  String get playbackPlayerTitle => 'Player';

  @override
  String get playbackRestorePicture => 'Reset picture';

  @override
  String playbackRateHolding(String rate) {
    return 'Hold speed ${rate}x';
  }

  @override
  String playbackRateFixed(String rate) {
    return 'Locked speed ${rate}x';
  }

  @override
  String playbackRateCurrent(String rate) {
    return 'Playback speed ${rate}x';
  }

  @override
  String get playbackErrorOptions => 'Playback error options';

  @override
  String playbackSkipSponsor(String label) {
    return 'Skip $label';
  }

  @override
  String get playbackSponsorMarked => 'marked segment';

  @override
  String get playbackSubtitleLoading => 'Loading subtitles…';

  @override
  String get playbackSubtitles => 'Subtitles';

  @override
  String get playbackSubtitlesOff => 'Turn off subtitles';

  @override
  String get playbackNoSubtitle => 'No subtitles';

  @override
  String get playbackNoSubtitleAvailable => 'No subtitles available';

  @override
  String get playbackSubtitleOffHint =>
      'Subtitles are off. Turn them on in the listening options.';

  @override
  String playbackJumpTo(String time, String text) {
    return 'Jump to $time, $text';
  }

  @override
  String get playbackDanmakuOff => 'Hide danmaku';

  @override
  String get playbackDanmakuOn => 'Show danmaku';

  @override
  String get playbackSendDanmaku => 'Send danmaku';

  @override
  String get playbackCloseSendWindow => 'Close send window';

  @override
  String get playbackCollapseDanmakuInput => 'Collapse danmaku input';

  @override
  String get playbackAudioQuality => 'Audio quality';

  @override
  String get playbackVideoQuality => 'Video quality';

  @override
  String get playbackVoiceTranslation => 'Voice translation';

  @override
  String get playbackVoiceOriginal => 'Original audio';

  @override
  String get playbackMoreOptions => 'More playback options';

  @override
  String get playbackCloseMoreOptions => 'Close more playback options';

  @override
  String playbackMoreQuality(String label) {
    return 'Quality $label';
  }

  @override
  String get playbackMoreQualityAuto => 'Quality Automatic';

  @override
  String playbackMoreAudioQuality(String label) {
    return 'Audio quality $label';
  }

  @override
  String playbackMoreLiveLine(String label) {
    return 'Live line $label';
  }

  @override
  String playbackMoreVoice(String label) {
    return 'Voice $label';
  }

  @override
  String get playbackLiveLines => 'Live lines';

  @override
  String get playbackSleepTimer => 'Sleep timer';

  @override
  String get playbackPreviousPart => 'Previous part';

  @override
  String get playbackPreviousEpisode => 'Previous episode';

  @override
  String get playbackNextEpisode => 'Next episode';

  @override
  String get playbackConfigPlayback => 'Playback settings';

  @override
  String get playbackConfigDanmaku => 'Danmaku settings';

  @override
  String get playbackConfigSubtitle => 'Subtitle style';

  @override
  String get playbackBackward10 => 'Back 10 seconds';

  @override
  String get playbackForward10 => 'Forward 10 seconds';

  @override
  String get playbackListenOptions => 'Listen to Video options';

  @override
  String get playbackAudioSwitching => 'Switching audio…';

  @override
  String get playbackAudioBuffering => 'Buffering audio…';

  @override
  String get playbackAudioListening => 'Listening · audio only';

  @override
  String get playbackAudioPaused => 'Paused · audio only';

  @override
  String playbackViewersWatching(String viewers) {
    return '$viewers watching';
  }

  @override
  String get playbackPin => 'Pin on top';

  @override
  String get playbackUnpin => 'Unpin from top';

  @override
  String get playbackMiniPlayer => 'Mini player';

  @override
  String get playbackRestorePlayer => 'Restore playback page';

  @override
  String get playbackCloseMini => 'Close mini player';

  @override
  String get playbackResizeMini => 'Resize mini player';

  @override
  String get playbackExitListenFirst =>
      'Exit Listen to Video before opening the mini player';

  @override
  String get playbackPipDenied =>
      'The system did not allow picture-in-picture. Check the app\'s window permission.';

  @override
  String playbackMiniOpenFailed(String error) {
    return 'Unable to open the mini player: $error';
  }

  @override
  String playbackMiniRestoreFailed(String error) {
    return 'Unable to restore the window: $error';
  }

  @override
  String get playbackChapters => 'Video chapters';

  @override
  String get playbackPreviewLoading => 'Loading preview…';

  @override
  String get playbackRecovering => 'Recovering playback…';

  @override
  String get playbackPreparing => 'Preparing audio and video…';

  @override
  String get playbackBuffering => 'Buffering…';

  @override
  String get playbackLiveQualityAndLine => 'Live quality and line';

  @override
  String get playbackLiveStreamAndLine => 'Live stream and line';

  @override
  String get playbackLiveContentChanged =>
      'Playback content changed. Close and choose again.';

  @override
  String get playbackLivePreferenceSaveFailed =>
      'Unable to save preference. Please try again.';

  @override
  String playbackLiveCurrent(String quality, String stream) {
    return 'Current $quality · $stream';
  }

  @override
  String get playbackLiveStream => 'Live stream';

  @override
  String get playbackLiveStreamHint =>
      'H.264 has the best compatibility; HEVC / AV1 may save bandwidth, but actual decoding depends on your device.';

  @override
  String get playbackLiveCdn => 'CDN line';

  @override
  String get playbackLiveRemember => 'Remember live stream preference';

  @override
  String get playbackLiveRememberHint =>
      'New rooms prefer the selected combination and fall back automatically when it is missing';

  @override
  String playbackLiveSaved(String label) {
    return 'Saved: $label';
  }

  @override
  String get playbackLiveRememberNote =>
      'Only protocol, format and codec are saved. Quality follows its own default setting, and the CDN line is provided live by each room.';

  @override
  String playbackSleepTimerTooltipActive(String time) {
    return 'Sleep timer: pauses in $time';
  }

  @override
  String playbackSleepTimerPausesAfter(String time) {
    return 'Pauses in $time';
  }

  @override
  String get playbackSleepTimerEndedTooltip => 'Timer ended, playback paused';

  @override
  String get playbackSleepTimerEndedPaused =>
      'Timer ended and playback was paused.';

  @override
  String get playbackSleepTimerActiveHint =>
      'A timer is active. Setting it again restarts the countdown from now.';

  @override
  String get playbackSleepTimerIdleHint => 'Pause playback when time is up.';

  @override
  String get playbackSleepTimerInvalid => 'Enter 1–1440 minutes';

  @override
  String get playbackSleepTimerDuration => 'Duration (minutes)';

  @override
  String get playbackSleepTimerNote =>
      'The timer is shared by this playback session. It keeps counting during continuous play, pauses and buffering, and is kept when you switch videos or Listen to Video. It is cancelled when all playback pages are closed or the app exits.';

  @override
  String get playbackSleepTimerCancel => 'Cancel timer';

  @override
  String get playbackSleepTimerStart => 'Start timer';

  @override
  String get playbackCast => 'Cast';

  @override
  String get playbackCastUnsupported => 'This content can\'t be cast yet';

  @override
  String get playbackCastResearch => 'Search again';

  @override
  String get playbackCastHint =>
      'Connect your TV and this device to the same local network, and turn on DLNA casting on the TV.';

  @override
  String get playbackCastTvDanmaku => 'TV danmaku (experimental)';

  @override
  String get playbackCastTvDanmakuHint =>
      'The TV fetches the video and danmaku and takes over continuous play. Cast again after switching.';

  @override
  String get playbackCastReconnect => 'Cast again with current settings';

  @override
  String get playbackCastPaused => 'Casting paused';

  @override
  String get playbackCastCasting => 'Casting';

  @override
  String get playbackCastResume => 'Resume';

  @override
  String get playbackCastStop => 'Stop casting';

  @override
  String get playbackCastSearching => 'Searching for devices…';

  @override
  String get playbackCastAvailable => 'Available devices';

  @override
  String get playbackCastLooking => 'Looking for nearby TVs or players';

  @override
  String get playbackCastNoDevice =>
      'No devices found. Check the TV\'s casting switch and search again.';

  @override
  String get playbackCastFooter =>
      'Compatible playback is used by default. This device pauses once connected; the TV keeps playing after you close this panel and can be controlled with the TV remote.';

  @override
  String get playbackCastContentChanged =>
      'Playback content or account changed. Close and reopen casting.';

  @override
  String get playbackCastSearchFailed =>
      'Device search failed. Check your network and try again.';

  @override
  String get playbackCastDanmakuUnconfirmed =>
      'Casting started, but the TV danmaku setting was not confirmed. Use the TV remote to adjust it.';

  @override
  String get playbackCastControlFailed =>
      'Casting action failed. Check the playback status on the TV and try again.';

  @override
  String get playbackHoldUnpinned => 'Speed unlocked';

  @override
  String get playbackHoldSwipeUnpin => 'Swipe up to unlock';

  @override
  String get playbackHoldRestored => 'Restored to 1.0x';

  @override
  String get playbackHoldSwipeRestore => 'Swipe up to restore 1.0x';

  @override
  String get playbackHoldPinned => 'Speed locked';

  @override
  String get playbackHoldSwipePin => 'Swipe up to lock speed';

  @override
  String get playbackInfoSourceOffline => 'Local offline';

  @override
  String get playbackInfoSourceDash => 'DASH separate audio and video';

  @override
  String get playbackInfoSourceProgressive => 'Progressive media';

  @override
  String get playbackInfoSourceHls => 'Live HLS';

  @override
  String get playbackInfoSourceFlv => 'Live FLV';

  @override
  String get playbackCloudReportFailed =>
      'Cloud progress report failed. Local progress is still saved.';

  @override
  String get playbackErrLocalPlayback =>
      'Local video playback failed. The file may not be decodable or accessible.';

  @override
  String get playbackErrLiveInterrupted =>
      'The live connection keeps dropping. Reload or switch lines.';

  @override
  String get playbackErrLiveStatusUnknown =>
      'Unable to confirm live status. Please reload.';

  @override
  String get playbackErrMediaInterrupted =>
      'Audio and video loading was interrupted. Reload or switch lines.';

  @override
  String get playbackErrOfflineDolbyVision =>
      'This device can\'t display the Dolby Vision format of this offline video correctly';

  @override
  String get playbackErrVideoFormat =>
      'This device can\'t display this video format correctly, and no compatible stream was available';

  @override
  String get playbackErrLocalCannotPlay =>
      'Unable to play the local video. The file may not be decodable or accessible.';

  @override
  String get playbackErrLocalCannotOpen =>
      'Unable to open the local video. Make sure the file exists and its format is supported.';

  @override
  String get playbackErrPrepareFailed =>
      'Playback preparation failed. Check your network and try again.';

  @override
  String get playbackMsgAudioFallback =>
      'The selected audio quality is unavailable. An available track is used.';

  @override
  String get playbackMsgLiveStreamFallback =>
      'This room doesn\'t offer the preferred live stream. An available combination is used.';

  @override
  String playbackMsgQualityFallback(String quality) {
    return 'That quality is unavailable. Switched to $quality.';
  }

  @override
  String playbackMsgLineFallback(String line) {
    return 'The selected live line is unavailable. Switched to $line.';
  }

  @override
  String get playbackMsgCompatibleStream =>
      'This device can\'t display the selected video format correctly. A compatible stream is used.';

  @override
  String get playbackMsgLocalProgressFailed =>
      'Unable to save local progress. Playback can continue.';

  @override
  String get playbackMsgCloudReadFailed =>
      'Unable to read cloud progress. Playing from the start.';

  @override
  String get playbackMsgCloudSeekFailed =>
      'Unable to resume from the cloud position. Continuing current playback.';

  @override
  String get playbackMsgNoSponsorSegments =>
      'No segments to skip in this video';

  @override
  String get playbackMsgSponsorUnavailable =>
      'SponsorBlock is temporarily unavailable. Playback is not affected.';

  @override
  String playbackMsgSkipped(String label) {
    return 'Skipped $label';
  }

  @override
  String get playbackMsgSkipFailed =>
      'Skip failed. You can adjust the progress manually.';

  @override
  String get playbackMsgDanmakuUnavailable =>
      'Danmaku is temporarily unavailable. Playback is not affected.';

  @override
  String get playbackMsgThumbnailUnavailable =>
      'Thumbnails are temporarily unavailable';

  @override
  String get playbackMsgSubtitleEmpty => 'This subtitle has nothing to display';

  @override
  String get playbackMsgSubtitleFailed =>
      'Subtitles failed to load. Select again to retry.';

  @override
  String get playbackFailRequestCancelled => 'Request cancelled';

  @override
  String get playbackFailLoginRequired => 'Please sign in first';

  @override
  String get playbackFailPreloadCancelled => 'Preload cancelled';

  @override
  String get playbackFailAdjacentMediaExpired =>
      'The adjacent media address has expired';

  @override
  String get playbackFailVoiceUnavailable =>
      'The selected voice is unavailable. Switch back to the original audio.';

  @override
  String get playbackFailOfflineNotConfigured =>
      'Offline playback service is not configured';

  @override
  String get playbackFailNotLive => 'The streamer is not live right now';

  @override
  String get playbackFailNoLiveStream => 'No usable live stream was found';

  @override
  String get playbackFailNoCastLiveStream =>
      'No castable H.264 live stream was found';

  @override
  String get playbackFailCastMissingId =>
      'This content is missing the video identifier needed for casting';

  @override
  String get playbackFailCastNoFullMedia =>
      'This content has no complete audio and video address for casting. Try another video.';

  @override
  String get playbackFailCastNoBiliInfo =>
      'This content is missing valid Bilibili casting information';

  @override
  String get playbackFailNoPreviewTrack =>
      'No usable preview video track was found';

  @override
  String get playbackFailNoMediaTracks =>
      'No usable video and audio tracks were found';

  @override
  String get playbackFailSourceNoVoice =>
      'The current playback source does not support voice selection';

  @override
  String get playbackFailSourceSwitched => 'Playback source switched';

  @override
  String get playbackFailOfflineIncomplete =>
      'Offline audio and video are incomplete. Please download again.';

  @override
  String get playbackFailOfflineIndexInvalid => 'Offline file index is invalid';

  @override
  String get playbackFailOfflineMergedIndexInvalid =>
      'Offline merged file index is invalid';

  @override
  String get playbackFailOfflineSubtitleIndexInvalid =>
      'Offline subtitle index is invalid';

  @override
  String get playbackFailOfflineFileCorrupt =>
      'Offline subtitle or danmaku file is corrupted';

  @override
  String get playbackFailOfflineReadFailed =>
      'Unable to read offline subtitles or danmaku';

  @override
  String get playbackFailDlnaSearch =>
      'Unable to search for cast devices. Check local network permission and connection.';

  @override
  String get playbackFailDlnaInterfaces =>
      'Unable to read local network interfaces. Check your network connection.';

  @override
  String get playbackFailDlnaNoTvDanmaku =>
      'The cast device does not support TV danmaku mode';

  @override
  String get playbackFailDlnaNoMediaUri =>
      'No castable media address was found';

  @override
  String get playbackFailDlnaNoDanmakuControl =>
      'The cast device does not support danmaku control';

  @override
  String get playbackFailDlnaConnect =>
      'Unable to connect to the cast device. Search again and retry.';

  @override
  String get playbackFailDlnaProtocol =>
      'The cast device protocol is not supported';

  @override
  String get playbackFailDlnaRejected =>
      'The device did not accept the cast action. Check the playback status on the TV and try again.';

  @override
  String get playbackFailDlnaUnrecognized =>
      'The cast device returned unrecognized data';

  @override
  String get playbackFailDlnaBadAddress => 'The cast device address is invalid';

  @override
  String get playbackFailDlnaTooLarge =>
      'The cast device response is too large';

  @override
  String get playbackFailDlnaRefused =>
      'The cast device refused the action. Check the device status and try again.';

  @override
  String get playbackFailDlnaTimeout =>
      'The cast device timed out. Check the TV\'s playback status and try again.';

  @override
  String get playbackFailDlnaUnreachable =>
      'Unable to connect to the cast device. Make sure it is on the same local network as this device.';

  @override
  String get playbackFailDlnaCancelled => 'Casting action cancelled';

  @override
  String get playbackFailCloudReport => 'Cloud progress report failed';

  @override
  String get playbackFailPreviewClosing =>
      'The video preview is still closing. Please try again shortly.';

  @override
  String get playbackFailPreviewRelease =>
      'The video preview could not be released. Restart the app and try again.';

  @override
  String get playbackFailDolbyAfterSwitch =>
      'Dolby audio opens after switching';

  @override
  String get playbackFailNoSeparateAudio =>
      'This content has no separate audio track. Return to video playback.';

  @override
  String get playbackFailNoVideoUrl => 'No video playback address was found';

  @override
  String get playbackFailNoAudioTrack => 'No on-demand audio track was found';

  @override
  String get playbackFailContentServiceMissing =>
      'Content playback service is not configured';

  @override
  String get playbackFailMissingContent => 'Playback content is missing';

  @override
  String get playbackFailOpenTimeout => 'Timed out opening media';

  @override
  String get settingsActionSave => 'Save';

  @override
  String get settingsActionClose => 'Close';

  @override
  String get settingsActionDone => 'Done';

  @override
  String get settingsActionRestoreDefault => 'Restore Default';

  @override
  String get settingsSaving => 'Saving…';

  @override
  String get settingsAppIconTitle => 'App Icon';

  @override
  String get settingsAppIconSwitchFailed =>
      'Couldn\'t change the app icon. Please try again.';

  @override
  String get settingsAppIconBiliSail => 'BiliSail';

  @override
  String get settingsAppIconBilibili => 'Pink Little TV';

  @override
  String get settingsAppIconLauncherHint =>
      'Changes the launcher icon. The system may show a prompt, and the home screen may take a moment to refresh.';

  @override
  String get settingsAppIconWindowsHint =>
      'Changes the window icon. EXE/MSI installs also update the running taskbar entry and existing Start menu entries. For MSIX, the system decides the taskbar icon; the Start menu and pinned icons stay unchanged. Other shortcuts are unchanged.';

  @override
  String get settingsAppIconWindowHint =>
      'Changes the icon of the running window; the system decides the taskbar icon. Installers, existing shortcuts and pinned icons stay unchanged.';

  @override
  String get settingsAppIconDockHint =>
      'Changes the running Dock icon and is reapplied after a restart. Finder and Launchpad icons stay unchanged.';

  @override
  String get settingsAppIconRestoreFailed =>
      'The icon couldn\'t be restored last time. Please choose an icon again.';

  @override
  String get settingsLogExportedTitle => 'Logs Exported';

  @override
  String settingsLogExportedPath(String path) {
    return 'Archive saved to:\n$path';
  }

  @override
  String get settingsLogLocationCopied => 'Location copied';

  @override
  String get settingsLogCopyLocation => 'Copy Location';

  @override
  String get settingsLogExporting => 'Exporting…';

  @override
  String get settingsLogExport => 'Export Logs';

  @override
  String get settingsLogExportFailedRetry =>
      'Couldn\'t export logs. Please try again later.';

  @override
  String get settingsLogExportFailedLocation =>
      'Couldn\'t export logs. Check the save location or storage permission and try again.';

  @override
  String get settingsLogExportFailedSpace =>
      'Couldn\'t export logs. Check the storage space and folder permissions and try again.';

  @override
  String get settingsCdnTileTitle => 'Video CDN';

  @override
  String settingsCdnTileCurrent(String name) {
    return 'Current: $name · Tap to choose and test speed';
  }

  @override
  String get settingsCdnDialogTitle => 'CDN Routes and Speed Test';

  @override
  String get settingsCdnDialogHint =>
      'Speed tests start automatically and use a little data. Each address reads at most 1 MiB and results are for reference only. Your choice applies the next time a playback source loads.';

  @override
  String settingsCdnTestingProgress(int completed, int total) {
    return 'Testing $completed/$total';
  }

  @override
  String get settingsCdnWaiting => 'Waiting to test';

  @override
  String get settingsCdnStopTest => 'Stop Test';

  @override
  String get settingsCdnRetest => 'Test Again';

  @override
  String get settingsCdnStopped => 'Stopped';

  @override
  String get settingsCdnTestStopped => 'Speed test stopped';

  @override
  String get settingsCdnFetchingSample => 'Getting the test video…';

  @override
  String get settingsCdnUnsupportedRoute =>
      'This video doesn\'t support this route';

  @override
  String get settingsCdnTesting => 'Testing…';

  @override
  String get settingsCdnDone => 'Speed test complete';

  @override
  String get settingsCdnAccountChanged => 'Account changed. Please test again.';

  @override
  String get settingsCdnFailed => 'Speed test failed. Please try again.';

  @override
  String get settingsCdnNotTested => 'Not tested';

  @override
  String get settingsCdnSampleFailed =>
      'Couldn\'t get the test video. Please try again.';

  @override
  String get settingsCdnCancelled => 'Speed test cancelled';

  @override
  String get settingsCdnUnsupportedUrl => 'This test address isn\'t supported';

  @override
  String settingsCdnHttpUnavailable(int status) {
    return 'Unavailable (HTTP $status)';
  }

  @override
  String get settingsCdnNoVideoDataRoute => 'This route returned no video data';

  @override
  String get settingsCdnInvalidSegment => 'Invalid speed test segment response';

  @override
  String get settingsCdnNoVideoData => 'No video data received';

  @override
  String get settingsCdnRedirectFailed => 'Speed test redirect failed';

  @override
  String get settingsCdnTimeout => 'Connection timed out';

  @override
  String get settingsCdnConnectFailed => 'Connection failed';

  @override
  String get settingsCdnAutomatic => 'Automatic (default)';

  @override
  String get settingsCdnPreferRegular => 'Prefer regular CDN';

  @override
  String get settingsCdnPreferTencent => 'Prefer Tencent Cloud';

  @override
  String get settingsCdnPreferHuawei => 'Prefer Huawei Cloud';

  @override
  String get settingsCdnPreferAlibaba => 'Prefer Alibaba Cloud';

  @override
  String get settingsCdnPreferBaidu => 'Prefer Baidu Cloud';

  @override
  String settingsCdnNodeAlibaba(String node) {
    return '$node (Alibaba Cloud)';
  }

  @override
  String settingsCdnNodeTencent(String node) {
    return '$node (Tencent Cloud)';
  }

  @override
  String settingsCdnNodeTencentVod(String node) {
    return '$node (Tencent Cloud VOD)';
  }

  @override
  String settingsCdnNodeHuawei(String node) {
    return '$node (Huawei Cloud)';
  }

  @override
  String settingsCdnNodeOverseas(String node) {
    return '$node (Overseas)';
  }

  @override
  String settingsCdnNodeAlibabaOverseas(String node) {
    return '$node (Alibaba Cloud Overseas)';
  }

  @override
  String settingsCdnNodeTencentOverseas(String node) {
    return '$node (Tencent Cloud Overseas)';
  }

  @override
  String settingsCdnNodeHuaweiOverseas(String node) {
    return '$node (Huawei Cloud Overseas)';
  }

  @override
  String settingsCdnNodeBilibiliOverseas(String node) {
    return '$node (Bilibili Overseas)';
  }

  @override
  String get settingsPlaybackCacheTitle => 'Playback Cache Size';

  @override
  String settingsPlaybackCacheSummary(
    int videoForward,
    int videoBackward,
    int liveForward,
  ) {
    return 'On-demand ahead $videoForward MiB · behind $videoBackward MiB\nLive ahead $liveForward MiB';
  }

  @override
  String get settingsPlaybackCacheVideoForward => 'On-demand Forward Cache';

  @override
  String get settingsPlaybackCacheVideoBackward => 'On-demand Backward Cache';

  @override
  String get settingsPlaybackCacheLiveForward => 'Live Forward Cache';

  @override
  String settingsPlaybackCacheRange(int min, int max) {
    return 'Enter a whole number from $min to $max';
  }

  @override
  String get settingsPlaybackModePause => 'Pause After Ending';

  @override
  String get settingsPlaybackModeContinuous => 'Continuous Play';

  @override
  String get settingsPlaybackModeListLoop => 'Loop List';

  @override
  String get settingsPlaybackModeSingleLoop => 'Loop Single';

  @override
  String get settingsAudioLossless => 'Hi-Res / FLAC Lossless';

  @override
  String get settingsAudioDolby => 'Dolby Audio';

  @override
  String settingsAudioDefaultLabel(String label) {
    return '$label (default)';
  }

  @override
  String get settingsLiveStreamAutomatic => 'Automatic (API order)';

  @override
  String get settingsDolbyVision => 'Dolby Vision';

  @override
  String get settingsDolby => 'Dolby';

  @override
  String get settingsLiveQualityNetwork => 'Follow network (default)';

  @override
  String get settingsLiveQualityAuto => 'Auto';

  @override
  String get settingsLiveQualitySmooth => 'Smooth';

  @override
  String get settingsLiveQualityHd => 'HD';

  @override
  String get settingsLiveQualityUhd => 'Ultra HD';

  @override
  String get settingsLiveQualityBluRay => 'Blu-ray';

  @override
  String get settingsLiveQualityOriginal => 'Original';

  @override
  String get settingsAudioDriverHintAuto =>
      'Tries OpenSL ES, AAudio and AudioTrack in order.';

  @override
  String get settingsAudioDriverHintOpenSl =>
      'Always uses OpenSL ES; you can adjust the performance mode below.';

  @override
  String get settingsAudioDriverHintAAudio =>
      'Always uses Android\'s native AAudio output.';

  @override
  String get settingsAudioDriverHintAudioTrack =>
      'Always uses the system AudioTrack output.';

  @override
  String get settingsAudioModeHintLatency =>
      'Prioritizes low latency; system audio effects may be limited.';

  @override
  String get settingsAudioModeHintNone =>
      'Allows device audio effects; try this if the speaker lacks bass.';

  @override
  String get settingsAudioModeHintLatencyEffects =>
      'Balances low latency and system audio effects, depending on device support.';

  @override
  String get settingsAudioModeHintPowerSaving =>
      'Prioritizes power saving and allows system audio effects.';

  @override
  String get settingsAudioModeHintInactive =>
      'Only applies when OpenSL ES is actually used.';

  @override
  String get settingsShortcutActionPlayPause => 'Play / Pause';

  @override
  String get settingsShortcutActionFullscreen => 'Toggle Fullscreen';

  @override
  String get settingsShortcutActionExitFullscreen => 'Exit Fullscreen';

  @override
  String get settingsShortcutActionFullWindow => 'Collapse / Expand Video Info';

  @override
  String get settingsShortcutActionSeekBack => 'Rewind';

  @override
  String get settingsShortcutActionSeekForward =>
      'Forward (hold for temporary speed)';

  @override
  String get settingsShortcutActionSeekLarge => 'Forward 90 Seconds';

  @override
  String get settingsShortcutActionVolumeUp => 'Volume Up';

  @override
  String get settingsShortcutActionVolumeDown => 'Volume Down';

  @override
  String get settingsShortcutActionVolumeUpTen => 'Volume Up 10%';

  @override
  String get settingsShortcutActionVolumeDownTen => 'Volume Down 10%';

  @override
  String get settingsShortcutActionMute => 'Mute / Unmute';

  @override
  String get settingsShortcutActionDanmaku => 'Show / Hide Danmaku';

  @override
  String get settingsShortcutActionComposeDanmaku => 'Type / Send Danmaku';

  @override
  String get settingsShortcutActionSubtitles => 'Turn Subtitles On / Off';

  @override
  String get settingsShortcutActionSlower => 'Slower Playback';

  @override
  String get settingsShortcutActionFaster => 'Faster Playback';

  @override
  String get settingsShortcutActionToggleRate => 'Toggle 1x / 2x Speed';

  @override
  String get settingsShortcutActionNormalRate => 'Set Speed to 1x';

  @override
  String get settingsShortcutActionDoubleRate => 'Set Speed to 2x';

  @override
  String get settingsShortcutActionPreviousPart => 'Previous Part';

  @override
  String get settingsShortcutActionNextPart => 'Next Part';

  @override
  String get settingsShortcutActionLikeVideo => 'Like / Unlike Video';

  @override
  String get settingsShortcutActionCoinVideo => 'Give Coins to Video';

  @override
  String get settingsShortcutActionFavoriteVideo => 'Favorite Video';

  @override
  String get settingsShortcutActionShareVideo => 'Share Video (Copy Link)';

  @override
  String get settingsShortcutActionToggleVideoDescription =>
      'Expand / Collapse Video Description';

  @override
  String get settingsShortcutActionToggleVideoComments =>
      'Open / Close Video Comments';

  @override
  String get settingsShortcutActionPreviousPlayback =>
      'Previous in Playback History';

  @override
  String get settingsShortcutActionNextPlayback => 'Next in Playback History';

  @override
  String get settingsShortcutActionReturnToBrowser =>
      'Return to Browsing from Playback';

  @override
  String get settingsShortcutActionSwitchPlaybackWindow =>
      'Switch Between Browse and Playback Windows';

  @override
  String get settingsShortcutActionToggleMaximized =>
      'Maximize / Restore Window';

  @override
  String get settingsShortcutActionToggleMiniPlayer =>
      'Enter / Exit Mini Player';

  @override
  String get settingsShortcutActionToggleSidebar => 'Collapse / Expand Sidebar';

  @override
  String get settingsShortcutActionBossKey => 'Boss Key';

  @override
  String get settingsShortcutActionNewTab => 'New Browse Tab';

  @override
  String get settingsShortcutActionCloseTab => 'Close Current Tab';

  @override
  String get settingsShortcutActionNextTab => 'Switch to Next Tab';

  @override
  String get settingsShortcutActionPreviousTab => 'Switch to Previous Tab';

  @override
  String get settingsShortcutActionRefresh => 'Refresh Current Page';

  @override
  String get settingsUpdateTimeout =>
      'Update check timed out. Please try again later.';

  @override
  String get settingsUpdateFailedRetry =>
      'Couldn\'t check for updates. Please try again later.';

  @override
  String get settingsUpdateFailedNetwork =>
      'Couldn\'t check for updates. Please check your network connection.';

  @override
  String get settingsUpdateCancelled => 'Update check cancelled';

  @override
  String get settingsUpdateRateLimited =>
      'GitHub requests are limited. Please try again later.';

  @override
  String get settingsUpdateInfoUnavailable =>
      'Couldn\'t get update info from GitHub';

  @override
  String get settingsUpdateInfoTooLarge =>
      'The update info exceeds the size limit';

  @override
  String get settingsUpdateInfoInvalid =>
      'The update info has an unexpected format';

  @override
  String get settingsUpdateGithubInfoInvalid =>
      'The GitHub update info has an unexpected format';

  @override
  String settingsUpdateNotesTruncated(String notes) {
    return '$notes\n…See the Release page for the full notes';
  }

  @override
  String get settingsUpdateBuildVersionInvalid =>
      'Invalid build version format';

  @override
  String get settingsUpdateVersionUnreadable =>
      'Couldn\'t read the current app version';

  @override
  String get settingsUpdateSaveDateFailed =>
      'Couldn\'t save the update check date';

  @override
  String get settingsUpdatePromptSaveFailed =>
      'Couldn\'t save the update reminder record';

  @override
  String settingsUpdateNewVersion(String version) {
    return 'New version $version available';
  }

  @override
  String get settingsUpdateNoRelease => 'No releases published yet';

  @override
  String get settingsUpdateNoStableRelease =>
      'No stable releases published yet';

  @override
  String settingsUpdateLatest(String version) {
    return 'You\'re on the latest version ($version)';
  }

  @override
  String get settingsUpdatePreview =>
      'This is a preview version; features are still being refined.';

  @override
  String get settingsUpdateNotesEmpty =>
      'A new version has been released. Visit the Release page for details and downloads.';

  @override
  String get settingsUpdateImageFailed => 'Image failed to load';

  @override
  String get settingsUpdateLater => 'Not Now';

  @override
  String get settingsUpdateOpenRelease => 'Go to Release';

  @override
  String get settingsUpdateBrowserFailed =>
      'Couldn\'t open the browser. Please try again later.';

  @override
  String get settingsUpdateBrowserFailedAbout =>
      'Couldn\'t open the browser. See the GitHub address on the About page.';

  @override
  String get settingsListSeparator => ', ';

  @override
  String get settingsSecondsSuffix => ' s';

  @override
  String get settingsRecommendSource => 'Recommendation Source';

  @override
  String get settingsRecommendSourceWeb => 'Web Recommendations';

  @override
  String get settingsRecommendSourceApp => 'App Recommendations';

  @override
  String get settingsRecommendSourceDesktop => 'Desktop / PC';

  @override
  String get settingsRecommendFeaturedSource => 'Featured Video Feed Source';

  @override
  String get settingsRecommendFeaturedAuto => 'Follow Platform';

  @override
  String get settingsRecommendFeaturedDesktop => 'Desktop Featured API';

  @override
  String get settingsRecommendFeaturedMobile => 'Mobile Story API';

  @override
  String get settingsRecommendStoryTitle =>
      'Open Home Story Cards in Swipe Mode';

  @override
  String get settingsRecommendStoryDescription =>
      'On Android and iOS, when turned off, tapping a Home Story card opens the regular video details.';

  @override
  String get settingsRecommendReportTitle =>
      'Report Recommendation Card Impressions and Clicks';

  @override
  String get settingsRecommendReportDescription =>
      'Sends Bilibili the cards you actually saw and clicked in Home recommendations, for recommendation feedback.';

  @override
  String get settingsRecommendKeepTitle =>
      'Keep Previous Home Recommendations on Refresh';

  @override
  String get settingsRecommendKeepDescription =>
      'After refreshing, new items come first and up to 200 items from before are kept.';

  @override
  String get settingsRecommendMarkerTitle => 'Show Last-Seen Position Marker';

  @override
  String get settingsRecommendMarkerDescription =>
      'Shows a marker between the new recommendations and the kept items.';

  @override
  String get settingsRecommendLikeRatio => 'Minimum Like Ratio';

  @override
  String get settingsRecommendLikeRatioHint =>
      'Applies to recommended, popular, ranking, category and related videos with filtering enabled. Videos without like or play counts are not filtered by like ratio.';

  @override
  String get settingsRecommendTitleKeywords => 'Title Keyword Filter';

  @override
  String get settingsRecommendNotSet => 'Not set';

  @override
  String get settingsRecommendCategoryKeywords => 'Category Keyword Filter';

  @override
  String get settingsRecommendCategoryKeywordsEmpty =>
      'Not set; only videos that provide a category name are filtered';

  @override
  String get settingsRecommendMinDuration => 'Minimum Video Duration';

  @override
  String get settingsRecommendDurationHint =>
      'Applies only to recommendations and related videos with filtering enabled. Videos with unknown duration are not filtered.';

  @override
  String get settingsRecommendMinPlays => 'Minimum Play Count';

  @override
  String get settingsRecommendFollowedExempt =>
      'Exempt Followed Uploaders from Recommendation Filters';

  @override
  String get settingsRecommendFollowedExemptDescription =>
      'When Home recommendations mark an uploader as followed, their videos are kept; other lists are still filtered by the rules.';

  @override
  String get settingsRecommendFilterRelated =>
      'Apply Filters to Related Videos on Detail Pages';

  @override
  String get settingsRecommendFilterRelatedDescription =>
      'Affects only the related videos list; search, feed, history, favorites and downloads keep their original content.';

  @override
  String get settingsRecommendFilterHint =>
      'Changing filters immediately re-filters loaded videos without refetching. Keywords match as plain text and ignore case.';

  @override
  String get settingsRecommendRestoreDefaults =>
      'Restore Recommendation Defaults';

  @override
  String get settingsRecommendUnlimited => 'No limit';

  @override
  String get settingsRecommendCustom => 'Custom';

  @override
  String settingsRecommendCustomTitle(String title) {
    return 'Custom: $title';
  }

  @override
  String settingsRecommendCustomHelper(int maximum) {
    return '0 means no limit, max $maximum';
  }

  @override
  String settingsRecommendCustomInvalid(int maximum) {
    return 'Enter a whole number from 0 to $maximum';
  }

  @override
  String get settingsRecommendKeywordsHelper =>
      'One plain-text keyword per line, up to 32\nUp to 64 characters each; clear the field to turn this filter off';

  @override
  String get settingsRecommendKeywordsTooMany => 'Set at most 32 keywords';

  @override
  String get settingsRecommendKeywordTooLong =>
      'Each keyword can have at most 64 characters';

  @override
  String get settingsLayoutUnit => 'logical px';

  @override
  String settingsLayoutRange(int min, int max) {
    return 'Range $min–$max';
  }

  @override
  String settingsLayoutEnterInteger(int min, int max) {
    return 'Enter a whole number between $min and $max';
  }

  @override
  String get settingsLayoutGridTitle => 'Video Card Column Thresholds';

  @override
  String get settingsLayoutGridDefaultSummary =>
      'Default rules: 2 columns from 300, 3 from 492, 4 from 1100';

  @override
  String settingsLayoutGridCustomSummary(int two, int three, int four) {
    return 'Custom: 2 columns from $two, 3 from $three, 4 from $four';
  }

  @override
  String get settingsLayoutGridDescription =>
      'Drag the sliders to set the minimum width for entering 2–12 columns, based on the grid width after subtracting the sidebar and margins. Home, search and history update together; thresholds scale up with larger title text, and restoring defaults uses the original rules.';

  @override
  String settingsLayoutColumnsFrom(int count) {
    return 'From $count columns';
  }

  @override
  String get settingsLayoutNavTitle => 'Navigation Bar Auto-Switch Thresholds';

  @override
  String settingsLayoutNavSummary(int sidebar, int expanded) {
    return 'Sidebar from $sidebar, full sidebar from $expanded logical pixels';
  }

  @override
  String get settingsLayoutNavDescription =>
      'Adjusts by the window width available inside the safe area. The first threshold switches between the bottom bar and sidebar when Navigation Bar Mode is “Automatic”; the second expands the full sidebar when Sidebar Style is “Follow window width”. The small-screen bottom bar protection on phones still applies.';

  @override
  String get settingsLayoutNavLabelBottomToSidebar => 'Bottom bar → Sidebar';

  @override
  String get settingsLayoutNavLabelSidebarToFull => 'Sidebar → Full sidebar';

  @override
  String get settingsLayoutPlaybackTitle =>
      'Playback Side-by-Side Layout Threshold';

  @override
  String settingsLayoutPlaybackSummary(int width) {
    return '$width logical pixels (shared by video, anime and live rooms)';
  }

  @override
  String get settingsLayoutPlaybackDescription =>
      'The side-by-side layout is used when the available width of the playback page reaches this value; otherwise the stacked layout is used.';

  @override
  String get settingsLayoutPlaybackLabel => 'Side-by-Side Layout Width';

  @override
  String get settingsLayoutGridOrderError =>
      'More columns need a larger switching threshold';

  @override
  String get settingsGridEditorTitle => 'Column Switch Widths';

  @override
  String settingsGridEditorScale(int maximum) {
    return 'Scale $maximum';
  }

  @override
  String settingsGridEditorThresholdLabel(int columns) {
    return 'Threshold from $columns columns';
  }

  @override
  String settingsGridEditorValue(int width) {
    return '$width logical pixels';
  }

  @override
  String settingsGridEditorColumns(int columns) {
    return '$columns columns';
  }

  @override
  String settingsGridEditorTooltip(int columns, int width) {
    return '$columns columns: from $width logical pixels';
  }

  @override
  String settingsGridEditorExactLabel(int columns) {
    return 'Exact width from $columns columns';
  }

  @override
  String settingsGridEditorHelper(int lower, int upper) {
    return 'Range $lower–$upper; sliders increase from left to right';
  }

  @override
  String get settingsGridEditorHint =>
      'Drag a slider to adjust, or select a column count first. Arrow keys adjust by 1; Shift + arrow keys adjust by 10.';

  @override
  String get settingsShortcutUnbound => 'Unbound';

  @override
  String settingsShortcutMacLogoutHint(String keys) {
    return '$keys\nSame as the macOS log-out shortcut; you can rebind it';
  }

  @override
  String get settingsShortcutEdit => 'Edit Shortcut';

  @override
  String get settingsShortcutEnable => 'Enable Shortcuts';

  @override
  String get settingsShortcutEnableDescription =>
      'Shortcuts work inside the app window. While typing, text editing is preserved; explicitly bound tab-switch combos, side buttons or Ctrl / Command close combos can still operate tabs. Dialogs isolate the layer beneath; image controls are not affected by the master switch.';

  @override
  String settingsShortcutIssueInvalid(String action) {
    return '$action: Invalid key bindings were disabled';
  }

  @override
  String settingsShortcutIssueConflict(String key) {
    return '$key: The conflicting key was disabled. Please set it again.';
  }

  @override
  String get settingsShortcutTabsAndPages => 'Tabs and Pages';

  @override
  String get settingsShortcutPlaybackControls => 'Playback Controls';

  @override
  String get settingsShortcutSeekStep => 'Forward / Back Step (seconds)';

  @override
  String get settingsShortcutHoldDelay => 'Hold Trigger Delay (ms)';

  @override
  String settingsShortcutSliderValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get settingsShortcutHoldRate => 'Temporary Speed on Hold';

  @override
  String get settingsShortcutHoldRateDescription =>
      'Touch and hold the video, or hold the forward key; release to return to the original speed.';

  @override
  String get settingsShortcutRestoreDefaults => 'Restore Default Shortcuts';

  @override
  String get settingsShortcutInvalidKeyName =>
      'Invalid key name, for example Space, Ctrl+K, Command+K, MouseBack';

  @override
  String settingsShortcutConflictInvalidName(String key) {
    return '$key is not a valid key name';
  }

  @override
  String settingsShortcutConflictInUse(String key, String action) {
    return '$key is already used by $action';
  }

  @override
  String get settingsShortcutSaveFailedInactive =>
      'Couldn\'t save settings. Please try again; the current keys are not in effect yet.';

  @override
  String get settingsShortcutEditorHint =>
      'Enter key names separated by commas; leave empty to unbind. Mouse side buttons are MouseBack / MouseForward; you can also use the record button.';

  @override
  String get settingsShortcutFieldLabel => 'Shortcut';

  @override
  String get settingsShortcutHintApple => 'e.g. Command+W, MouseBack';

  @override
  String get settingsShortcutHintDefault => 'e.g. Ctrl+W, MouseBack';

  @override
  String get settingsShortcutRecord => 'Record Combination';

  @override
  String get settingsShortcutRecorderTitle =>
      'Press a Key or Mouse Side Button';

  @override
  String get settingsShortcutRecorderPrompt =>
      'Press a keyboard key or a mouse side button. Ctrl / Alt / Shift / Meta combinations are supported; side buttons can be recorded anywhere in the app client area.';

  @override
  String settingsShortcutRecorderRecognized(String key) {
    return 'Recognized $key. Release the key to finish recording.';
  }

  @override
  String get settingsShortcutDiagnosticsTitle =>
      'Shortcut Diagnostics (this run)';

  @override
  String get settingsShortcutDiagnosticsDescription =>
      'Keeps up to 256 input and dispatch results. Text fields only record the protection reason. Cleared when turned off.';

  @override
  String settingsShortcutDiagnosticsCaptured(int count) {
    return '$count captured';
  }

  @override
  String get settingsShortcutDiagnosticsInputProtected => 'input protection';

  @override
  String get settingsShortcutDiagnosticsFallback => 'physical fallback';

  @override
  String get settingsShortcutDiagnosticsLogical => 'logical match';

  @override
  String get settingsUsageNoticeThirdParty =>
      'This app is a third-party Bilibili client. Videos, shows, live streams, courses and related content all come from Bilibili, and the app is not affiliated with the official service.';

  @override
  String get settingsUsageNoticeLearning =>
      'This program is for learning, exchange and programming research only.';

  @override
  String get settingsUsageNoticeContact =>
      'If it infringes your legal rights, please contact the developer promptly. We will handle it and remove the related content right away.';

  @override
  String get settingsRecommendSection => 'Recommendation Settings';

  @override
  String get settingsCacheImagesTitle => 'Cache Images';

  @override
  String get settingsCacheImagesDescription =>
      'Shares the cover and avatar cache to reduce repeated loading when switching pages. When off, image cache reads and writes stop, and images already shown stay.';

  @override
  String get settingsPlaybackPinchShrinkTitle => 'Pinch to Shrink Video';

  @override
  String get settingsPlaybackPinchShrinkDescription =>
      'Pinch to zoom and pan the picture; it can shrink to 0.75x and enlarge up to 2x';

  @override
  String get settingsPlaybackSwipeFullscreenTitle =>
      'Swipe in the Middle to Toggle Fullscreen';

  @override
  String get settingsPlaybackSwipeFullscreenDescription =>
      'Touch the middle third of the video: swipe up to enter fullscreen, swipe down to exit';

  @override
  String get settingsPlaybackGestureReverseTitle =>
      'Reverse Fullscreen Gesture';

  @override
  String get settingsPlaybackGestureReverseDescription =>
      'When on, swiping down in the middle enters fullscreen and swiping up exits';

  @override
  String get settingsPlaybackSwipeAdjustTitle =>
      'Swipe to Adjust Brightness and Volume';

  @override
  String get settingsPlaybackSwipeAdjustDescription =>
      'Works in both normal and fullscreen views: touch the left third to adjust brightness and the right third to adjust volume';

  @override
  String get settingsPlaybackFeaturedOpacityTitle =>
      'Featured / Swipe Page Background Opacity';

  @override
  String get settingsPlaybackCollapsedProgressTitle =>
      'Show Bottom Progress Bar When Controls Are Hidden';

  @override
  String get settingsPlaybackCollapsedProgressDescription =>
      'While playing videos and shows, display a thin progress bar at the bottom of the picture';

  @override
  String get settingsPlaybackDefaultCommentsTitle =>
      'Show Comments by Default on the Playback Page';

  @override
  String get settingsPlaybackDefaultCommentsDescription =>
      'Opening a video, show or course shows the comments first; when off, the description is shown by default';

  @override
  String get settingsPlaybackAutoCollapseTitle =>
      'Auto-Collapse Playback Page Sidebar';

  @override
  String get settingsPlaybackAutoCollapseDescription =>
      'Collapses the info on the right or below the picture when entering the playback page; you can expand it manually';

  @override
  String get settingsPlaybackAutoPlayTitle => 'Autoplay';

  @override
  String get settingsPlaybackAutoPlayDescription =>
      'Starts playing after opening on-demand content; entering a new live room starts playback automatically';

  @override
  String get settingsPlaybackAutoSkipTitle =>
      'Auto-Skip Official Intro / Outro';

  @override
  String get settingsPlaybackAutoSkipDescription =>
      'Applies to anime, Chinese animation and series, using the ranges provided by Bilibili. When SponsorBlock auto-skips intros / outros it also prefers the official ranges and uses SponsorBlock data when they are missing.';

  @override
  String get settingsPlaybackBackgroundTitle => 'Background Playback';

  @override
  String get settingsPlaybackBackgroundDescription =>
      'Lets mobile keep playing in the background; when off, playback pauses automatically in the background and must be resumed manually after returning';

  @override
  String get settingsPlaybackHoverTitle => 'Hover to Play on Cards';

  @override
  String get settingsPlaybackHoverDescription =>
      'A muted preview plays while the mouse rests on a video or live card; turn it off to reduce resource and data usage';

  @override
  String get settingsPlaybackAudioOutput => 'Audio Output';

  @override
  String get settingsPlaybackOpenSlMode => 'OpenSL ES Performance Mode';

  @override
  String get settingsPlaybackHighEnergyTitle => 'High-Energy Progress Bar';

  @override
  String get settingsPlaybackHighEnergyDescription =>
      'Shows the video heat curve; chapters take priority when available';

  @override
  String get settingsPlaybackModeTitle => 'Playback Mode';

  @override
  String get settingsPlaybackModeDescription =>
      'List loop plays parts, the play queue, a collection or the current show group in their original order. The Featured page always loops a single item.';

  @override
  String get settingsPlaybackContinuousRelatedTitle =>
      'Continuously Play Related Videos';

  @override
  String get settingsPlaybackContinuousRelatedDescription =>
      'In continuous play mode, related videos keep playing after parts / collections finish; the play queue and shows still stop at the end';

  @override
  String get settingsPlaybackConcurrentTitle =>
      'Allow Multiple Tabs to Play at Once';

  @override
  String get settingsPlaybackConcurrentDescription =>
      'Only applies in multi-tab mode; when off, switching playback tabs pauses the other tabs';

  @override
  String get settingsPlaybackResumeTitle => 'Remember Playback Position';

  @override
  String get settingsPlaybackResumeDescription =>
      'Resumes from the local record first, and uses cloud progress when there is no local record';

  @override
  String get settingsPlaybackDefaultQuality => 'Default Video Quality';

  @override
  String get settingsPlaybackDefaultQualityHint =>
      'Chosen from the qualities the API reports as available; permission and source limits still apply';

  @override
  String get settingsPlaybackDefaultLiveQuality => 'Default Live Quality';

  @override
  String get settingsPlaybackLiveStream => 'Live Stream Preference';

  @override
  String settingsPlaybackLiveStreamSubtitle(String preference) {
    return '$preference; you can choose and remember a combination on the live playback page';
  }

  @override
  String get settingsPlaybackLiveStreamReset => 'Restore Automatic';

  @override
  String get settingsPlaybackLiveStreamHint =>
      'Applies to newly opened live rooms; automatic lets the server pick the quality, and permission and stream-source limits still apply. Manual choices in the current live room stay unchanged.';

  @override
  String get settingsPlaybackDefaultRate => 'Default Playback Speed';

  @override
  String get settingsPlaybackDefaultRateHint =>
      'The default speed is used at startup; when speed memory is off, every new video, part and episode uses this speed';

  @override
  String get settingsPlaybackRememberRateTitle => 'Remember Playback Speed';

  @override
  String get settingsPlaybackRememberRateDescription =>
      'When on, later videos in this run inherit the speed you last picked manually; after restarting the app the default speed is used';

  @override
  String get settingsPlaybackRememberVolumeTitle => 'Remember Volume Globally';

  @override
  String get settingsPlaybackRememberVolumeDescription =>
      'When on, the default volume is ignored and the last used volume is remembered, including after restarting the app';

  @override
  String get settingsPlaybackDefaultVolume => 'Default Volume';

  @override
  String get settingsPlaybackVolumeGlobalHint =>
      'Global volume memory is on, so the default volume is not in effect for now; after turning it off, the app uses the default volume on next launch';

  @override
  String get settingsPlaybackVolumeDefaultHint =>
      'The default volume is used at startup; after changing it on the playback page, later playback in this run inherits the new volume';

  @override
  String get settingsCdnSection => 'CDN Routes';

  @override
  String get settingsCdnSectionHint =>
      'Automatic follows the scheduling returned by the API; carrier preferences prefer the returned routes, or you can pick a specific CDN node. If a connection fails, the original backup address is tried.';

  @override
  String get settingsCdnSectionScope =>
      'Applies to videos, shows, courses and hover previews, and takes effect the next time a playback source loads.';

  @override
  String get settingsCodecSection => 'Video Codecs';

  @override
  String get settingsCodecDecoding => 'Video Decoding';

  @override
  String get settingsCodecSoftware => 'Software Decoding';

  @override
  String get settingsCodecHardware => 'Hardware Decoding (Preferred)';

  @override
  String get settingsCodecHardwareHint =>
      'Prefers hardware decoding and falls back to software decoding when the current codec is not supported.';

  @override
  String get settingsCodecSoftwareHint =>
      'Uses media_kit for software decoding, which may increase CPU usage and power consumption.';

  @override
  String get settingsCodecAndroidOutput => 'Android Video Output';

  @override
  String get settingsCodecRendered => 'Compatible Rendering (Default)';

  @override
  String get settingsCodecDirect => 'Direct Decoder Texture (Experimental)';

  @override
  String get settingsCodecSoftwareOutputHint =>
      'Software decoding uses compatible rendering; the saved output preference is restored after switching back to hardware decoding.';

  @override
  String get settingsCodecDirectHint =>
      'Danmaku, subtitles and controls are kept. Direct output needs device hardware decoding support; HDR / Dolby Vision automatically use compatible rendering, and you can switch back if the picture misbehaves otherwise.';

  @override
  String get settingsCodecScopeHint =>
      'Decoding settings apply to videos, shows, live streams, courses, offline playback and hover previews, and take effect the next time a playback source is opened or reloaded.';

  @override
  String get settingsCodecPreferredVideo => 'Preferred Video Codec';

  @override
  String get settingsCodecH264 => 'H.264 / AVC (Default)';

  @override
  String get settingsCodecDolbyVision => 'Dolby Vision / dvh1';

  @override
  String get settingsCodecPreferredVideoHint =>
      'For videos and shows: pick an available quality first, then the codec. Live streams choose protocol, format and codec separately on the playback page; the actual Dolby result depends on the device and output.';

  @override
  String get settingsCodecPreferredAudio => 'Preferred Audio Quality';

  @override
  String get settingsCodecPreferredAudioHint =>
      'Applies to videos and shows; the selected quality is preferred and falls back to regular AAC when missing. Takes effect the next time a playback source loads.';

  @override
  String get settingsSubtitlesDefaultTitle => 'Show Subtitles by Default';

  @override
  String get settingsSubtitlesDefaultDescription =>
      'Selects subtitles automatically when available';

  @override
  String get settingsSubtitleFontSize => 'Subtitle Font Size';

  @override
  String get settingsSubtitleBackgroundOpacity => 'Subtitle Background Opacity';

  @override
  String get settingsSubtitleBottomPadding => 'Subtitle Bottom Distance';

  @override
  String get settingsSponsorIntro =>
      'When on, the current video\'s segments are queried from the third-party bsbsb.top without sending your account. By default it prompts manually with all categories selected; you can also turn it off or switch to auto-skip.';

  @override
  String get settingsSponsorMode => 'Mode';

  @override
  String get settingsSponsorModeDisabled => 'Off';

  @override
  String get settingsSponsorModeManual => 'Manual Prompt';

  @override
  String get settingsSponsorModeAutomatic => 'Auto-Skip';

  @override
  String get settingsSponsorBottomPadding => 'Skip Button Bottom Distance';

  @override
  String get settingsSponsorCategorySponsor => 'Sponsor';

  @override
  String get settingsSponsorCategoryIntro => 'Intro';

  @override
  String get settingsSponsorCategoryOutro => 'Outro';

  @override
  String get settingsSponsorCategorySelfPromo => 'Self-Promotion';

  @override
  String get settingsSponsorCategoryInteraction => 'Interaction Reminder';

  @override
  String get settingsSponsorCategoryPreview => 'Preview';

  @override
  String get settingsAboutPrerelease => 'Check for Pre-release Updates';

  @override
  String get settingsAboutPrereleaseDescription =>
      'When on, both manual and automatic update checks include pre-release versions.';

  @override
  String get settingsAboutTagline =>
      'A cross-platform third-party Bilibili client focused on the viewing experience';

  @override
  String get settingsAboutVersionUnavailable => 'Version info is unavailable';

  @override
  String get settingsAboutVersionLoading => 'Reading version…';

  @override
  String get settingsAboutBrowserFailed =>
      'Couldn\'t open the browser. Please copy the GitHub address and visit it.';

  @override
  String get settingsAboutChecking => 'Checking for updates…';

  @override
  String get settingsAboutCheckUpdates => 'Check for Updates';

  @override
  String get settingsAboutAutoCheckHint =>
      'Updates are checked automatically the first time the app opens each day, and each new version (including its build number) is announced automatically only once.';

  @override
  String get sharedAudioDriverAutoHint =>
      'Tries OpenSL ES, AAudio and AudioTrack in turn.';

  @override
  String get sharedAudioDriverOpenSlHint =>
      'Always uses OpenSL ES. You can adjust the performance mode below.';

  @override
  String get sharedAudioDriverAAudioHint =>
      'Always uses native Android AAudio output.';

  @override
  String get sharedAudioDriverAudioTrackHint =>
      'Always uses system AudioTrack output.';

  @override
  String get sharedAudioModeLatencyHint =>
      'Prefers low latency; system audio effects may be limited.';

  @override
  String get sharedAudioModeNoneHint =>
      'Allows device audio effects. Try it if the speaker sounds thin on bass.';

  @override
  String get sharedAudioModeLatencyEffectsHint =>
      'Balances low latency and system effects, depending on device support.';

  @override
  String get sharedAudioModePowerSavingHint =>
      'Prefers saving power and allows system effects.';

  @override
  String get sharedAudioModeOpenSlOnlyHint =>
      'Only applies when OpenSL ES is actually in use.';

  @override
  String get sharedAudioOutputTitle => 'Audio output';

  @override
  String get sharedAudioOpenSlModeTitle => 'OpenSL ES performance mode';

  @override
  String sharedLevelBadge(int level) {
    return 'Level $level';
  }

  @override
  String get sharedVerifyPersonal => 'Personal verification';

  @override
  String get sharedVerifyOrganization => 'Organization verification';

  @override
  String get sharedUploaderBadge => 'Uploader';

  @override
  String get sharedActionInProgress => 'In progress';

  @override
  String get sharedMoreActions => 'More actions';

  @override
  String get sharedPlaybackPlayNow => 'Play now';

  @override
  String get sharedPlaybackResume => 'Resume playback';

  @override
  String get sharedPlaybackReplay => 'Replay';

  @override
  String get sharedBack => 'Back';

  @override
  String get sharedBackToHome => 'Back to home';

  @override
  String get sharedMorePlaybackOptions => 'More playback options';

  @override
  String get sharedCommentUnlike => 'Unlike comment';

  @override
  String get sharedCommentLike => 'Like comment';

  @override
  String get sharedReply => 'Reply';

  @override
  String get sharedReplyToComment => 'Reply to comment';

  @override
  String get sharedMoreCommentActions => 'More comment actions';

  @override
  String get sharedMentionSearchFailed => 'Unable to search users right now';

  @override
  String get sharedMentionUser => '@User';

  @override
  String get sharedMentionClose => 'Close user picker';

  @override
  String get sharedMentionSearchHint => 'Search username';

  @override
  String sharedErrorTapToRetry(String error) {
    return '$error. Tap to retry';
  }

  @override
  String get sharedMentionNoUsers => 'No users found. Try searching a username';

  @override
  String get sharedConfirm => 'OK';

  @override
  String get sharedSaving => 'Saving…';

  @override
  String get sharedSaveImage => 'Save image';

  @override
  String get sharedCommentUnpin => 'Unpin';

  @override
  String get sharedCommentPin => 'Pin';

  @override
  String get sharedCommentCopyAll => 'Copy all';

  @override
  String get sharedCommentSave => 'Save comment';

  @override
  String get sharedCommentReport => 'Report';

  @override
  String get sharedCommentDelete => 'Delete';

  @override
  String get sharedCommentCopied => 'Comment copied';

  @override
  String get sharedCommentCopyFailed => 'Copy failed. Please try again';

  @override
  String get sharedCommentReportSubmitted => 'Report submitted';

  @override
  String get sharedCommentPinTitle => 'Pin comment';

  @override
  String get sharedCommentPinConfirm =>
      'Pin this comment? Any existing uploader-pinned comment will be replaced.';

  @override
  String get sharedCommentUnpinned => 'Unpinned';

  @override
  String get sharedCommentPinned => 'Pinned';

  @override
  String get sharedCommentDeleteTitle => 'Delete comment';

  @override
  String sharedCommentDeleteConfirm(String author, String message) {
    return 'Delete this comment by @$author?\n\n$message';
  }

  @override
  String get sharedCommentDeleted => 'Comment deleted';

  @override
  String get sharedReportReasonSpam => 'Spam or ads';

  @override
  String get sharedReportReasonFlooding => 'Flooding';

  @override
  String get sharedReportReasonProvoking => 'Provoking arguments';

  @override
  String get sharedReportReasonPersonalAttack => 'Personal attacks';

  @override
  String get sharedReportReasonPrivacy => 'Privacy violation';

  @override
  String get sharedReportReasonIllegal => 'Illegal content';

  @override
  String get sharedReportReasonPornography => 'Pornography';

  @override
  String get sharedReportReasonVulgar => 'Vulgar content';

  @override
  String get sharedReportReasonGamblingFraud => 'Gambling or fraud';

  @override
  String get sharedReportReasonIllegalLinks => 'Illegal external links';

  @override
  String get sharedReportReasonPoliticalRumor => 'Political rumors';

  @override
  String get sharedReportReasonSocialRumor => 'Rumors about social events';

  @override
  String get sharedReportReasonFalseInfo => 'False information';

  @override
  String get sharedReportReasonSpoiler => 'Spoilers';

  @override
  String get sharedReportReasonIrrelevant => 'Unrelated to the video';

  @override
  String get sharedReportReasonRaffle => 'Rule-breaking giveaways';

  @override
  String get sharedReportReasonMinors => 'Harmful to minors';

  @override
  String get sharedReportReasonOther => 'Other';

  @override
  String get sharedCommentReportTitle => 'Report comment';

  @override
  String get sharedReportReasonLabel => 'Reason';

  @override
  String get sharedReportDescriptionRequired => 'Additional details (required)';

  @override
  String get sharedReportDescriptionOptional => 'Additional details (optional)';

  @override
  String get sharedReportSubmit => 'Submit report';

  @override
  String sharedCommentImageSaved(String path) {
    return 'Comment image saved to $path';
  }

  @override
  String get sharedCommentImageSaveFailed =>
      'Unable to save the comment image. Please try again later';

  @override
  String sharedCommentVideoLink(String title) {
    return 'Video: $title';
  }

  @override
  String get sharedCommentViewImage => 'View comment image';

  @override
  String get sharedImageLoadFailed => 'Failed to load image';

  @override
  String get sharedCommentUploaderLiked => 'Liked by the uploader';

  @override
  String get sharedCommentUploaderReplied => 'Replied by the uploader';

  @override
  String get sharedCommentPinnedBadge => 'Pinned';

  @override
  String get sharedCommentDecoration => 'Comment decoration';

  @override
  String sharedCommentDecorationFan(String name, String number) {
    return '$name, fan number $number';
  }

  @override
  String get sharedLoginFirst => 'Please sign in first';

  @override
  String get sharedCannotOpenBrowser =>
      'Unable to open the browser. Please try again later';

  @override
  String get sharedCommentImageReadFailed =>
      'Unable to read the image. Please choose a JPG, PNG or GIF image again';

  @override
  String get sharedPlayerNotReady => 'The player is not ready yet';

  @override
  String get sharedCommentsUnavailable => 'No comment information';

  @override
  String get sharedCommentSortHot => 'Hot';

  @override
  String get sharedCommentSortLatest => 'Latest';

  @override
  String sharedCommentCount(String count) {
    return '$count comments';
  }

  @override
  String get sharedCommentsRefresh => 'Refresh comments';

  @override
  String get sharedBackToComments => 'Back to comments';

  @override
  String get sharedCommentDetail => 'Comment details';

  @override
  String get sharedCommentAcknowledgeSend =>
      'I have checked the result; allow sending again';

  @override
  String sharedReplyToUser(String author) {
    return 'Reply to @$author';
  }

  @override
  String get sharedCancelReply => 'Cancel reply';

  @override
  String get sharedCommentHintTop => 'Post a friendly comment';

  @override
  String get sharedCommentHintReply => 'Post a friendly reply';

  @override
  String get sharedCommentHintSignedOut => 'Sign in to join the conversation';

  @override
  String sharedRemoveImage(int number) {
    return 'Remove image $number';
  }

  @override
  String get sharedCommentImagesRootOnly =>
      'Images are only supported for top-level comments. Cancel the reply to post';

  @override
  String get sharedChooseEmoticon => 'Choose emoticon';

  @override
  String get sharedCommentAddImages => 'Add images (up to 9, 10 MB each)';

  @override
  String get sharedInsertPlaybackTime => 'Insert current playback time';

  @override
  String get sharedSyncToFeed => 'Sync to Feed';

  @override
  String get sharedPublish => 'Post';

  @override
  String get sharedSyncToFeedOnPublish =>
      'Will also be shared to Feed when posted';

  @override
  String get sharedCommentsLoadFailed => 'Unable to load comments right now';

  @override
  String get sharedCommentsNoneDisplayable =>
      'The current session returned no displayable comments';

  @override
  String get sharedCommentsEmpty => 'No comments yet. Start the conversation';

  @override
  String get sharedCommentsLimitReached => 'Showing 500 comments';

  @override
  String get sharedNoMore => 'No more';

  @override
  String get sharedOriginalComment => 'Original comment';

  @override
  String sharedAllReplies(int count) {
    return 'All replies $count';
  }

  @override
  String get sharedRetryLoad => 'Retry loading';

  @override
  String get sharedLoadMore => 'Load more';

  @override
  String get sharedCommentEmoticons => 'Comment emoticons';

  @override
  String get sharedNoEmoticons => 'No emoticons available';

  @override
  String get sharedNotPublic => 'Not public yet';

  @override
  String sharedViewAllReplies(int count) {
    return '$count replies ›';
  }

  @override
  String get sharedColorWhite => 'White';

  @override
  String get sharedColorRed => 'Red';

  @override
  String get sharedColorOrange => 'Orange';

  @override
  String get sharedColorAmber => 'Amber';

  @override
  String get sharedColorGoldenYellow => 'Golden yellow';

  @override
  String get sharedColorYellow => 'Yellow';

  @override
  String get sharedColorYellowGreen => 'Yellow-green';

  @override
  String get sharedColorGreen => 'Green';

  @override
  String get sharedColorCyan => 'Cyan';

  @override
  String get sharedColorIndigo => 'Indigo';

  @override
  String get sharedColorLightBlue => 'Light blue';

  @override
  String get sharedColorMagenta => 'Magenta';

  @override
  String get sharedColorDarkGray => 'Dark gray';

  @override
  String get sharedColorGray => 'Gray';

  @override
  String get sharedColorPink => 'Pink';

  @override
  String get sharedColorGold => 'Gold';

  @override
  String get sharedColorBlue => 'Blue';

  @override
  String get sharedDanmakuModeBottom => 'Bottom';

  @override
  String get sharedDanmakuModeTop => 'Top';

  @override
  String get sharedDanmakuModeScroll => 'Scrolling';

  @override
  String sharedColorSemantics(String label, String hex) {
    return '$label, #$hex';
  }

  @override
  String get sharedDanmakuColorful => 'VIP colorful';

  @override
  String get sharedDanmakuColorfulVipOnly =>
      'VIP colorful (premium members only)';

  @override
  String get sharedDanmakuSendStyle => 'Danmaku style';

  @override
  String get sharedDanmakuCloseStylePanel => 'Close style panel';

  @override
  String get sharedDanmakuPosition => 'Danmaku position';

  @override
  String get sharedDanmakuColor => 'Danmaku color';

  @override
  String get sharedDanmakuCustomColor => 'Custom color';

  @override
  String get sharedDanmakuColorCode => 'Color code';

  @override
  String get sharedDanmakuColorCodeInvalid =>
      'Enter a complete 6-digit color code';

  @override
  String sharedDanmakuPreviewSummary(String mode, String color) {
    return 'Preview · $mode · $color';
  }

  @override
  String get sharedDanmakuPreview => 'Danmaku preview';

  @override
  String get sharedDanmakuColorfulRequiresVip =>
      'VIP colorful danmaku requires an active premium membership. Please choose a regular color';

  @override
  String get sharedDone => 'Done';

  @override
  String get sharedDanmakuStyleSaveFailed =>
      'Failed to save the danmaku style. Please try again';

  @override
  String sharedDanmakuStyleSemantics(String mode, String color) {
    return '$mode, $color';
  }

  @override
  String get sharedDanmakuOffsetRange =>
      'Enter a danmaku offset between -60 and 60 seconds';

  @override
  String get sharedDanmakuShow => 'Show danmaku';

  @override
  String get sharedDanmakuHideScrolling => 'Hide scrolling danmaku';

  @override
  String get sharedDanmakuArea => 'Display area';

  @override
  String get sharedDanmakuAreaHint =>
      'The maximum area used from the top. It will not fill the screen when there is little danmaku.';

  @override
  String get sharedDanmakuFontScale => 'Font scale';

  @override
  String get sharedDanmakuSpeed => 'Scroll speed';

  @override
  String get sharedDanmakuLineSpacing => 'Line spacing';

  @override
  String get sharedDanmakuLineSpacingHint =>
      'The distance from the bottom of one line to the top of the next. At 0 the lines touch.';

  @override
  String get sharedDanmakuOpacity => 'Opacity';

  @override
  String get sharedDanmakuTopMargin => 'Top margin';

  @override
  String get sharedDanmakuMaxOnScreen => 'On-screen limit (0 = automatic)';

  @override
  String get sharedDanmakuUnitItems => ' items';

  @override
  String get sharedDanmakuMaxOnScreenHint =>
      'Up to 120 on screen at once. The actual number is also limited by the per-second cap, display area and anti-overlap tracks.';

  @override
  String get sharedDanmakuMaxPerSecond => 'Max per second (0 = unlimited)';

  @override
  String get sharedDanmakuFont => 'Danmaku font';

  @override
  String sharedSystemFontNamed(String family) {
    return 'System font: $family';
  }

  @override
  String get sharedDanmakuOffsetSeconds => 'Danmaku offset (seconds)';

  @override
  String get sharedDanmakuOffsetHint =>
      'Positive delays, negative advances; live streams only support delay';

  @override
  String get sharedUnitSeconds => 's';

  @override
  String get sharedDanmakuApplyOffset => 'Apply danmaku offset';

  @override
  String get sharedDanmakuOffsetMinusOne => '-1 s';

  @override
  String get sharedDanmakuOffsetPlusOne => '+1 s';

  @override
  String get sharedDanmakuOffsetReset => 'Reset offset';

  @override
  String get sharedDanmakuBold => 'Bold text';

  @override
  String get sharedDanmakuStyle => 'Danmaku style';

  @override
  String get sharedDanmakuStyleShadow => 'Shadow';

  @override
  String get sharedDanmakuStyleStroke => 'Outline';

  @override
  String get sharedDanmakuStylePlain => 'No effect';

  @override
  String get sharedDanmakuMergeDuplicates => 'Merge duplicate danmaku';

  @override
  String get sharedDanmakuBlockLevel => 'Block level (0 = off, videos only)';

  @override
  String get sharedDanmakuUnitLevel => ' lvl';

  @override
  String get sharedDanmakuShowVipColor => 'Show VIP colorful danmaku';

  @override
  String get sharedDanmakuBlockColored => 'Block colored danmaku';

  @override
  String get sharedDanmakuTop => 'Top danmaku';

  @override
  String get sharedDanmakuBottom => 'Bottom danmaku';

  @override
  String get sharedDanmakuKeywordBlockTitle =>
      'Keyword blocking (up to 200 items, 100 characters each)';

  @override
  String get sharedDanmakuKeywordBlockHint => 'Enter a keyword to block';

  @override
  String get sharedDanmakuAddKeyword => 'Add keyword';

  @override
  String get sharedCollapseBottomBar => 'Collapse bottom bar';

  @override
  String get sharedExpandBottomBar => 'Expand bottom bar';

  @override
  String get sharedCollapseSidebar => 'Collapse sidebar';

  @override
  String get sharedExpandSidebar => 'Expand sidebar';

  @override
  String get sharedBackToList => 'Back to list';

  @override
  String get sharedFavoriteOrderRecentlySaved => 'Recently saved';

  @override
  String get sharedFavoriteOrderMostPlayed => 'Most played';

  @override
  String get sharedFavoriteOrderRecentlyPublished => 'Recently published';

  @override
  String get sharedSearchScope => 'Search scope';

  @override
  String get sharedFavoriteScopeCurrent => 'Current folder';

  @override
  String get sharedFavoriteScopeAll => 'All my favorites';

  @override
  String get sharedFavoriteSearchAllHint => 'Search all my favorites';

  @override
  String get sharedFavoriteSearchFolderHint => 'Search videos in this folder';

  @override
  String get sharedFavoriteSearchTooltip => 'Search favorites';

  @override
  String sharedSortBy(String order) {
    return 'Sort by ($order)';
  }

  @override
  String get sharedImageLoadingOriginal => 'Loading original image…';

  @override
  String get sharedImageLoadingPreview => 'Loading preview…';

  @override
  String get sharedImageViewOriginal => 'View original';

  @override
  String get sharedRetry => 'Retry';

  @override
  String sharedImageOriginalIndexed(int number) {
    return 'Original image $number';
  }

  @override
  String sharedImagePreviewIndexed(int number) {
    return 'Preview image $number';
  }

  @override
  String get sharedImageDecodeFailed => 'Failed to decode image';

  @override
  String get sharedImageSave => 'Save image';

  @override
  String get sharedImageSavePreview => 'Save preview';

  @override
  String get sharedImageCopy => 'Copy image';

  @override
  String get sharedImageCopyPreview => 'Copy preview';

  @override
  String get sharedImageFitWindow => 'Fit to window';

  @override
  String get sharedImageActualSize => 'Actual size';

  @override
  String get sharedImageZoomOut => 'Zoom out';

  @override
  String get sharedImageZoomIn => 'Zoom in';

  @override
  String get sharedImagePrevious => 'Previous';

  @override
  String get sharedImageNext => 'Next';

  @override
  String get sharedImageClose => 'Close image';

  @override
  String get sharedImageDownscaledNotice =>
      'Large images are shown as downscaled previews. Saving and copying use the original';

  @override
  String get sharedStateLoading => 'Loading…';

  @override
  String get sharedStateLoadFailed => 'Failed to load. Please try again later';

  @override
  String get sharedRefreshList => 'Refresh list';

  @override
  String get sharedBackToTop => 'Back to top';

  @override
  String get sharedTop => 'Top';

  @override
  String get sharedCollapseInfoPanel => 'Collapse right info panel';

  @override
  String get sharedExpandInfoPanel => 'Expand right info panel';

  @override
  String get sharedKeySpace => 'Space';

  @override
  String sharedShortcutHint(String label, String key) {
    return '$label ($key)';
  }

  @override
  String get sharedLiveBadgeLive => 'Live now';

  @override
  String get sharedLiveBadgeOffline => 'Offline';

  @override
  String get sharedLiveBadgeGeneric => 'Live';

  @override
  String get sharedUserAvatar => 'User avatar';

  @override
  String sharedUserAvatarNamed(String name) {
    return 'Avatar of $name';
  }

  @override
  String sharedRateOptionsTitle(int count, int max) {
    return 'Speed options ($count/$max)';
  }

  @override
  String sharedRateDelete(String rate) {
    return 'Delete $rate';
  }

  @override
  String get sharedRateAdd => 'Add speed';

  @override
  String get sharedRateOptionsHint =>
      'Up to 9 options; 0.5x, 1.0x and 2.0x are always kept. Deleting the default speed returns to 1.0x.';

  @override
  String get sharedRateInvalid => 'Enter 0.25 to 5.0, up to two decimal places';

  @override
  String get sharedRateExists => 'This speed already exists';

  @override
  String get sharedRateFieldLabel => 'Playback speed';

  @override
  String get sharedRateFieldHint => 'For example 1.75';

  @override
  String get sharedRateFieldHelper => '0.25 to 5.0, up to two decimal places';

  @override
  String get sharedAdd => 'Add';

  @override
  String get sharedControlsModeTitle => 'Player controls interaction';

  @override
  String get sharedControlsModeClick => 'Click';

  @override
  String get sharedControlsModeDynamic => 'Dynamic';

  @override
  String get sharedControlsModeClickHint =>
      'Click the picture to show or hide the controls. The timer restarts after moving the mouse in the player or using a control, and the controls fade out after 5 seconds of stillness. They stay visible while hovering over them, dragging, typing or with a menu open, and the timer restarts afterward.';

  @override
  String get sharedControlsModeDynamicHint =>
      'Controls fade in when the mouse enters or moves, and fade out after 2.5 seconds of stillness or when the mouse leaves the picture. They stay visible while hovering over them, and the timer restarts after moving away. Clicking a video picture plays or pauses; clicking a live picture neither pauses nor toggles the controls.';

  @override
  String get sharedFontListUnsupported =>
      'This platform does not provide a list of installed fonts. Use a bundled font or the system default';

  @override
  String get sharedFontPick => 'Choose system font';

  @override
  String get sharedFontPickSubtitle => 'Search and preview installed fonts';

  @override
  String get sharedFontSearch => 'Search fonts';

  @override
  String get sharedFontReadFailed =>
      'Failed to read system fonts. Please refresh and try again';

  @override
  String get sharedFontSelectedUnavailable =>
      'The selected font is currently unavailable and the system fallback is used. You can choose another';

  @override
  String get sharedFontNoMatch => 'No matching system fonts';

  @override
  String get sharedFontRefreshList => 'Refresh font list';

  @override
  String get sharedFollowSetGroups => 'Set groups';

  @override
  String get sharedUnfollow => 'Unfollow';

  @override
  String get sharedFollowActions => 'Follow actions';

  @override
  String get sharedProcessing => 'Processing';

  @override
  String get sharedFollowing => 'Following';

  @override
  String get sharedFollowRefreshStatus => 'Refresh follow status';

  @override
  String get sharedFollow => 'Follow';

  @override
  String get sharedRefreshStatus => 'Refresh status';

  @override
  String get sharedFollowLoadingStatus => 'Loading follow status';

  @override
  String get sharedFollowGroupsLoadFailed =>
      'Failed to load groups. Please try again';

  @override
  String get sharedFollowGroupsEmpty => 'No groups available to set';

  @override
  String get sharedSavingShort => 'Saving';

  @override
  String get sharedSave => 'Save';

  @override
  String sharedCountHundredMillion(String value) {
    return '$value×100M';
  }

  @override
  String sharedCountTenThousand(String value) {
    return '$value×10K';
  }

  @override
  String sharedCountBillion(String value) {
    return '${value}B';
  }

  @override
  String sharedCountMillion(String value) {
    return '${value}M';
  }

  @override
  String sharedCountThousand(String value) {
    return '${value}K';
  }

  @override
  String sharedVideoCoverSemantics(
    String views,
    String danmaku,
    String duration,
  ) {
    return 'Views $views, danmaku $danmaku, duration $duration';
  }

  @override
  String get sharedWatchLaterStatusUnavailable =>
      'Unable to read the Watch Later status. Please try again later';

  @override
  String get sharedNotInterested => 'Not interested';

  @override
  String get sharedCancelWatchLater => 'Remove from Watch Later';

  @override
  String get sharedDeleteRecord => 'Delete record';

  @override
  String get sharedRemoveFavorite => 'Remove from favorites';

  @override
  String get sharedWatchLaterAdded => 'Added to Watch Later';

  @override
  String get sharedAddWatchLater => 'Add to Watch Later';

  @override
  String get sharedFeedbackNotInterested => 'Not interested in this content';

  @override
  String get sharedFeedbackFewerRecommendations =>
      'You will see fewer recommendations like this';

  @override
  String get sharedUndoing => 'Undoing';

  @override
  String get sharedUndo => 'Undo';

  @override
  String get sharedWatchLaterRemoved => 'Removed from Watch Later';

  @override
  String get sharedWatchLaterSignIn =>
      'Please sign in before using Watch Later';

  @override
  String get sharedWatchLaterUncertain =>
      'The result could not be confirmed right now. Refresh the Watch Later list to check, or try again';

  @override
  String get sharedWatchLaterRemoveFailed =>
      'Failed to remove. Please try again later';

  @override
  String get sharedWatchLaterAddFailed =>
      'Failed to add. Please try again later';

  @override
  String get translateContentTitle => 'Translate video titles';

  @override
  String get translateContentDescription =>
      'Translates Chinese video titles into the app language as they appear on screen. The text is sent to the selected translation service, results are cached for this session, and failures keep the original title. Off by default.';

  @override
  String get translateProviderTitle => 'Translation service';

  @override
  String get translateProviderGoogleFree => 'Google Translate (no key)';

  @override
  String get translateProviderGoogleCloud =>
      'Google Cloud Translation (API key)';

  @override
  String get translateProviderDeepl => 'DeepL (API key)';

  @override
  String get translateProviderHint =>
      'The free Google option uses an unofficial endpoint and may be limited or stop working. Google Cloud and DeepL are more reliable but need your own API key, which is kept in the system secure storage.';

  @override
  String get translateKeyLabel => 'API key';

  @override
  String get translateKeySave => 'Save key';

  @override
  String get translateKeyRemove => 'Remove key';

  @override
  String get translateKeySaved => 'API key saved';

  @override
  String get translateKeyRemoved => 'API key removed';

  @override
  String get translateKeySaveFailed => 'Couldn\'t save the API key';

  @override
  String get translateKeyStored =>
      'A key is saved. Enter a new one to replace it.';

  @override
  String get translateKeyMissing => 'Add an API key to use this service.';

  @override
  String get translateAction => 'Translate';

  @override
  String get translateShowOriginal => 'Show original';

  @override
  String get translateLoading => 'Translating…';

  @override
  String get translateFailed => 'Couldn\'t translate. Tap to retry';

  @override
  String get translateMachineBadge => 'Machine translated';

  @override
  String get translateConsentTitle => 'Send text for translation?';

  @override
  String translateConsentMessage(String provider) {
    return 'The text you choose to translate is sent to $provider. Nothing is sent until you tap Translate.';
  }

  @override
  String get translateConsentConfirm => 'Translate';
}
