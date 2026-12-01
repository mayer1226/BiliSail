import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @accountLoginCancelled.
  ///
  /// In en, this message translates to:
  /// **'Login cancelled'**
  String get accountLoginCancelled;

  /// No description provided for @accountLoginTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Login timed out. Please reopen it.'**
  String get accountLoginTimedOut;

  /// No description provided for @accountCaptchaUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The login captcha is temporarily unavailable. Start the login again or sign in with a QR code.'**
  String get accountCaptchaUnavailable;

  /// No description provided for @accountCaptchaTypeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This verification type is temporarily unavailable. Sign in with a QR code or on the official website.'**
  String get accountCaptchaTypeUnavailable;

  /// No description provided for @accountWrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong account or password. Please try again.'**
  String get accountWrongCredentials;

  /// No description provided for @accountNotFound.
  ///
  /// In en, this message translates to:
  /// **'Account doesn\'t exist. Please check what you entered.'**
  String get accountNotFound;

  /// No description provided for @accountSmsCodeWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong SMS code. Please try again.'**
  String get accountSmsCodeWrong;

  /// No description provided for @accountLoginIncompleteCode.
  ///
  /// In en, this message translates to:
  /// **'Login wasn\'t completed. Check your input and try again ({code}).'**
  String accountLoginIncompleteCode(String code);

  /// No description provided for @accountInputFormatInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the format of your account, password or verification code'**
  String get accountInputFormatInvalid;

  /// No description provided for @accountLoginIncompleteSecure.
  ///
  /// In en, this message translates to:
  /// **'Login wasn\'t completed, or the login info couldn\'t be stored securely. Please try again.'**
  String get accountLoginIncompleteSecure;

  /// No description provided for @accountGetSmsFirst.
  ///
  /// In en, this message translates to:
  /// **'Get an SMS code first'**
  String get accountGetSmsFirst;

  /// No description provided for @accountCaptchaConfigExpired.
  ///
  /// In en, this message translates to:
  /// **'The captcha configuration has expired. Start the login again or sign in with a QR code.'**
  String get accountCaptchaConfigExpired;

  /// No description provided for @accountRestartLogin.
  ///
  /// In en, this message translates to:
  /// **'Please start the login again'**
  String get accountRestartLogin;

  /// No description provided for @accountRedoCaptcha.
  ///
  /// In en, this message translates to:
  /// **'Please complete the verification again'**
  String get accountRedoCaptcha;

  /// No description provided for @accountSessionRestoredOffline.
  ///
  /// In en, this message translates to:
  /// **'Local session restored. Permissions will be verified again when you\'re online.'**
  String get accountSessionRestoredOffline;

  /// No description provided for @accountSessionVerifyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t verify the local session right now. Please try again later.'**
  String get accountSessionVerifyUnavailable;

  /// No description provided for @accountSecureStorageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read secure storage, so guest mode is in use. Login info was not written to a regular file.'**
  String get accountSecureStorageUnavailable;

  /// No description provided for @accountQrExpired.
  ///
  /// In en, this message translates to:
  /// **'The QR code has expired. Please refresh.'**
  String get accountQrExpired;

  /// No description provided for @accountLoginIncompleteNoSave.
  ///
  /// In en, this message translates to:
  /// **'Login wasn\'t completed. Please try again. Login isn\'t kept when credentials can\'t be stored securely.'**
  String get accountLoginIncompleteNoSave;

  /// No description provided for @accountWebSessionInvalid.
  ///
  /// In en, this message translates to:
  /// **'No valid web login session was obtained. Try again or sign in with a QR code.'**
  String get accountWebSessionInvalid;

  /// No description provided for @accountSignedOutCleanupFailed.
  ///
  /// In en, this message translates to:
  /// **'Signed out, but some session resources couldn\'t be cleaned up. Please try again.'**
  String get accountSignedOutCleanupFailed;

  /// No description provided for @accountSignedOutCredentialDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'This session has ended, but the system credentials couldn\'t be deleted. Sign out again before closing the app.'**
  String get accountSignedOutCredentialDeleteFailed;

  /// No description provided for @accountPasswordSmsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Password and SMS login isn\'t supported in this environment'**
  String get accountPasswordSmsUnsupported;

  /// No description provided for @accountMyAccount.
  ///
  /// In en, this message translates to:
  /// **'My Account'**
  String get accountMyAccount;

  /// No description provided for @accountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get accountSignIn;

  /// No description provided for @accountSignInBilibili.
  ///
  /// In en, this message translates to:
  /// **'Sign In to Bilibili'**
  String get accountSignInBilibili;

  /// No description provided for @accountClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get accountClose;

  /// No description provided for @accountSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get accountSignedIn;

  /// No description provided for @accountProfilePage.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get accountProfilePage;

  /// No description provided for @accountSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get accountSignOut;

  /// No description provided for @accountQrScanned.
  ///
  /// In en, this message translates to:
  /// **'Scanned. Confirm on your phone.'**
  String get accountQrScanned;

  /// No description provided for @accountQrScanPrompt.
  ///
  /// In en, this message translates to:
  /// **'Scan with the Bilibili mobile app'**
  String get accountQrScanPrompt;

  /// No description provided for @accountSwitchLoginMethod.
  ///
  /// In en, this message translates to:
  /// **'Switch Login Method'**
  String get accountSwitchLoginMethod;

  /// No description provided for @accountWaitingWebLogin.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the website login to finish'**
  String get accountWaitingWebLogin;

  /// No description provided for @accountQrIntro.
  ///
  /// In en, this message translates to:
  /// **'Scan once to sign in and get your account\'s Web and App recommendations.\nYou can also keep watching as a guest.'**
  String get accountQrIntro;

  /// No description provided for @accountGetQrCode.
  ///
  /// In en, this message translates to:
  /// **'Get Login QR Code'**
  String get accountGetQrCode;

  /// No description provided for @accountPasswordSmsLogin.
  ///
  /// In en, this message translates to:
  /// **'Password / SMS Login'**
  String get accountPasswordSmsLogin;

  /// No description provided for @accountWebLogin.
  ///
  /// In en, this message translates to:
  /// **'Website Login'**
  String get accountWebLogin;

  /// No description provided for @accountLoginToSync.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync favorites, feed and watch history'**
  String get accountLoginToSync;

  /// No description provided for @accountSignInAction.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get accountSignInAction;

  /// No description provided for @accountLevel.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String accountLevel(String level);

  /// No description provided for @accountMaxLevel.
  ///
  /// In en, this message translates to:
  /// **'Max level · {experience}'**
  String accountMaxLevel(String experience);

  /// No description provided for @accountExperience.
  ///
  /// In en, this message translates to:
  /// **'EXP {current} / {next}'**
  String accountExperience(String current, String next);

  /// No description provided for @accountCoins.
  ///
  /// In en, this message translates to:
  /// **'Coins {count}'**
  String accountCoins(String count);

  /// No description provided for @accountProfileLoadRetry.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load profile. Tap to retry'**
  String get accountProfileLoadRetry;

  /// No description provided for @accountFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get accountFollowing;

  /// No description provided for @accountFollowers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get accountFollowers;

  /// No description provided for @accountPersonalCenter.
  ///
  /// In en, this message translates to:
  /// **'Personal Center'**
  String get accountPersonalCenter;

  /// No description provided for @accountMyMessages.
  ///
  /// In en, this message translates to:
  /// **'My Messages'**
  String get accountMyMessages;

  /// No description provided for @accountUnreadRetry.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get unread count. Retry'**
  String get accountUnreadRetry;

  /// No description provided for @accountHistory.
  ///
  /// In en, this message translates to:
  /// **'Watch History'**
  String get accountHistory;

  /// No description provided for @accountDownloadManager.
  ///
  /// In en, this message translates to:
  /// **'Download Manager'**
  String get accountDownloadManager;

  /// No description provided for @accountLiveCenter.
  ///
  /// In en, this message translates to:
  /// **'Live Center'**
  String get accountLiveCenter;

  /// No description provided for @accountRetryProfileWithReason.
  ///
  /// In en, this message translates to:
  /// **'{reason}. Retry account profile'**
  String accountRetryProfileWithReason(String reason);

  /// No description provided for @accountRetryProfile.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load account profile. Retry account profile'**
  String get accountRetryProfile;

  /// No description provided for @accountCoinPrefix.
  ///
  /// In en, this message translates to:
  /// **'Coins'**
  String get accountCoinPrefix;

  /// No description provided for @accountBCoinPrefix.
  ///
  /// In en, this message translates to:
  /// **'B-Coins'**
  String get accountBCoinPrefix;

  /// No description provided for @accountCoinSuffix.
  ///
  /// In en, this message translates to:
  /// **''**
  String get accountCoinSuffix;

  /// No description provided for @accountNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get accountNotSignedIn;

  /// No description provided for @accountExperienceProgress.
  ///
  /// In en, this message translates to:
  /// **'Experience progress'**
  String get accountExperienceProgress;

  /// No description provided for @accountExperienceProgressUnknown.
  ///
  /// In en, this message translates to:
  /// **'Experience progress unknown'**
  String get accountExperienceProgressUnknown;

  /// No description provided for @accountLoginToSyncWatching.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync your viewing'**
  String get accountLoginToSyncWatching;

  /// No description provided for @accountLoginCancelledReopen.
  ///
  /// In en, this message translates to:
  /// **'Login cancelled. Close this and sign in again.'**
  String get accountLoginCancelledReopen;

  /// No description provided for @accountVerifyInfoIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Verification info is incomplete'**
  String get accountVerifyInfoIncomplete;

  /// No description provided for @accountCaptchaLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the verification. Check your network and try again.'**
  String get accountCaptchaLoadFailed;

  /// No description provided for @accountVerifyIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Verification wasn\'t completed. Please try again later.'**
  String get accountVerifyIncomplete;

  /// No description provided for @accountVerifyBoundPhone.
  ///
  /// In en, this message translates to:
  /// **'Verify Linked Phone Number'**
  String get accountVerifyBoundPhone;

  /// No description provided for @accountClosePasswordSmsLogin.
  ///
  /// In en, this message translates to:
  /// **'Close password and SMS login'**
  String get accountClosePasswordSmsLogin;

  /// No description provided for @accountPasswordLogin.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get accountPasswordLogin;

  /// No description provided for @accountSmsLogin.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get accountSmsLogin;

  /// No description provided for @accountPhoneOrEmail.
  ///
  /// In en, this message translates to:
  /// **'Phone number / Email'**
  String get accountPhoneOrEmail;

  /// No description provided for @accountPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get accountPassword;

  /// No description provided for @accountCountryCode.
  ///
  /// In en, this message translates to:
  /// **'Country / region code'**
  String get accountCountryCode;

  /// No description provided for @accountPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get accountPhone;

  /// No description provided for @accountSmsCode.
  ///
  /// In en, this message translates to:
  /// **'SMS code'**
  String get accountSmsCode;

  /// No description provided for @accountResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds}s'**
  String accountResendIn(String seconds);

  /// No description provided for @accountGetSmsCode.
  ///
  /// In en, this message translates to:
  /// **'Get SMS Code'**
  String get accountGetSmsCode;

  /// No description provided for @accountProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get accountProcessing;

  /// No description provided for @commentLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load comments. Please try again later.'**
  String get commentLoadFailed;

  /// No description provided for @commentLocateUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This comment section doesn\'t support locating a comment'**
  String get commentLocateUnsupported;

  /// No description provided for @commentEmoteUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The emote service is temporarily unavailable'**
  String get commentEmoteUnavailable;

  /// No description provided for @commentNoEmotes.
  ///
  /// In en, this message translates to:
  /// **'No emotes available'**
  String get commentNoEmotes;

  /// No description provided for @commentResultUncertain.
  ///
  /// In en, this message translates to:
  /// **'The result can\'t be confirmed right now. Check the comments before trying again. It wasn\'t retried automatically.'**
  String get commentResultUncertain;

  /// No description provided for @commentImageRootOnly.
  ///
  /// In en, this message translates to:
  /// **'Images are only supported on top-level comments. Cancel the reply to post.'**
  String get commentImageRootOnly;

  /// No description provided for @commentImageUploadUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t upload comment images right now'**
  String get commentImageUploadUnavailable;

  /// No description provided for @commentSubmittedRestricted.
  ///
  /// In en, this message translates to:
  /// **'Comment submitted but not public yet. Check back later.'**
  String get commentSubmittedRestricted;

  /// No description provided for @commentReplySubmittedRestricted.
  ///
  /// In en, this message translates to:
  /// **'Reply submitted but not public yet. Check back later.'**
  String get commentReplySubmittedRestricted;

  /// No description provided for @commentSent.
  ///
  /// In en, this message translates to:
  /// **'Comment sent'**
  String get commentSent;

  /// No description provided for @commentReplySent.
  ///
  /// In en, this message translates to:
  /// **'Reply sent'**
  String get commentReplySent;

  /// No description provided for @commentSubmittedRefresh.
  ///
  /// In en, this message translates to:
  /// **'Comment submitted. Refresh to confirm whether it\'s visible.'**
  String get commentSubmittedRefresh;

  /// No description provided for @commentReplySubmittedRefresh.
  ///
  /// In en, this message translates to:
  /// **'Reply submitted. Refresh to confirm whether it\'s visible.'**
  String get commentReplySubmittedRefresh;

  /// No description provided for @commentImageFileLabel.
  ///
  /// In en, this message translates to:
  /// **'Comment images'**
  String get commentImageFileLabel;

  /// No description provided for @commentLocateTimeout.
  ///
  /// In en, this message translates to:
  /// **'Locating the comment timed out. Please try again later.'**
  String get commentLocateTimeout;

  /// No description provided for @commentVideoLinkTimeout.
  ///
  /// In en, this message translates to:
  /// **'Resolving the video link timed out. Please try again later.'**
  String get commentVideoLinkTimeout;

  /// No description provided for @commentVideoLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t resolve the video link. Check your network and try again.'**
  String get commentVideoLinkFailed;

  /// No description provided for @commentVideoLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'The video link format is invalid'**
  String get commentVideoLinkInvalid;

  /// No description provided for @commentShortLinkRedirectInvalid.
  ///
  /// In en, this message translates to:
  /// **'The short video link redirects abnormally'**
  String get commentShortLinkRedirectInvalid;

  /// No description provided for @commentRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get commentRequestCancelled;

  /// No description provided for @commentShortLinkNoTarget.
  ///
  /// In en, this message translates to:
  /// **'The short video link has no target address'**
  String get commentShortLinkNoTarget;

  /// No description provided for @commentShortLinkUnreachable.
  ///
  /// In en, this message translates to:
  /// **'The short video link is temporarily unreachable'**
  String get commentShortLinkUnreachable;

  /// No description provided for @commentTimeJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get commentTimeJustNow;

  /// No description provided for @commentTimeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String commentTimeMinutesAgo(int count);

  /// No description provided for @commentTimeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} h ago'**
  String commentTimeHoursAgo(int count);

  /// No description provided for @commentTimeYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday {time}'**
  String commentTimeYesterday(String time);

  /// No description provided for @commentTimeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} days ago'**
  String commentTimeDaysAgo(int count);

  /// No description provided for @profileBlockActionUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'The action wasn\'t confirmed. Refresh the blocklist status and try again.'**
  String get profileBlockActionUnconfirmed;

  /// No description provided for @profileBlocklistLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the blocklist status. Please try again.'**
  String get profileBlocklistLoadFailed;

  /// No description provided for @profileUploaderFallback.
  ///
  /// In en, this message translates to:
  /// **'Uploader'**
  String get profileUploaderFallback;

  /// No description provided for @profileFolderFallback.
  ///
  /// In en, this message translates to:
  /// **'Favorite folder'**
  String get profileFolderFallback;

  /// No description provided for @profileQueueTimeout.
  ///
  /// In en, this message translates to:
  /// **'Loading the playlist timed out. Please try again.'**
  String get profileQueueTimeout;

  /// No description provided for @profileNoPlayableUploads.
  ///
  /// In en, this message translates to:
  /// **'No playable public uploads'**
  String get profileNoPlayableUploads;

  /// No description provided for @profileNoPlayableInFolder.
  ///
  /// In en, this message translates to:
  /// **'No playable videos on this favorites page'**
  String get profileNoPlayableInFolder;

  /// No description provided for @profileVideoNotInFolder.
  ///
  /// In en, this message translates to:
  /// **'This video is no longer on the current favorites page. Refresh and try again.'**
  String get profileVideoNotInFolder;

  /// No description provided for @profileQueueLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the playlist right now. Please try again.'**
  String get profileQueueLoadFailed;

  /// No description provided for @profileLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the user profile right now. Please try again.'**
  String get profileLoadFailed;

  /// No description provided for @profileFollowGroupsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load follow groups right now. Please try again.'**
  String get profileFollowGroupsLoadFailed;

  /// No description provided for @profileGroupCreateInvalid.
  ///
  /// In en, this message translates to:
  /// **'The new group didn\'t return a valid ID'**
  String get profileGroupCreateInvalid;

  /// No description provided for @profileActionUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'The result wasn\'t confirmed. Refresh before trying again.'**
  String get profileActionUnconfirmed;

  /// No description provided for @profileRefreshFollowingFirst.
  ///
  /// In en, this message translates to:
  /// **'Refresh the follow management status before trying again'**
  String get profileRefreshFollowingFirst;

  /// No description provided for @profileDetailsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load extended profile info right now'**
  String get profileDetailsLoadFailed;

  /// No description provided for @profileLiveRoomLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load live room info right now. Please try again.'**
  String get profileLiveRoomLoadFailed;

  /// No description provided for @profileNoNewContent.
  ///
  /// In en, this message translates to:
  /// **'Several pages in a row had nothing new. Retry to keep loading.'**
  String get profileNoNewContent;

  /// No description provided for @profileContentLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load content right now. Please try again.'**
  String get profileContentLoadFailed;

  /// No description provided for @profileReportSessionChanged.
  ///
  /// In en, this message translates to:
  /// **'Your sign-in status changed. Close this and start the report again.'**
  String get profileReportSessionChanged;

  /// No description provided for @profileReportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Report cancelled. Close this window.'**
  String get profileReportCancelled;

  /// No description provided for @profileReportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t report right now. Please try again later.'**
  String get profileReportUnavailable;

  /// No description provided for @profileReportUncertain.
  ///
  /// In en, this message translates to:
  /// **'The report result wasn\'t confirmed. Please don\'t submit it again.'**
  String get profileReportUncertain;

  /// No description provided for @profileReportRejected.
  ///
  /// In en, this message translates to:
  /// **'The report wasn\'t accepted. Please try again later.'**
  String get profileReportRejected;

  /// No description provided for @profileFollowGroupsOwnerOnly.
  ///
  /// In en, this message translates to:
  /// **'You can only view your own follow groups'**
  String get profileFollowGroupsOwnerOnly;

  /// No description provided for @profileDefaultGroup.
  ///
  /// In en, this message translates to:
  /// **'Default Group'**
  String get profileDefaultGroup;

  /// No description provided for @profileContentNotFound.
  ///
  /// In en, this message translates to:
  /// **'The user or profile content doesn\'t exist. It may have been deleted.'**
  String get profileContentNotFound;

  /// No description provided for @profileContentRestricted.
  ///
  /// In en, this message translates to:
  /// **'This profile content isn\'t visible. It may be private or restricted.'**
  String get profileContentRestricted;

  /// No description provided for @profileFolderEntryUnplayable.
  ///
  /// In en, this message translates to:
  /// **'This favorite item can\'t be played'**
  String get profileFolderEntryUnplayable;

  /// No description provided for @profileAllFollowing.
  ///
  /// In en, this message translates to:
  /// **'All Following'**
  String get profileAllFollowing;

  /// No description provided for @profileMessageTapRetry.
  ///
  /// In en, this message translates to:
  /// **'{message}. Tap to retry'**
  String profileMessageTapRetry(String message);

  /// No description provided for @profileLibraryBangumi.
  ///
  /// In en, this message translates to:
  /// **'Following Anime'**
  String get profileLibraryBangumi;

  /// No description provided for @profileLibraryDrama.
  ///
  /// In en, this message translates to:
  /// **'Following Series'**
  String get profileLibraryDrama;

  /// No description provided for @profileFolderLabel.
  ///
  /// In en, this message translates to:
  /// **'Favorite Folders'**
  String get profileFolderLabel;

  /// No description provided for @profileSeriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get profileSeriesLabel;

  /// No description provided for @profileCollectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get profileCollectionLabel;

  /// No description provided for @profileVideoCountUnknown.
  ///
  /// In en, this message translates to:
  /// **'Video count unknown'**
  String get profileVideoCountUnknown;

  /// No description provided for @profileVideoCount.
  ///
  /// In en, this message translates to:
  /// **'{count} videos'**
  String profileVideoCount(int count);

  /// No description provided for @profilePlayTitle.
  ///
  /// In en, this message translates to:
  /// **'Play {title}'**
  String profilePlayTitle(String title);

  /// No description provided for @profileViewOriginalPost.
  ///
  /// In en, this message translates to:
  /// **'View Original Post'**
  String get profileViewOriginalPost;

  /// No description provided for @profileManageUser.
  ///
  /// In en, this message translates to:
  /// **'Manage {name}'**
  String profileManageUser(String name);

  /// No description provided for @profileWatched.
  ///
  /// In en, this message translates to:
  /// **'Watched'**
  String get profileWatched;

  /// No description provided for @profileViewsLabel.
  ///
  /// In en, this message translates to:
  /// **'Views'**
  String get profileViewsLabel;

  /// No description provided for @profileDanmakuLabel.
  ///
  /// In en, this message translates to:
  /// **'Danmaku'**
  String get profileDanmakuLabel;

  /// No description provided for @profilePublishedUnknown.
  ///
  /// In en, this message translates to:
  /// **'Publish date unknown'**
  String get profilePublishedUnknown;

  /// No description provided for @profilePublishedOn.
  ///
  /// In en, this message translates to:
  /// **'Published {date}'**
  String profilePublishedOn(String date);

  /// No description provided for @profileDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'User Profile'**
  String get profileDetailsTitle;

  /// No description provided for @profileNickname.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get profileNickname;

  /// No description provided for @profileLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get profileLevelLabel;

  /// No description provided for @profileMember.
  ///
  /// In en, this message translates to:
  /// **'Membership'**
  String get profileMember;

  /// No description provided for @profileVerification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get profileVerification;

  /// No description provided for @profileGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get profileGender;

  /// No description provided for @profileBirthday.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get profileBirthday;

  /// No description provided for @profileLikes.
  ///
  /// In en, this message translates to:
  /// **'Likes'**
  String get profileLikes;

  /// No description provided for @profileUploads.
  ///
  /// In en, this message translates to:
  /// **'Uploads'**
  String get profileUploads;

  /// No description provided for @profileUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get profileUnknown;

  /// No description provided for @profileBio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get profileBio;

  /// No description provided for @profileNoBio.
  ///
  /// In en, this message translates to:
  /// **'No bio yet'**
  String get profileNoBio;

  /// No description provided for @profileExtendedInfo.
  ///
  /// In en, this message translates to:
  /// **'Extended info: {message}'**
  String profileExtendedInfo(String message);

  /// No description provided for @profileReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Uploader'**
  String get profileReportTitle;

  /// No description provided for @profileUidLabel.
  ///
  /// In en, this message translates to:
  /// **'UID: {uid}'**
  String profileUidLabel(String uid);

  /// No description provided for @profileReportContentPrompt.
  ///
  /// In en, this message translates to:
  /// **'What to report (required, select one or more)'**
  String get profileReportContentPrompt;

  /// No description provided for @profileReportAvatar.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate avatar'**
  String get profileReportAvatar;

  /// No description provided for @profileReportNickname.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate nickname'**
  String get profileReportNickname;

  /// No description provided for @profileReportSignature.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate bio'**
  String get profileReportSignature;

  /// No description provided for @profileReportReasonPrompt.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional, select one)'**
  String get profileReportReasonPrompt;

  /// No description provided for @profileReasonSexual.
  ///
  /// In en, this message translates to:
  /// **'Pornographic or vulgar'**
  String get profileReasonSexual;

  /// No description provided for @profileReasonMisinformation.
  ///
  /// In en, this message translates to:
  /// **'Misinformation'**
  String get profileReasonMisinformation;

  /// No description provided for @profileReasonProhibited.
  ///
  /// In en, this message translates to:
  /// **'Prohibited content'**
  String get profileReasonProhibited;

  /// No description provided for @profileReasonPersonalAttack.
  ///
  /// In en, this message translates to:
  /// **'Personal attacks'**
  String get profileReasonPersonalAttack;

  /// No description provided for @profileReasonGamblingFraud.
  ///
  /// In en, this message translates to:
  /// **'Gambling or fraud'**
  String get profileReasonGamblingFraud;

  /// No description provided for @profileReasonIllegalPromotion.
  ///
  /// In en, this message translates to:
  /// **'Illegal traffic-diverting links'**
  String get profileReasonIllegalPromotion;

  /// No description provided for @profileSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting…'**
  String get profileSubmitting;

  /// No description provided for @profileSubmitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get profileSubmitReport;

  /// No description provided for @profileNewGroup.
  ///
  /// In en, this message translates to:
  /// **'New Group'**
  String get profileNewGroup;

  /// No description provided for @profileRenameGroup.
  ///
  /// In en, this message translates to:
  /// **'Rename Group'**
  String get profileRenameGroup;

  /// No description provided for @profileGroupName.
  ///
  /// In en, this message translates to:
  /// **'Group name'**
  String get profileGroupName;

  /// No description provided for @profileDeleteGroup.
  ///
  /// In en, this message translates to:
  /// **'Delete Group'**
  String get profileDeleteGroup;

  /// No description provided for @profileDeleteGroupMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”? Followed users in the group are kept.'**
  String profileDeleteGroupMessage(String name);

  /// No description provided for @profileDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get profileDelete;

  /// No description provided for @profileAddToBlocklist.
  ///
  /// In en, this message translates to:
  /// **'Add to Blocklist'**
  String get profileAddToBlocklist;

  /// No description provided for @profileUserUid.
  ///
  /// In en, this message translates to:
  /// **'User UID'**
  String get profileUserUid;

  /// No description provided for @profileBackToFollowing.
  ///
  /// In en, this message translates to:
  /// **'Back to Following'**
  String get profileBackToFollowing;

  /// No description provided for @profileBlocklistManage.
  ///
  /// In en, this message translates to:
  /// **'Blocklist Management'**
  String get profileBlocklistManage;

  /// No description provided for @profileSearchAllFollowing.
  ///
  /// In en, this message translates to:
  /// **'Search all following'**
  String get profileSearchAllFollowing;

  /// No description provided for @profileSearchFollowing.
  ///
  /// In en, this message translates to:
  /// **'Search following'**
  String get profileSearchFollowing;

  /// No description provided for @profileClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get profileClearSearch;

  /// No description provided for @profileFollowingSort.
  ///
  /// In en, this message translates to:
  /// **'Sort following'**
  String get profileFollowingSort;

  /// No description provided for @profileRecentFollowed.
  ///
  /// In en, this message translates to:
  /// **'Recently followed'**
  String get profileRecentFollowed;

  /// No description provided for @profileMostVisited.
  ///
  /// In en, this message translates to:
  /// **'Most visited'**
  String get profileMostVisited;

  /// No description provided for @profileFollowingManage.
  ///
  /// In en, this message translates to:
  /// **'Following management'**
  String get profileFollowingManage;

  /// No description provided for @profileGroupSort.
  ///
  /// In en, this message translates to:
  /// **'Sort Groups'**
  String get profileGroupSort;

  /// No description provided for @profileAllFollowingSearchResults.
  ///
  /// In en, this message translates to:
  /// **'Search results in all following'**
  String get profileAllFollowingSearchResults;

  /// No description provided for @profileRefreshFollowingState.
  ///
  /// In en, this message translates to:
  /// **'Refresh follow management status'**
  String get profileRefreshFollowingState;

  /// No description provided for @profileFollowAndGroupSettings.
  ///
  /// In en, this message translates to:
  /// **'Follow and Group Settings'**
  String get profileFollowAndGroupSettings;

  /// No description provided for @profileRemoveFromBlocklist.
  ///
  /// In en, this message translates to:
  /// **'Remove from Blocklist'**
  String get profileRemoveFromBlocklist;

  /// No description provided for @profileDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get profileDone;

  /// No description provided for @profileConfirmRemoveBlock.
  ///
  /// In en, this message translates to:
  /// **'Remove this user from the blocklist?'**
  String get profileConfirmRemoveBlock;

  /// No description provided for @profileConfirmAddBlock.
  ///
  /// In en, this message translates to:
  /// **'Add this user to the blocklist?'**
  String get profileConfirmAddBlock;

  /// No description provided for @profileConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get profileConfirm;

  /// No description provided for @profileEnterField.
  ///
  /// In en, this message translates to:
  /// **'Please enter {label}'**
  String profileEnterField(String label);

  /// No description provided for @profileMaxChars.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} characters'**
  String profileMaxChars(int count);

  /// No description provided for @profileEnterValidUid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid UID'**
  String get profileEnterValidUid;

  /// No description provided for @profileSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get profileSave;

  /// No description provided for @profileEnterLiveRoomLive.
  ///
  /// In en, this message translates to:
  /// **'Enter the live room (currently live)'**
  String get profileEnterLiveRoomLive;

  /// No description provided for @profileEnterLiveRoomOffline.
  ///
  /// In en, this message translates to:
  /// **'Enter the live room (not live right now)'**
  String get profileEnterLiveRoomOffline;

  /// No description provided for @profileNowLive.
  ///
  /// In en, this message translates to:
  /// **'Live Now'**
  String get profileNowLive;

  /// No description provided for @profileLiveRoom.
  ///
  /// In en, this message translates to:
  /// **'Live Room'**
  String get profileLiveRoom;

  /// No description provided for @profileMyHome.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileMyHome;

  /// No description provided for @profileViewAvatar.
  ///
  /// In en, this message translates to:
  /// **'View avatar'**
  String get profileViewAvatar;

  /// No description provided for @profileVip.
  ///
  /// In en, this message translates to:
  /// **'Premium member'**
  String get profileVip;

  /// No description provided for @profileBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get profileBack;

  /// No description provided for @profileMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More profile actions'**
  String get profileMoreActions;

  /// No description provided for @profileBlockStateLoading.
  ///
  /// In en, this message translates to:
  /// **'Reading blocklist status…'**
  String get profileBlockStateLoading;

  /// No description provided for @profileRefreshBlockState.
  ///
  /// In en, this message translates to:
  /// **'Refresh blocklist status'**
  String get profileRefreshBlockState;

  /// No description provided for @profileReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get profileReport;

  /// No description provided for @profileCopyUid.
  ///
  /// In en, this message translates to:
  /// **'Copy UID'**
  String get profileCopyUid;

  /// No description provided for @profileCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy Profile Link'**
  String get profileCopyLink;

  /// No description provided for @profileOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in Browser'**
  String get profileOpenInBrowser;

  /// No description provided for @profileRefreshHome.
  ///
  /// In en, this message translates to:
  /// **'Refresh Profile'**
  String get profileRefreshHome;

  /// No description provided for @profileCollapseBio.
  ///
  /// In en, this message translates to:
  /// **'Collapse bio'**
  String get profileCollapseBio;

  /// No description provided for @profileExpandBio.
  ///
  /// In en, this message translates to:
  /// **'Expand bio'**
  String get profileExpandBio;

  /// No description provided for @profileStatTooltip.
  ///
  /// In en, this message translates to:
  /// **'{label}: {count}'**
  String profileStatTooltip(String label, String count);

  /// No description provided for @profileLoadingQueue.
  ///
  /// In en, this message translates to:
  /// **'Loading playlist'**
  String get profileLoadingQueue;

  /// No description provided for @profilePlayAll.
  ///
  /// In en, this message translates to:
  /// **'Play All'**
  String get profilePlayAll;

  /// No description provided for @profileSortLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get profileSortLatest;

  /// No description provided for @profileSortMostPlayed.
  ///
  /// In en, this message translates to:
  /// **'Most played'**
  String get profileSortMostPlayed;

  /// No description provided for @profileSortMostFavorited.
  ///
  /// In en, this message translates to:
  /// **'Most favorited'**
  String get profileSortMostFavorited;

  /// No description provided for @profileSearchUploads.
  ///
  /// In en, this message translates to:
  /// **'Search uploads'**
  String get profileSearchUploads;

  /// No description provided for @profileCollapseSearch.
  ///
  /// In en, this message translates to:
  /// **'Collapse search'**
  String get profileCollapseSearch;

  /// No description provided for @profileExpandSearch.
  ///
  /// In en, this message translates to:
  /// **'Expand search'**
  String get profileExpandSearch;

  /// No description provided for @profileOrderDefault.
  ///
  /// In en, this message translates to:
  /// **'Default order'**
  String get profileOrderDefault;

  /// No description provided for @profileOrderReversed.
  ///
  /// In en, this message translates to:
  /// **'Reverse order'**
  String get profileOrderReversed;

  /// No description provided for @profileCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t copy. Please try again.'**
  String get profileCopyFailed;

  /// No description provided for @profileOpenHomeLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the profile link'**
  String get profileOpenHomeLinkFailed;

  /// No description provided for @profileReportSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Report submitted'**
  String get profileReportSubmitted;

  /// No description provided for @profileBlockConfirmAdd.
  ///
  /// In en, this message translates to:
  /// **'Add this user to the blocklist?'**
  String get profileBlockConfirmAdd;

  /// No description provided for @profileBlockConfirmRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove this user from the blocklist?'**
  String get profileBlockConfirmRemove;

  /// No description provided for @profileUidCopied.
  ///
  /// In en, this message translates to:
  /// **'UID copied'**
  String get profileUidCopied;

  /// No description provided for @profileLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Profile link copied'**
  String get profileLinkCopied;

  /// No description provided for @profileDirectMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get profileDirectMessage;

  /// No description provided for @profileLiveRoomMessage.
  ///
  /// In en, this message translates to:
  /// **'Live room: {message}'**
  String profileLiveRoomMessage(String message);

  /// No description provided for @profileDetailsRetry.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load extended info. Tap to retry'**
  String get profileDetailsRetry;

  /// No description provided for @profileVideoNotInFolderQueue.
  ///
  /// In en, this message translates to:
  /// **'This video isn\'t in the current favorites playlist. Refresh and try again.'**
  String get profileVideoNotInFolderQueue;

  /// No description provided for @profileOpenLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link. Please try again later.'**
  String get profileOpenLinkFailed;

  /// No description provided for @profileBackToFolders.
  ///
  /// In en, this message translates to:
  /// **'Back to favorite folders'**
  String get profileBackToFolders;

  /// No description provided for @profileBackToCollections.
  ///
  /// In en, this message translates to:
  /// **'Back to collections'**
  String get profileBackToCollections;

  /// No description provided for @profileSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort order ({order})'**
  String profileSortBy(String order);

  /// No description provided for @profileSectionNotPublic.
  ///
  /// In en, this message translates to:
  /// **'This user hasn\'t made the {section} list public'**
  String profileSectionNotPublic(String section);

  /// No description provided for @profileSectionEmpty.
  ///
  /// In en, this message translates to:
  /// **'No public content in {section}'**
  String profileSectionEmpty(String section);

  /// No description provided for @profileBlocklistEmpty.
  ///
  /// In en, this message translates to:
  /// **'The blocklist is empty'**
  String get profileBlocklistEmpty;

  /// No description provided for @profileNoMatchingFollowing.
  ///
  /// In en, this message translates to:
  /// **'No matching followed users found'**
  String get profileNoMatchingFollowing;

  /// No description provided for @profileNoMatchingFavorites.
  ///
  /// In en, this message translates to:
  /// **'No matching favorite videos found'**
  String get profileNoMatchingFavorites;

  /// No description provided for @profileShownCap.
  ///
  /// In en, this message translates to:
  /// **'Showing 500 items. Use search or sort to find more.'**
  String get profileShownCap;

  /// No description provided for @profileShownAll.
  ///
  /// In en, this message translates to:
  /// **'All visible content is shown'**
  String get profileShownAll;

  /// No description provided for @profileRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get profileRefresh;

  /// No description provided for @commentTitle.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get commentTitle;

  /// No description provided for @videoCollectionSubscriptionLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the subscription status. Please refresh.'**
  String get videoCollectionSubscriptionLoadFailed;

  /// No description provided for @videoCollectionSubscriptionUncertain.
  ///
  /// In en, this message translates to:
  /// **'The subscription result couldn\'t be confirmed. Refresh the status before trying again.'**
  String get videoCollectionSubscriptionUncertain;

  /// No description provided for @videoCollectionSubscriptionFailed.
  ///
  /// In en, this message translates to:
  /// **'The collection subscription action failed. Please try again later.'**
  String get videoCollectionSubscriptionFailed;

  /// No description provided for @videoRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get videoRequestCancelled;

  /// No description provided for @videoQueueTimeoutFavorites.
  ///
  /// In en, this message translates to:
  /// **'Loading favorite videos timed out. Please try again.'**
  String get videoQueueTimeoutFavorites;

  /// No description provided for @videoQueueTimeoutUploads.
  ///
  /// In en, this message translates to:
  /// **'Loading uploads timed out. Please try again.'**
  String get videoQueueTimeoutUploads;

  /// No description provided for @videoQueueNothingPlayable.
  ///
  /// In en, this message translates to:
  /// **'Nothing playable on this video\'s page'**
  String get videoQueueNothingPlayable;

  /// No description provided for @videoQueueNoNewFavorites.
  ///
  /// In en, this message translates to:
  /// **'Several pages in a row had no new favorite videos. Retry to keep loading.'**
  String get videoQueueNoNewFavorites;

  /// No description provided for @videoQueueNoNewUploads.
  ///
  /// In en, this message translates to:
  /// **'Several pages in a row had no new uploads. Retry to keep loading.'**
  String get videoQueueNoNewUploads;

  /// No description provided for @videoQueueLoadFailedFavorites.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load favorite videos right now. Please try again.'**
  String get videoQueueLoadFailedFavorites;

  /// No description provided for @videoQueueLoadFailedUploads.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load uploads right now. Please try again.'**
  String get videoQueueLoadFailedUploads;

  /// No description provided for @videoQueueSourceInvalid.
  ///
  /// In en, this message translates to:
  /// **'The playlist source is invalid'**
  String get videoQueueSourceInvalid;

  /// No description provided for @videoLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please sign in first'**
  String get videoLoginRequired;

  /// No description provided for @videoActionSucceeded.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get videoActionSucceeded;

  /// No description provided for @videoWatchLaterUncertain.
  ///
  /// In en, this message translates to:
  /// **'The result of adding couldn\'t be confirmed. Refresh and check your Watch Later list, or try again.'**
  String get videoWatchLaterUncertain;

  /// No description provided for @videoResultUncertain.
  ///
  /// In en, this message translates to:
  /// **'The result couldn\'t be confirmed and wasn\'t retried automatically. Check the status before trying again.'**
  String get videoResultUncertain;

  /// No description provided for @videoVipDanmakuRequired.
  ///
  /// In en, this message translates to:
  /// **'Colored danmaku requires an active premium membership'**
  String get videoVipDanmakuRequired;

  /// No description provided for @videoActionFailed.
  ///
  /// In en, this message translates to:
  /// **'The action failed. Please try again later.'**
  String get videoActionFailed;

  /// No description provided for @videoFollowUncertain.
  ///
  /// In en, this message translates to:
  /// **'The follow result couldn\'t be confirmed. Refresh the status before trying again.'**
  String get videoFollowUncertain;

  /// No description provided for @videoGroupUncertain.
  ///
  /// In en, this message translates to:
  /// **'The group result couldn\'t be confirmed. Refresh the status before trying again.'**
  String get videoGroupUncertain;

  /// No description provided for @videoAuthorActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load uploader info or complete the action. Please try again.'**
  String get videoAuthorActionFailed;

  /// No description provided for @videoUploadsOf.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s uploads'**
  String videoUploadsOf(String name);

  /// No description provided for @videoFollowersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} followers'**
  String videoFollowersCount(String count);

  /// No description provided for @videoLikesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} likes'**
  String videoLikesCount(String count);

  /// No description provided for @videoExpandInfo.
  ///
  /// In en, this message translates to:
  /// **'Expand video info'**
  String get videoExpandInfo;

  /// No description provided for @videoFeaturedLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading featured videos…'**
  String get videoFeaturedLoading;

  /// No description provided for @videoFeaturedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No featured videos'**
  String get videoFeaturedEmpty;

  /// No description provided for @videoReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get videoReload;

  /// No description provided for @videoMessageRetry.
  ///
  /// In en, this message translates to:
  /// **'{message} · Retry'**
  String videoMessageRetry(String message);

  /// No description provided for @videoDetailLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load video details'**
  String get videoDetailLoadFailed;

  /// No description provided for @videoPartNotFound.
  ///
  /// In en, this message translates to:
  /// **'This video part wasn\'t found'**
  String get videoPartNotFound;

  /// No description provided for @videoInfo.
  ///
  /// In en, this message translates to:
  /// **'Video Info'**
  String get videoInfo;

  /// No description provided for @videoAccessGranted.
  ///
  /// In en, this message translates to:
  /// **'This account has watch access. The playable content is whatever the server returns.'**
  String get videoAccessGranted;

  /// No description provided for @videoAccessCharging.
  ///
  /// In en, this message translates to:
  /// **'Watching the full video requires the charging tier set by the uploader. If you already have it, sign in with that account. To get it or watch a preview, go to the official website.'**
  String get videoAccessCharging;

  /// No description provided for @videoAccessPurchase.
  ///
  /// In en, this message translates to:
  /// **'Watching the full video requires a purchase. If you already bought it, sign in with that account. To buy it or watch a preview, go to the official website.'**
  String get videoAccessPurchase;

  /// No description provided for @videoGoToBilibili.
  ///
  /// In en, this message translates to:
  /// **'Go to Bilibili'**
  String get videoGoToBilibili;

  /// No description provided for @videoOpenOfficialFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the official page'**
  String get videoOpenOfficialFailed;

  /// No description provided for @videoCoinCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check the coin status right now. Please try again.'**
  String get videoCoinCheckFailed;

  /// No description provided for @videoCoinRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Coin status refreshed. Please check it before giving coins.'**
  String get videoCoinRefreshed;

  /// No description provided for @videoAlreadyCoined.
  ///
  /// In en, this message translates to:
  /// **'You\'ve already given coins to this video'**
  String get videoAlreadyCoined;

  /// No description provided for @videoCoinTitle.
  ///
  /// In en, this message translates to:
  /// **'Give Coins to Video'**
  String get videoCoinTitle;

  /// No description provided for @videoCoinPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose how many coins to give this time'**
  String get videoCoinPrompt;

  /// No description provided for @videoCoinCount.
  ///
  /// In en, this message translates to:
  /// **'{count} coins'**
  String videoCoinCount(int count);

  /// No description provided for @videoCoinCaptchaFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the coin security check. Please try again later.'**
  String get videoCoinCaptchaFailed;

  /// No description provided for @videoFoldersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load favorite folders. Please try again.'**
  String get videoFoldersLoadFailed;

  /// No description provided for @videoCopyLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t copy the video link'**
  String get videoCopyLinkFailed;

  /// No description provided for @videoLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Video link copied'**
  String get videoLinkCopied;

  /// No description provided for @videoMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get videoMore;

  /// No description provided for @videoStoryMode.
  ///
  /// In en, this message translates to:
  /// **'Swipe to Watch'**
  String get videoStoryMode;

  /// No description provided for @videoDownload.
  ///
  /// In en, this message translates to:
  /// **'Download Video'**
  String get videoDownload;

  /// No description provided for @videoAddedWatchLater.
  ///
  /// In en, this message translates to:
  /// **'Added to Watch Later'**
  String get videoAddedWatchLater;

  /// No description provided for @videoLiked.
  ///
  /// In en, this message translates to:
  /// **'Liked'**
  String get videoLiked;

  /// No description provided for @videoLikeWithCount.
  ///
  /// In en, this message translates to:
  /// **'Like {count}'**
  String videoLikeWithCount(String count);

  /// No description provided for @videoCoinCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Check coin status'**
  String get videoCoinCheckStatus;

  /// No description provided for @videoCoinedCount.
  ///
  /// In en, this message translates to:
  /// **'Gave {count} coins'**
  String videoCoinedCount(int count);

  /// No description provided for @videoCoinWithCount.
  ///
  /// In en, this message translates to:
  /// **'Coin {count}'**
  String videoCoinWithCount(String count);

  /// No description provided for @videoCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get videoCheck;

  /// No description provided for @videoFavorited.
  ///
  /// In en, this message translates to:
  /// **'Favorited'**
  String get videoFavorited;

  /// No description provided for @videoFavoriteWithCount.
  ///
  /// In en, this message translates to:
  /// **'Favorite {count}'**
  String videoFavoriteWithCount(String count);

  /// No description provided for @videoShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get videoShare;

  /// No description provided for @videoOfficialPage.
  ///
  /// In en, this message translates to:
  /// **'Official page'**
  String get videoOfficialPage;

  /// No description provided for @videoOfficialShort.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get videoOfficialShort;

  /// No description provided for @videoLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get videoLike;

  /// No description provided for @videoCoin.
  ///
  /// In en, this message translates to:
  /// **'Coin'**
  String get videoCoin;

  /// No description provided for @videoFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get videoFavorite;

  /// No description provided for @videoFavoriteTo.
  ///
  /// In en, this message translates to:
  /// **'Save to'**
  String get videoFavoriteTo;

  /// No description provided for @videoNoFavoriteFolders.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any favorite folders yet. Create one on Bilibili first.'**
  String get videoNoFavoriteFolders;

  /// No description provided for @videoAuthorStats.
  ///
  /// In en, this message translates to:
  /// **'{followers} followers · {likes} likes'**
  String videoAuthorStats(String followers, String likes);

  /// No description provided for @videoRefreshAuthor.
  ///
  /// In en, this message translates to:
  /// **'Refresh uploader info'**
  String get videoRefreshAuthor;

  /// No description provided for @videoBranchLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading story options…'**
  String get videoBranchLoading;

  /// No description provided for @videoBranchLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load story options'**
  String get videoBranchLoadFailed;

  /// No description provided for @videoRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get videoRetry;

  /// No description provided for @videoRestart.
  ///
  /// In en, this message translates to:
  /// **'Watch from the start'**
  String get videoRestart;

  /// No description provided for @videoPartsHeading.
  ///
  /// In en, this message translates to:
  /// **'Video parts · {count} P'**
  String videoPartsHeading(int count);

  /// No description provided for @videoJumpTop.
  ///
  /// In en, this message translates to:
  /// **'Jump to top'**
  String get videoJumpTop;

  /// No description provided for @videoJumpBottom.
  ///
  /// In en, this message translates to:
  /// **'Jump to bottom'**
  String get videoJumpBottom;

  /// No description provided for @videoJumpCurrent.
  ///
  /// In en, this message translates to:
  /// **'Jump to current'**
  String get videoJumpCurrent;

  /// No description provided for @videoPlayAscending.
  ///
  /// In en, this message translates to:
  /// **'Play in order'**
  String get videoPlayAscending;

  /// No description provided for @videoPlayDescending.
  ///
  /// In en, this message translates to:
  /// **'Play in reverse'**
  String get videoPlayDescending;

  /// No description provided for @videoOrderAscending.
  ///
  /// In en, this message translates to:
  /// **'In order'**
  String get videoOrderAscending;

  /// No description provided for @videoOrderDescending.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get videoOrderDescending;

  /// No description provided for @videoPlayCount.
  ///
  /// In en, this message translates to:
  /// **'{count} views'**
  String videoPlayCount(String count);

  /// No description provided for @videoSubProcessing.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get videoSubProcessing;

  /// No description provided for @videoSubReading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get videoSubReading;

  /// No description provided for @videoSubRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get videoSubRefreshStatus;

  /// No description provided for @videoSubscribed.
  ///
  /// In en, this message translates to:
  /// **'Subscribed'**
  String get videoSubscribed;

  /// No description provided for @videoSubscribeCollection.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Collection'**
  String get videoSubscribeCollection;

  /// No description provided for @videoRefreshSubscription.
  ///
  /// In en, this message translates to:
  /// **'Refresh collection subscription status'**
  String get videoRefreshSubscription;

  /// No description provided for @videoUnsubscribeCollection.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribe from collection'**
  String get videoUnsubscribeCollection;

  /// No description provided for @videoLoginFirst.
  ///
  /// In en, this message translates to:
  /// **'Sign in first to continue'**
  String get videoLoginFirst;

  /// No description provided for @videoUnsubscribed.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribed'**
  String get videoUnsubscribed;

  /// No description provided for @videoSubscribedCollection.
  ///
  /// In en, this message translates to:
  /// **'Subscribed to the collection'**
  String get videoSubscribedCollection;

  /// No description provided for @videoCollapseParts.
  ///
  /// In en, this message translates to:
  /// **'Collapse parts'**
  String get videoCollapseParts;

  /// No description provided for @videoExpandParts.
  ///
  /// In en, this message translates to:
  /// **'Expand parts'**
  String get videoExpandParts;

  /// No description provided for @videoPartsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load parts'**
  String get videoPartsLoadFailed;

  /// No description provided for @videoNoParts.
  ///
  /// In en, this message translates to:
  /// **'No parts'**
  String get videoNoParts;

  /// No description provided for @videoNoCommentInfo.
  ///
  /// In en, this message translates to:
  /// **'No comment info'**
  String get videoNoCommentInfo;

  /// No description provided for @videoPlayerNotReady.
  ///
  /// In en, this message translates to:
  /// **'The player isn\'t ready yet'**
  String get videoPlayerNotReady;

  /// No description provided for @videoDanmakuSent.
  ///
  /// In en, this message translates to:
  /// **'Danmaku sent'**
  String get videoDanmakuSent;

  /// No description provided for @videoDanmakuHintSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Send a friendly danmaku to share the moment'**
  String get videoDanmakuHintSignedIn;

  /// No description provided for @videoDanmakuHintGuest.
  ///
  /// In en, this message translates to:
  /// **'Sign in to send danmaku'**
  String get videoDanmakuHintGuest;

  /// No description provided for @videoDanmakuVerifyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Check the result of the last danmaku to resume sending'**
  String get videoDanmakuVerifyTooltip;

  /// No description provided for @videoDanmakuVerified.
  ///
  /// In en, this message translates to:
  /// **'Checked'**
  String get videoDanmakuVerified;

  /// No description provided for @videoSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get videoSending;

  /// No description provided for @videoSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get videoSend;

  /// No description provided for @videoStaffTitle.
  ///
  /// In en, this message translates to:
  /// **'Creators'**
  String get videoStaffTitle;

  /// No description provided for @videoStaffCount.
  ///
  /// In en, this message translates to:
  /// **'{count} people'**
  String videoStaffCount(int count);

  /// No description provided for @videoCollapseStaff.
  ///
  /// In en, this message translates to:
  /// **'Collapse creators'**
  String get videoCollapseStaff;

  /// No description provided for @videoExpandStaff.
  ///
  /// In en, this message translates to:
  /// **'Expand creators'**
  String get videoExpandStaff;

  /// No description provided for @videoTagsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading tags…'**
  String get videoTagsLoading;

  /// No description provided for @videoTagsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load tags. Tap to retry'**
  String get videoTagsLoadFailed;

  /// No description provided for @videoTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get videoTags;

  /// No description provided for @videoSearchTag.
  ///
  /// In en, this message translates to:
  /// **'Search: {tag}'**
  String videoSearchTag(String tag);

  /// No description provided for @videoDetailLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading video details…'**
  String get videoDetailLoading;

  /// No description provided for @videoDetailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Video details unavailable'**
  String get videoDetailUnavailable;

  /// No description provided for @videoNoPlayableParts.
  ///
  /// In en, this message translates to:
  /// **'This video has no playable parts'**
  String get videoNoPlayableParts;

  /// No description provided for @videoCollectionAndRelated.
  ///
  /// In en, this message translates to:
  /// **'Collection & Related'**
  String get videoCollectionAndRelated;

  /// No description provided for @videoRelated.
  ///
  /// In en, this message translates to:
  /// **'Related'**
  String get videoRelated;

  /// No description provided for @videoSynopsis.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get videoSynopsis;

  /// No description provided for @videoCollapseInfo.
  ///
  /// In en, this message translates to:
  /// **'Collapse video info'**
  String get videoCollapseInfo;

  /// No description provided for @videoLoadingNext.
  ///
  /// In en, this message translates to:
  /// **'Loading the next video…'**
  String get videoLoadingNext;

  /// No description provided for @videoCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get videoCollapse;

  /// No description provided for @videoExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get videoExpand;

  /// No description provided for @videoInteractive.
  ///
  /// In en, this message translates to:
  /// **'Interactive video'**
  String get videoInteractive;

  /// No description provided for @videoNoDescription.
  ///
  /// In en, this message translates to:
  /// **'The uploader hasn\'t written a description'**
  String get videoNoDescription;

  /// No description provided for @videoRelatedLoadStopped.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load related videos. Continuous playback stopped.'**
  String get videoRelatedLoadStopped;

  /// No description provided for @videoClosePlaylistTitle.
  ///
  /// In en, this message translates to:
  /// **'Close the playlist?'**
  String get videoClosePlaylistTitle;

  /// No description provided for @videoClosePlaylistMessage.
  ///
  /// In en, this message translates to:
  /// **'After closing, the current video plays as a regular video.'**
  String get videoClosePlaylistMessage;

  /// No description provided for @videoRemovedFromWatchLater.
  ///
  /// In en, this message translates to:
  /// **'Removed from Watch Later'**
  String get videoRemovedFromWatchLater;

  /// No description provided for @videoRemoveUncertain.
  ///
  /// In en, this message translates to:
  /// **'The removal couldn\'t be confirmed. Refresh and check your Watch Later list.'**
  String get videoRemoveUncertain;

  /// No description provided for @videoRelatedLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading related videos…'**
  String get videoRelatedLoading;

  /// No description provided for @videoRelatedLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load related videos'**
  String get videoRelatedLoadFailed;

  /// No description provided for @videoNoRelated.
  ///
  /// In en, this message translates to:
  /// **'No related videos'**
  String get videoNoRelated;

  /// No description provided for @videoItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String videoItemCount(int count);

  /// No description provided for @videoClosePlaylistTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close playlist'**
  String get videoClosePlaylistTooltip;

  /// No description provided for @videoLoadPrevious.
  ///
  /// In en, this message translates to:
  /// **'Load earlier videos'**
  String get videoLoadPrevious;

  /// No description provided for @videoLoadMoreUploads.
  ///
  /// In en, this message translates to:
  /// **'Load more uploads'**
  String get videoLoadMoreUploads;

  /// No description provided for @videoLoadMoreVideos.
  ///
  /// In en, this message translates to:
  /// **'Load more videos'**
  String get videoLoadMoreVideos;

  /// No description provided for @browseAdjustSplitWidth.
  ///
  /// In en, this message translates to:
  /// **'Adjust article and comment widths'**
  String get browseAdjustSplitWidth;

  /// No description provided for @browseAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get browseAll;

  /// No description provided for @browseAllFeed.
  ///
  /// In en, this message translates to:
  /// **'All feed'**
  String get browseAllFeed;

  /// No description provided for @browseAllMyFavorites.
  ///
  /// In en, this message translates to:
  /// **'All my favorites'**
  String get browseAllMyFavorites;

  /// No description provided for @browseAllSite.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get browseAllSite;

  /// No description provided for @browseAppIdentityUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This environment does not support App recommendation identity settings.'**
  String get browseAppIdentityUnsupported;

  /// No description provided for @browseAppLoginExpired.
  ///
  /// In en, this message translates to:
  /// **'The App sign-in has expired. Sign in again from the account menu.'**
  String get browseAppLoginExpired;

  /// No description provided for @browseAppSourceUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The recommendation service doesn\'t support the App source'**
  String get browseAppSourceUnsupported;

  /// No description provided for @browseAreaName.
  ///
  /// In en, this message translates to:
  /// **'Category {name}'**
  String browseAreaName(String name);

  /// No description provided for @browseArticle.
  ///
  /// In en, this message translates to:
  /// **'Article'**
  String get browseArticle;

  /// No description provided for @browseArticleCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get browseArticleCollection;

  /// No description provided for @browseArticleCollectionInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid collection link'**
  String get browseArticleCollectionInvalid;

  /// No description provided for @browseArticleComments.
  ///
  /// In en, this message translates to:
  /// **'Article Comments'**
  String get browseArticleComments;

  /// No description provided for @browseArticleCommentsClosed.
  ///
  /// In en, this message translates to:
  /// **'Comments are closed for this article'**
  String get browseArticleCommentsClosed;

  /// No description provided for @browseArticleCommentsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Comments aren\'t supported for this article. View them on the official page.'**
  String get browseArticleCommentsUnsupported;

  /// No description provided for @browseArticleCount.
  ///
  /// In en, this message translates to:
  /// **'{count} articles'**
  String browseArticleCount(String count);

  /// No description provided for @browseArticleLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Article link copied'**
  String get browseArticleLinkCopied;

  /// No description provided for @browseArticleLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid article link'**
  String get browseArticleLinkInvalid;

  /// No description provided for @browseArticleListNotFound.
  ///
  /// In en, this message translates to:
  /// **'The collection doesn\'t exist or was deleted'**
  String get browseArticleListNotFound;

  /// No description provided for @browseArticleLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the article. Please try again later.'**
  String get browseArticleLoadFailed;

  /// No description provided for @browseArticleNotFound.
  ///
  /// In en, this message translates to:
  /// **'The article doesn\'t exist or was deleted'**
  String get browseArticleNotFound;

  /// No description provided for @browseArticleSaveUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the favorite result. Refresh to check or retry manually.'**
  String get browseArticleSaveUncertain;

  /// No description provided for @browseArticleServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The article service is unavailable'**
  String get browseArticleServiceUnavailable;

  /// No description provided for @browseArticleWithId.
  ///
  /// In en, this message translates to:
  /// **'Article {id}'**
  String browseArticleWithId(String id);

  /// No description provided for @browseAuthorsLoadFailedTap.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the uploader list. Tap to retry.'**
  String get browseAuthorsLoadFailedTap;

  /// No description provided for @browseAuthorsNoNew.
  ///
  /// In en, this message translates to:
  /// **'No new uploaders. Retry to keep loading.'**
  String get browseAuthorsNoNew;

  /// No description provided for @browseAuthorsPageStalled.
  ///
  /// In en, this message translates to:
  /// **'Uploader list paging did not advance. Please try again.'**
  String get browseAuthorsPageStalled;

  /// No description provided for @browseBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get browseBack;

  /// No description provided for @browseBackToChat.
  ///
  /// In en, this message translates to:
  /// **'Back to chat'**
  String get browseBackToChat;

  /// No description provided for @browseCannotEditFolder.
  ///
  /// In en, this message translates to:
  /// **'This account can\'t edit this folder'**
  String get browseCannotEditFolder;

  /// No description provided for @browseCannotOpenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Can\'t open the browser. Please try again later.'**
  String get browseCannotOpenBrowser;

  /// No description provided for @browseCannotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Can\'t open the link. Please try again later.'**
  String get browseCannotOpenLink;

  /// No description provided for @browseCannotOpenRecommendation.
  ///
  /// In en, this message translates to:
  /// **'Can\'t open this recommendation. Please try again later.'**
  String get browseCannotOpenRecommendation;

  /// No description provided for @browseCannotOpenWebsite.
  ///
  /// In en, this message translates to:
  /// **'Can\'t open the official website'**
  String get browseCannotOpenWebsite;

  /// No description provided for @browseCategoriesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load categories'**
  String get browseCategoriesLoadFailed;

  /// No description provided for @browseCategoryAnimals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get browseCategoryAnimals;

  /// No description provided for @browseCategoryAnimation.
  ///
  /// In en, this message translates to:
  /// **'Animation'**
  String get browseCategoryAnimation;

  /// No description provided for @browseCategoryArticle.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get browseCategoryArticle;

  /// No description provided for @browseCategoryArticleList.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get browseCategoryArticleList;

  /// No description provided for @browseCategoryCinema.
  ///
  /// In en, this message translates to:
  /// **'Movies & Series'**
  String get browseCategoryCinema;

  /// No description provided for @browseCategoryCourse.
  ///
  /// In en, this message translates to:
  /// **'Courses'**
  String get browseCategoryCourse;

  /// No description provided for @browseCategoryEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get browseCategoryEntertainment;

  /// No description provided for @browseCategoryFashion.
  ///
  /// In en, this message translates to:
  /// **'Fashion'**
  String get browseCategoryFashion;

  /// No description provided for @browseCategoryFilmTv.
  ///
  /// In en, this message translates to:
  /// **'Film & TV'**
  String get browseCategoryFilmTv;

  /// No description provided for @browseCategoryFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get browseCategoryFood;

  /// No description provided for @browseCategoryGaming.
  ///
  /// In en, this message translates to:
  /// **'Gaming'**
  String get browseCategoryGaming;

  /// No description provided for @browseCategoryKichiku.
  ///
  /// In en, this message translates to:
  /// **'Kichiku'**
  String get browseCategoryKichiku;

  /// No description provided for @browseCategoryKnowledge.
  ///
  /// In en, this message translates to:
  /// **'Knowledge'**
  String get browseCategoryKnowledge;

  /// No description provided for @browseCategoryLifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get browseCategoryLifestyle;

  /// No description provided for @browseCategoryMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get browseCategoryMusic;

  /// No description provided for @browseCategoryTech.
  ///
  /// In en, this message translates to:
  /// **'Tech'**
  String get browseCategoryTech;

  /// No description provided for @browseChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get browseChat;

  /// No description provided for @browseClearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get browseClearHistory;

  /// No description provided for @browseClearHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'This clears all cloud watch history for this account on every device, including videos, movies and series, live streams, articles and courses. This can\'t be undone.'**
  String get browseClearHistoryBody;

  /// No description provided for @browseClearHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear watch history?'**
  String get browseClearHistoryTitle;

  /// No description provided for @browseClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get browseClearSearch;

  /// No description provided for @browseClearUncertain.
  ///
  /// In en, this message translates to:
  /// **'Clear result unconfirmed. Refresh to check.'**
  String get browseClearUncertain;

  /// No description provided for @browseCloudHistoryCleared.
  ///
  /// In en, this message translates to:
  /// **'Cloud watch history cleared'**
  String get browseCloudHistoryCleared;

  /// No description provided for @browseCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get browseCollapse;

  /// No description provided for @browseCollapseAreas.
  ///
  /// In en, this message translates to:
  /// **'Collapse categories'**
  String get browseCollapseAreas;

  /// No description provided for @browseCollapseLiveInfo.
  ///
  /// In en, this message translates to:
  /// **'Collapse live info'**
  String get browseCollapseLiveInfo;

  /// No description provided for @browseCollapseRoomDetails.
  ///
  /// In en, this message translates to:
  /// **'Collapse room details'**
  String get browseCollapseRoomDetails;

  /// No description provided for @browseCollapseSearch.
  ///
  /// In en, this message translates to:
  /// **'Collapse search'**
  String get browseCollapseSearch;

  /// No description provided for @browseCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get browseCollection;

  /// No description provided for @browseCollectionEmpty.
  ///
  /// In en, this message translates to:
  /// **'This collection has no articles'**
  String get browseCollectionEmpty;

  /// No description provided for @browseCollectionLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the collection'**
  String get browseCollectionLoadFailed;

  /// No description provided for @browseCollectionWithId.
  ///
  /// In en, this message translates to:
  /// **'Collection {id}'**
  String browseCollectionWithId(String id);

  /// No description provided for @browseComment.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get browseComment;

  /// No description provided for @browseConfirmCancel.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get browseConfirmCancel;

  /// No description provided for @browseConfirmClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get browseConfirmClear;

  /// No description provided for @browseConfirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get browseConfirmDelete;

  /// No description provided for @browseContentLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load content. Please try again.'**
  String get browseContentLoadFailed;

  /// No description provided for @browseCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Copy failed. Please try again.'**
  String get browseCopyFailed;

  /// No description provided for @browseCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get browseCopyLink;

  /// No description provided for @browseCreatedOn.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String browseCreatedOn(String date);

  /// No description provided for @browseCreatedUnknown.
  ///
  /// In en, this message translates to:
  /// **'Creation time unknown'**
  String get browseCreatedUnknown;

  /// No description provided for @browseDanmakuSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send Danmaku. Please try again later.'**
  String get browseDanmakuSendFailed;

  /// No description provided for @browseDanmakuSent.
  ///
  /// In en, this message translates to:
  /// **'Danmaku sent'**
  String get browseDanmakuSent;

  /// No description provided for @browseDeleteFolder.
  ///
  /// In en, this message translates to:
  /// **'Delete folder'**
  String get browseDeleteFolder;

  /// No description provided for @browseDeleteFolderConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete the folder “{title}”? Favorites inside it will also be deleted. This can\'t be undone.'**
  String browseDeleteFolderConfirm(String title);

  /// No description provided for @browseDeleteFolderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Deleting the folder isn\'t available right now'**
  String get browseDeleteFolderUnavailable;

  /// No description provided for @browseDeleteRecord.
  ///
  /// In en, this message translates to:
  /// **'Delete record'**
  String get browseDeleteRecord;

  /// No description provided for @browseDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting'**
  String get browseDeleting;

  /// No description provided for @browseDescriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get browseDescriptionOptional;

  /// No description provided for @browseDesktopSourceUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The recommendation service doesn\'t support the desktop source'**
  String get browseDesktopSourceUnsupported;

  /// No description provided for @browseDynamicCursorStalled.
  ///
  /// In en, this message translates to:
  /// **'Feed paging did not advance. Please try again.'**
  String get browseDynamicCursorStalled;

  /// No description provided for @browseDynamicFilterUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Feed can\'t be filtered by uploader right now'**
  String get browseDynamicFilterUnavailable;

  /// No description provided for @browseEditFolderTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit folder'**
  String get browseEditFolderTitle;

  /// No description provided for @browseEditInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit info'**
  String get browseEditInfo;

  /// No description provided for @browseEmoticonHint.
  ///
  /// In en, this message translates to:
  /// **'Pick one, then tap Send. Locked emoticons depend on account permissions.'**
  String get browseEmoticonHint;

  /// No description provided for @browseEmoticonsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load emoticons. Please try again.'**
  String get browseEmoticonsLoadFailed;

  /// No description provided for @browseExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get browseExpand;

  /// No description provided for @browseExpandAreas.
  ///
  /// In en, this message translates to:
  /// **'Expand categories'**
  String get browseExpandAreas;

  /// No description provided for @browseExpandLiveInfo.
  ///
  /// In en, this message translates to:
  /// **'Expand live info'**
  String get browseExpandLiveInfo;

  /// No description provided for @browseExpandRoomDetails.
  ///
  /// In en, this message translates to:
  /// **'Expand room details'**
  String get browseExpandRoomDetails;

  /// No description provided for @browseExpandSearch.
  ///
  /// In en, this message translates to:
  /// **'Expand search'**
  String get browseExpandSearch;

  /// No description provided for @browseFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get browseFavorite;

  /// No description provided for @browseFavoriteFilterUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Favorites can\'t be filtered right now'**
  String get browseFavoriteFilterUnavailable;

  /// No description provided for @browseFavoriteFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get browseFavoriteFolder;

  /// No description provided for @browseFavoriteMissingId.
  ///
  /// In en, this message translates to:
  /// **'This favorite has no video ID. Please refresh.'**
  String get browseFavoriteMissingId;

  /// No description provided for @browseFavoriteSnapshotExpired.
  ///
  /// In en, this message translates to:
  /// **'The favorites snapshot has expired. Refresh and try again.'**
  String get browseFavoriteSnapshotExpired;

  /// No description provided for @browseFavoritesLoadTimeout.
  ///
  /// In en, this message translates to:
  /// **'Loading favorites timed out. Please try again.'**
  String get browseFavoritesLoadTimeout;

  /// No description provided for @browseFavoritesNoPlayable.
  ///
  /// In en, this message translates to:
  /// **'No playable videos on this favorites page'**
  String get browseFavoritesNoPlayable;

  /// No description provided for @browseFavoritesVideoGone.
  ///
  /// In en, this message translates to:
  /// **'This video is no longer on this favorites page. Refresh and try again.'**
  String get browseFavoritesVideoGone;

  /// No description provided for @browseFeaturedLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load Featured. Please try again.'**
  String get browseFeaturedLoadFailed;

  /// No description provided for @browseFeaturedNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching videos in this batch'**
  String get browseFeaturedNoMatch;

  /// No description provided for @browseFeaturedUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The Popular Featured service is unavailable'**
  String get browseFeaturedUnavailable;

  /// No description provided for @browseFeedbackLimit.
  ///
  /// In en, this message translates to:
  /// **'The feedback limit for this session has been reached'**
  String get browseFeedbackLimit;

  /// No description provided for @browseFeedbackReasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a feedback reason for this video'**
  String get browseFeedbackReasonRequired;

  /// No description provided for @browseFeedbackTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many feedback actions. Please try again later.'**
  String get browseFeedbackTooMany;

  /// No description provided for @browseFeedbackUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Recommendation feedback can\'t be submitted right now'**
  String get browseFeedbackUnavailable;

  /// No description provided for @browseFeedbackUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the feedback result. You can retry manually.'**
  String get browseFeedbackUncertain;

  /// No description provided for @browseFeedbackUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Feedback isn\'t supported for this recommendation. Refresh and try again.'**
  String get browseFeedbackUnsupported;

  /// No description provided for @browseFolderActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Folder action failed. Please try again.'**
  String get browseFolderActionFailed;

  /// No description provided for @browseFolderDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete the folder. Please try again.'**
  String get browseFolderDeleteFailed;

  /// No description provided for @browseFolderDeleteUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the folder deletion. Refresh the list to check.'**
  String get browseFolderDeleteUncertain;

  /// No description provided for @browseFolderDeleted.
  ///
  /// In en, this message translates to:
  /// **'Folder deleted'**
  String get browseFolderDeleted;

  /// No description provided for @browseFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get browseFolderName;

  /// No description provided for @browseFolderNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a folder name'**
  String get browseFolderNameRequired;

  /// No description provided for @browseFolderSaveUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the save result. Reload the server info first.'**
  String get browseFolderSaveUncertain;

  /// No description provided for @browseFolderServerInfoLoaded.
  ///
  /// In en, this message translates to:
  /// **'Server info loaded. Review it before saving.'**
  String get browseFolderServerInfoLoaded;

  /// No description provided for @browseFolderUpdated.
  ///
  /// In en, this message translates to:
  /// **'Folder updated'**
  String get browseFolderUpdated;

  /// No description provided for @browseFollowAnime.
  ///
  /// In en, this message translates to:
  /// **'Follow anime'**
  String get browseFollowAnime;

  /// No description provided for @browseFollowDrama.
  ///
  /// In en, this message translates to:
  /// **'Follow series'**
  String get browseFollowDrama;

  /// No description provided for @browseHistoryActionUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the result. Refresh the history to check.'**
  String get browseHistoryActionUncertain;

  /// No description provided for @browseHistoryActions.
  ///
  /// In en, this message translates to:
  /// **'History actions'**
  String get browseHistoryActions;

  /// No description provided for @browseHistoryCursorStalled.
  ///
  /// In en, this message translates to:
  /// **'History paging did not advance. Refresh and try again.'**
  String get browseHistoryCursorStalled;

  /// No description provided for @browseHistoryEmptyAll.
  ///
  /// In en, this message translates to:
  /// **'No cloud watch history yet'**
  String get browseHistoryEmptyAll;

  /// No description provided for @browseHistoryEmptyCategory.
  ///
  /// In en, this message translates to:
  /// **'No {category} watch history yet'**
  String browseHistoryEmptyCategory(String category);

  /// No description provided for @browseHistoryLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Showing 500 records. Try another keyword to keep searching.'**
  String get browseHistoryLimitReached;

  /// No description provided for @browseHistoryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load history'**
  String get browseHistoryLoadFailed;

  /// No description provided for @browseHistoryLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view your cloud watch history'**
  String get browseHistoryLoginRequired;

  /// No description provided for @browseHistoryMissingId.
  ///
  /// In en, this message translates to:
  /// **'This record has no history ID. Refresh and try again.'**
  String get browseHistoryMissingId;

  /// No description provided for @browseHistoryNoNewRecords.
  ///
  /// In en, this message translates to:
  /// **'No new records across several pages. Retry to keep loading.'**
  String get browseHistoryNoNewRecords;

  /// No description provided for @browseHistoryNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching watch records. Try another keyword.'**
  String get browseHistoryNoResults;

  /// No description provided for @browseHistoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'History actions are unavailable'**
  String get browseHistoryUnavailable;

  /// No description provided for @browseIncludedInCollection.
  ///
  /// In en, this message translates to:
  /// **'In collection'**
  String get browseIncludedInCollection;

  /// No description provided for @browseInvalidCinemaUrl.
  ///
  /// In en, this message translates to:
  /// **'Invalid movie/series link'**
  String get browseInvalidCinemaUrl;

  /// No description provided for @browseInvalidLiveUrl.
  ///
  /// In en, this message translates to:
  /// **'Invalid live room link'**
  String get browseInvalidLiveUrl;

  /// No description provided for @browseItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String browseItemCount(String count);

  /// No description provided for @browseLastSeenHere.
  ///
  /// In en, this message translates to:
  /// **'You left off here'**
  String get browseLastSeenHere;

  /// No description provided for @browseLegacyLoginCleanupFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear the old sign-in info. Please sign in again.'**
  String get browseLegacyLoginCleanupFailed;

  /// No description provided for @browseLegacyLoginInvalid.
  ///
  /// In en, this message translates to:
  /// **'The old sign-in info is invalid. Sign in again from the account menu.'**
  String get browseLegacyLoginInvalid;

  /// No description provided for @browseLike.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get browseLike;

  /// No description provided for @browseLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get browseLinkCopied;

  /// No description provided for @browseLiveAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'Live Danmaku authentication failed. Refresh or sign in again.'**
  String get browseLiveAuthFailed;

  /// No description provided for @browseLiveChatRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Chat history can\'t be updated right now'**
  String get browseLiveChatRefreshFailed;

  /// No description provided for @browseLiveConnectInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Live Danmaku connection interrupted'**
  String get browseLiveConnectInterrupted;

  /// No description provided for @browseLiveConnectTimeout.
  ///
  /// In en, this message translates to:
  /// **'Live Danmaku connection timed out'**
  String get browseLiveConnectTimeout;

  /// No description provided for @browseLiveDanmakuConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Can\'t connect to live Danmaku right now. Please try again.'**
  String get browseLiveDanmakuConnectFailed;

  /// No description provided for @browseLiveDanmakuConnected.
  ///
  /// In en, this message translates to:
  /// **'Live Danmaku connected'**
  String get browseLiveDanmakuConnected;

  /// No description provided for @browseLiveDanmakuConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to live Danmaku…'**
  String get browseLiveDanmakuConnecting;

  /// No description provided for @browseLiveDanmakuDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Live Danmaku disconnected'**
  String get browseLiveDanmakuDisconnected;

  /// No description provided for @browseLiveDanmakuPaused.
  ///
  /// In en, this message translates to:
  /// **'Live Danmaku paused'**
  String get browseLiveDanmakuPaused;

  /// No description provided for @browseLiveDanmakuReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting live Danmaku…'**
  String get browseLiveDanmakuReconnecting;

  /// No description provided for @browseLiveEmoticons.
  ///
  /// In en, this message translates to:
  /// **'Live emoticons'**
  String get browseLiveEmoticons;

  /// No description provided for @browseLiveHistoryPolling.
  ///
  /// In en, this message translates to:
  /// **'Chat history · refreshes periodically'**
  String get browseLiveHistoryPolling;

  /// No description provided for @browseLiveHistoryReportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to report live watch history'**
  String get browseLiveHistoryReportFailed;

  /// No description provided for @browseLiveLimited.
  ///
  /// In en, this message translates to:
  /// **'Live Danmaku requests are limited. Please try again later.'**
  String get browseLiveLimited;

  /// No description provided for @browseLiveNow.
  ///
  /// In en, this message translates to:
  /// **'Live now'**
  String get browseLiveNow;

  /// No description provided for @browseLiveNowDot.
  ///
  /// In en, this message translates to:
  /// **'● Live'**
  String get browseLiveNowDot;

  /// No description provided for @browseLiveProtocolIncompatible.
  ///
  /// In en, this message translates to:
  /// **'Live Danmaku data is not compatible. Please try again.'**
  String get browseLiveProtocolIncompatible;

  /// No description provided for @browseLiveRoomInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid live room ID'**
  String get browseLiveRoomInvalid;

  /// No description provided for @browseLiveRoomLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'The live room can\'t be loaded right now. Please try again.'**
  String get browseLiveRoomLoadFailed;

  /// No description provided for @browseLiveSendRejected.
  ///
  /// In en, this message translates to:
  /// **'Sending was rejected. Check mute status, message length or emoticon permissions.'**
  String get browseLiveSendRejected;

  /// No description provided for @browseLiveSendUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the send result. Check the chat before sending again.'**
  String get browseLiveSendUncertain;

  /// No description provided for @browseLiveSuperChatRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Super Chats can\'t be updated right now'**
  String get browseLiveSuperChatRefreshFailed;

  /// No description provided for @browseLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get browseLoadMore;

  /// No description provided for @browseLoadMoreAuthors.
  ///
  /// In en, this message translates to:
  /// **'Load more uploaders'**
  String get browseLoadMoreAuthors;

  /// No description provided for @browseLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load more'**
  String get browseLoadMoreFailed;

  /// No description provided for @browseLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get browseLoading;

  /// No description provided for @browseLoadingArticle.
  ///
  /// In en, this message translates to:
  /// **'Loading article…'**
  String get browseLoadingArticle;

  /// No description provided for @browseLoadingCollection.
  ///
  /// In en, this message translates to:
  /// **'Loading collection…'**
  String get browseLoadingCollection;

  /// No description provided for @browseLoadingLiveRoom.
  ///
  /// In en, this message translates to:
  /// **'Loading live room…'**
  String get browseLoadingLiveRoom;

  /// No description provided for @browseLoadingRecentMessages.
  ///
  /// In en, this message translates to:
  /// **'Loading recent messages…'**
  String get browseLoadingRecentMessages;

  /// No description provided for @browseLoadingSc.
  ///
  /// In en, this message translates to:
  /// **'Loading SC…'**
  String get browseLoadingSc;

  /// No description provided for @browseLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please sign in first'**
  String get browseLoginRequired;

  /// No description provided for @browseLoginStateChanged.
  ///
  /// In en, this message translates to:
  /// **'Sign-in status changed. Close and reopen this.'**
  String get browseLoginStateChanged;

  /// No description provided for @browseMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get browseMoreActions;

  /// No description provided for @browseMoreContentLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load more content'**
  String get browseMoreContentLoadFailed;

  /// No description provided for @browseMoreHistoryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load more history'**
  String get browseMoreHistoryLoadFailed;

  /// No description provided for @browseNoChatMessages.
  ///
  /// In en, this message translates to:
  /// **'No chat messages'**
  String get browseNoChatMessages;

  /// No description provided for @browseNoFeedbackReasons.
  ///
  /// In en, this message translates to:
  /// **'No feedback reasons are available for this recommendation'**
  String get browseNoFeedbackReasons;

  /// No description provided for @browseNoLiveEmoticons.
  ///
  /// In en, this message translates to:
  /// **'No emoticons available in this room'**
  String get browseNoLiveEmoticons;

  /// No description provided for @browseNoMatchingFavorites.
  ///
  /// In en, this message translates to:
  /// **'No matching favorite videos found'**
  String get browseNoMatchingFavorites;

  /// No description provided for @browseNoNewContentRetry.
  ///
  /// In en, this message translates to:
  /// **'No new content across several pages. Retry to keep loading.'**
  String get browseNoNewContentRetry;

  /// No description provided for @browseNoNewVideosRetry.
  ///
  /// In en, this message translates to:
  /// **'No new videos across several pages. Retry to keep loading.'**
  String get browseNoNewVideosRetry;

  /// No description provided for @browseNoSc.
  ///
  /// In en, this message translates to:
  /// **'No SC'**
  String get browseNoSc;

  /// No description provided for @browseNoUpdates.
  ///
  /// In en, this message translates to:
  /// **'No updates'**
  String get browseNoUpdates;

  /// No description provided for @browseNoVideosHere.
  ///
  /// In en, this message translates to:
  /// **'No videos here yet'**
  String get browseNoVideosHere;

  /// No description provided for @browseNotInterested.
  ///
  /// In en, this message translates to:
  /// **'Not interested'**
  String get browseNotInterested;

  /// No description provided for @browseNotLive.
  ///
  /// In en, this message translates to:
  /// **'Not live'**
  String get browseNotLive;

  /// No description provided for @browseNotLiveDot.
  ///
  /// In en, this message translates to:
  /// **'● Not live'**
  String get browseNotLiveDot;

  /// No description provided for @browseNotUnlockedYet.
  ///
  /// In en, this message translates to:
  /// **'Not unlocked yet'**
  String get browseNotUnlockedYet;

  /// No description provided for @browseNothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get browseNothingHere;

  /// No description provided for @browseOnlyDeleteOwnFolder.
  ///
  /// In en, this message translates to:
  /// **'You can only delete folders you created'**
  String get browseOnlyDeleteOwnFolder;

  /// No description provided for @browseOnlyEditOwnFolder.
  ///
  /// In en, this message translates to:
  /// **'You can only edit folders you created'**
  String get browseOnlyEditOwnFolder;

  /// No description provided for @browseOnlyOperateOwnFolder.
  ///
  /// In en, this message translates to:
  /// **'You can only manage folders you created'**
  String get browseOnlyOperateOwnFolder;

  /// No description provided for @browseOpenExternal.
  ///
  /// In en, this message translates to:
  /// **'Open externally ↗'**
  String get browseOpenExternal;

  /// No description provided for @browseOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get browseOpenInBrowser;

  /// No description provided for @browsePgcBusy.
  ///
  /// In en, this message translates to:
  /// **'Too many detail requests. Please try again later.'**
  String get browsePgcBusy;

  /// No description provided for @browsePgcCollapseInfo.
  ///
  /// In en, this message translates to:
  /// **'Collapse {kind} info'**
  String browsePgcCollapseInfo(String kind);

  /// No description provided for @browsePgcCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy playback link'**
  String get browsePgcCopyLink;

  /// No description provided for @browsePgcCourseBusy.
  ///
  /// In en, this message translates to:
  /// **'Too many course detail requests. Please try again later.'**
  String get browsePgcCourseBusy;

  /// No description provided for @browsePgcCourseCatalog.
  ///
  /// In en, this message translates to:
  /// **'Course Contents'**
  String get browsePgcCourseCatalog;

  /// No description provided for @browsePgcCourseHistoryFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read learning history. Starting from the first playable lesson.'**
  String get browsePgcCourseHistoryFailed;

  /// No description provided for @browsePgcCourseLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Course details can\'t be loaded right now. Please try again.'**
  String get browsePgcCourseLoadFailed;

  /// No description provided for @browsePgcDanmakuCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Danmaku'**
  String browsePgcDanmakuCount(String count);

  /// No description provided for @browsePgcDanmakuHint.
  ///
  /// In en, this message translates to:
  /// **'Send a friendly Danmaku to mark the moment'**
  String get browsePgcDanmakuHint;

  /// No description provided for @browsePgcDetailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The {kind} details can\'t be loaded right now'**
  String browsePgcDetailUnavailable(String kind);

  /// No description provided for @browsePgcDownloadEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Download episodes'**
  String get browsePgcDownloadEpisodes;

  /// No description provided for @browsePgcEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get browsePgcEpisodes;

  /// No description provided for @browsePgcExpandInfo.
  ///
  /// In en, this message translates to:
  /// **'Expand {kind} info'**
  String browsePgcExpandInfo(String kind);

  /// No description provided for @browsePgcFollowCount.
  ///
  /// In en, this message translates to:
  /// **'{count} following'**
  String browsePgcFollowCount(String count);

  /// No description provided for @browsePgcFollowFailed.
  ///
  /// In en, this message translates to:
  /// **'Follow action failed. Please try again later.'**
  String get browsePgcFollowFailed;

  /// No description provided for @browsePgcFollowLogin.
  ///
  /// In en, this message translates to:
  /// **'Sign in before following anime'**
  String get browsePgcFollowLogin;

  /// No description provided for @browsePgcFollowLoginDrama.
  ///
  /// In en, this message translates to:
  /// **'Sign in before following series'**
  String get browsePgcFollowLoginDrama;

  /// No description provided for @browsePgcFollowUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the follow result. Refresh the status before trying again.'**
  String get browsePgcFollowUncertain;

  /// No description provided for @browsePgcFollowedAnime.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get browsePgcFollowedAnime;

  /// No description provided for @browsePgcFollowedDrama.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get browsePgcFollowedDrama;

  /// No description provided for @browsePgcHistoryFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read watch history. Starting from the first episode.'**
  String get browsePgcHistoryFailed;

  /// No description provided for @browsePgcInstructor.
  ///
  /// In en, this message translates to:
  /// **'Instructor · {name}'**
  String browsePgcInstructor(String name);

  /// No description provided for @browsePgcKindCourse.
  ///
  /// In en, this message translates to:
  /// **'course'**
  String get browsePgcKindCourse;

  /// No description provided for @browsePgcKindFilm.
  ///
  /// In en, this message translates to:
  /// **'title'**
  String get browsePgcKindFilm;

  /// No description provided for @browsePgcLessonNotFound.
  ///
  /// In en, this message translates to:
  /// **'The specified lesson was not found'**
  String get browsePgcLessonNotFound;

  /// No description provided for @browsePgcLessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get browsePgcLessons;

  /// No description provided for @browsePgcLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Details can\'t be loaded right now. Please try again.'**
  String get browsePgcLoadFailed;

  /// No description provided for @browsePgcLoadingDetail.
  ///
  /// In en, this message translates to:
  /// **'Loading {kind} details…'**
  String browsePgcLoadingDetail(String kind);

  /// No description provided for @browsePgcMissingCourseId.
  ///
  /// In en, this message translates to:
  /// **'Missing course or lesson ID'**
  String get browsePgcMissingCourseId;

  /// No description provided for @browsePgcMissingSeasonId.
  ///
  /// In en, this message translates to:
  /// **'Missing series or title ID'**
  String get browsePgcMissingSeasonId;

  /// No description provided for @browsePgcMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More {kind} actions'**
  String browsePgcMoreActions(String kind);

  /// No description provided for @browsePgcNoEpisodes.
  ///
  /// In en, this message translates to:
  /// **'No episodes yet'**
  String get browsePgcNoEpisodes;

  /// No description provided for @browsePgcNoLessons.
  ///
  /// In en, this message translates to:
  /// **'No lessons yet'**
  String get browsePgcNoLessons;

  /// No description provided for @browsePgcNoLessonsInCourse.
  ///
  /// In en, this message translates to:
  /// **'This course has no lessons yet'**
  String get browsePgcNoLessonsInCourse;

  /// No description provided for @browsePgcNoSelectableEpisodes.
  ///
  /// In en, this message translates to:
  /// **'This title has no selectable episodes yet'**
  String get browsePgcNoSelectableEpisodes;

  /// No description provided for @browsePgcNoSynopsis.
  ///
  /// In en, this message translates to:
  /// **'No synopsis'**
  String get browsePgcNoSynopsis;

  /// No description provided for @browsePgcRating.
  ///
  /// In en, this message translates to:
  /// **'{score} pts'**
  String browsePgcRating(String score);

  /// No description provided for @browsePgcRefreshDetail.
  ///
  /// In en, this message translates to:
  /// **'Refresh {kind} details'**
  String browsePgcRefreshDetail(String kind);

  /// No description provided for @browsePgcRefreshFollowAnime.
  ///
  /// In en, this message translates to:
  /// **'Refresh follow status'**
  String get browsePgcRefreshFollowAnime;

  /// No description provided for @browsePgcRefreshFollowDrama.
  ///
  /// In en, this message translates to:
  /// **'Refresh follow status'**
  String get browsePgcRefreshFollowDrama;

  /// No description provided for @browsePgcSendUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the send result. Check before sending again. It was not retried automatically.'**
  String get browsePgcSendUncertain;

  /// No description provided for @browsePgcSeriesTitle.
  ///
  /// In en, this message translates to:
  /// **'{title} series'**
  String browsePgcSeriesTitle(String title);

  /// No description provided for @browsePgcSignInPurchased.
  ///
  /// In en, this message translates to:
  /// **'Sign in with the purchasing account'**
  String get browsePgcSignInPurchased;

  /// No description provided for @browsePgcSignInToFollowAnime.
  ///
  /// In en, this message translates to:
  /// **'Sign in to follow'**
  String get browsePgcSignInToFollowAnime;

  /// No description provided for @browsePgcSignInToFollowDrama.
  ///
  /// In en, this message translates to:
  /// **'Sign in to follow'**
  String get browsePgcSignInToFollowDrama;

  /// No description provided for @browsePgcSynopsis.
  ///
  /// In en, this message translates to:
  /// **'Synopsis'**
  String get browsePgcSynopsis;

  /// No description provided for @browsePgcUnfollowAnime.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get browsePgcUnfollowAnime;

  /// No description provided for @browsePgcUnfollowDrama.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get browsePgcUnfollowDrama;

  /// No description provided for @browsePgcVerifyToResume.
  ///
  /// In en, this message translates to:
  /// **'Verify the previous Danmaku result to resume sending'**
  String get browsePgcVerifyToResume;

  /// No description provided for @browsePgcVipColorDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Color Danmaku requires an active premium membership'**
  String get browsePgcVipColorDanmaku;

  /// No description provided for @browsePlayAll.
  ///
  /// In en, this message translates to:
  /// **'Play all'**
  String get browsePlayAll;

  /// No description provided for @browsePlays.
  ///
  /// In en, this message translates to:
  /// **'{count} plays'**
  String browsePlays(String count);

  /// No description provided for @browsePopularLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load Popular content'**
  String get browsePopularLoadFailed;

  /// No description provided for @browsePopularity.
  ///
  /// In en, this message translates to:
  /// **'Popularity {value}'**
  String browsePopularity(String value);

  /// No description provided for @browsePrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get browsePrivate;

  /// No description provided for @browsePrivateFolder.
  ///
  /// In en, this message translates to:
  /// **'Private folder'**
  String get browsePrivateFolder;

  /// No description provided for @browseProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get browseProcessing;

  /// No description provided for @browsePublic.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get browsePublic;

  /// No description provided for @browsePublicVisible.
  ///
  /// In en, this message translates to:
  /// **'Public, visible to everyone'**
  String get browsePublicVisible;

  /// No description provided for @browsePublishTimeRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many publish-time requests'**
  String get browsePublishTimeRateLimited;

  /// No description provided for @browseRankingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The rankings service is unavailable'**
  String get browseRankingUnavailable;

  /// No description provided for @browseReadsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} reads'**
  String browseReadsCount(String count);

  /// No description provided for @browseRecentUpdates.
  ///
  /// In en, this message translates to:
  /// **'Recently updated'**
  String get browseRecentUpdates;

  /// No description provided for @browseRecommendationTypeUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This recommendation type can\'t be opened yet'**
  String get browseRecommendationTypeUnsupported;

  /// No description provided for @browseReconnectDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Reconnect Danmaku'**
  String get browseReconnectDanmaku;

  /// No description provided for @browseRecordDeleted.
  ///
  /// In en, this message translates to:
  /// **'Watch record deleted'**
  String get browseRecordDeleted;

  /// No description provided for @browseRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get browseRefresh;

  /// No description provided for @browseRefreshAuthors.
  ///
  /// In en, this message translates to:
  /// **'Refresh uploader list'**
  String get browseRefreshAuthors;

  /// No description provided for @browseRefreshCloudHistory.
  ///
  /// In en, this message translates to:
  /// **'Refresh cloud watch history'**
  String get browseRefreshCloudHistory;

  /// No description provided for @browseRefreshLikeState.
  ///
  /// In en, this message translates to:
  /// **'Refresh like status'**
  String get browseRefreshLikeState;

  /// No description provided for @browseRefreshMessages.
  ///
  /// In en, this message translates to:
  /// **'Refresh messages'**
  String get browseRefreshMessages;

  /// No description provided for @browseRefreshSc.
  ///
  /// In en, this message translates to:
  /// **'Refresh SC'**
  String get browseRefreshSc;

  /// No description provided for @browseRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get browseRefreshStatus;

  /// No description provided for @browseRefreshVideos.
  ///
  /// In en, this message translates to:
  /// **'Refresh videos'**
  String get browseRefreshVideos;

  /// No description provided for @browseReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get browseReload;

  /// No description provided for @browseRelogForFeedback.
  ///
  /// In en, this message translates to:
  /// **'Sign in again from the account menu before giving App recommendation feedback'**
  String get browseRelogForFeedback;

  /// No description provided for @browseRemoveLimit.
  ///
  /// In en, this message translates to:
  /// **'The removal limit for this session has been reached'**
  String get browseRemoveLimit;

  /// No description provided for @browseRemovedFromWatchLater.
  ///
  /// In en, this message translates to:
  /// **'Removed from Watch Later'**
  String get browseRemovedFromWatchLater;

  /// No description provided for @browseRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get browseRequestCancelled;

  /// No description provided for @browseRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get browseRetry;

  /// No description provided for @browseRoomId.
  ///
  /// In en, this message translates to:
  /// **'Room {id}'**
  String browseRoomId(String id);

  /// No description provided for @browseSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get browseSave;

  /// No description provided for @browseSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get browseSaving;

  /// No description provided for @browseScTotal.
  ///
  /// In en, this message translates to:
  /// **'{count} SC in total'**
  String browseScTotal(String count);

  /// No description provided for @browseSearchHistory.
  ///
  /// In en, this message translates to:
  /// **'Search watch history'**
  String get browseSearchHistory;

  /// No description provided for @browseSecondsLeft.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s left'**
  String browseSecondsLeft(String seconds);

  /// No description provided for @browseSectionAnimeIndex.
  ///
  /// In en, this message translates to:
  /// **'Anime Index'**
  String get browseSectionAnimeIndex;

  /// No description provided for @browseSectionDefaultFolder.
  ///
  /// In en, this message translates to:
  /// **'Default Folder'**
  String get browseSectionDefaultFolder;

  /// No description provided for @browseSectionDocumentary.
  ///
  /// In en, this message translates to:
  /// **'Documentaries'**
  String get browseSectionDocumentary;

  /// No description provided for @browseSectionGuochuangIndex.
  ///
  /// In en, this message translates to:
  /// **'Chinese Animation Index'**
  String get browseSectionGuochuangIndex;

  /// No description provided for @browseSectionImageText.
  ///
  /// In en, this message translates to:
  /// **'Posts'**
  String get browseSectionImageText;

  /// No description provided for @browseSectionLatestVideos.
  ///
  /// In en, this message translates to:
  /// **'Latest Videos'**
  String get browseSectionLatestVideos;

  /// No description provided for @browseSectionMovies.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get browseSectionMovies;

  /// No description provided for @browseSectionMyAnime.
  ///
  /// In en, this message translates to:
  /// **'My Anime'**
  String get browseSectionMyAnime;

  /// No description provided for @browseSectionMyDrama.
  ///
  /// In en, this message translates to:
  /// **'My Series'**
  String get browseSectionMyDrama;

  /// No description provided for @browseSectionMyFolders.
  ///
  /// In en, this message translates to:
  /// **'My Folders'**
  String get browseSectionMyFolders;

  /// No description provided for @browseSectionPopularAll.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get browseSectionPopularAll;

  /// No description provided for @browseSectionPrecious.
  ///
  /// In en, this message translates to:
  /// **'Must-Watch'**
  String get browseSectionPrecious;

  /// No description provided for @browseSectionSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get browseSectionSchedule;

  /// No description provided for @browseSectionSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Collections & Subscriptions'**
  String get browseSectionSubscriptions;

  /// No description provided for @browseSectionTv.
  ///
  /// In en, this message translates to:
  /// **'TV Series'**
  String get browseSectionTv;

  /// No description provided for @browseSectionUnfinished.
  ///
  /// In en, this message translates to:
  /// **'Unfinished'**
  String get browseSectionUnfinished;

  /// No description provided for @browseSectionVariety.
  ///
  /// In en, this message translates to:
  /// **'Variety'**
  String get browseSectionVariety;

  /// No description provided for @browseSectionVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get browseSectionVideo;

  /// No description provided for @browseSectionWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly Picks'**
  String get browseSectionWeekly;

  /// No description provided for @browseSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get browseSend;

  /// No description provided for @browseSendFriendlyDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Send a friendly Danmaku'**
  String get browseSendFriendlyDanmaku;

  /// No description provided for @browseSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get browseSending;

  /// No description provided for @browseShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get browseShare;

  /// No description provided for @browseShareToMessages.
  ///
  /// In en, this message translates to:
  /// **'Share to messages'**
  String get browseShareToMessages;

  /// No description provided for @browseShowingEntries.
  ///
  /// In en, this message translates to:
  /// **'Showing {count} items. Refresh to reload.'**
  String browseShowingEntries(String count);

  /// No description provided for @browseSignInAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get browseSignInAccount;

  /// No description provided for @browseSignInToGiveFeedback.
  ///
  /// In en, this message translates to:
  /// **'Sign in before giving recommendation feedback'**
  String get browseSignInToGiveFeedback;

  /// No description provided for @browseSignInToSendDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Sign in to send Danmaku'**
  String get browseSignInToSendDanmaku;

  /// No description provided for @browseSignInToView.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view {name}'**
  String browseSignInToView(String name);

  /// No description provided for @browseSplitRatio.
  ///
  /// In en, this message translates to:
  /// **'Article {percent}% · Comments {rest}%'**
  String browseSplitRatio(String percent, String rest);

  /// No description provided for @browseSplitSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save the split ratio. Please try again.'**
  String get browseSplitSaveFailed;

  /// No description provided for @browseStreamerInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid streamer account'**
  String get browseStreamerInvalid;

  /// No description provided for @browseStreamerOffline.
  ///
  /// In en, this message translates to:
  /// **'The streamer isn\'t live yet'**
  String get browseStreamerOffline;

  /// No description provided for @browseSuperChatSemantics.
  ///
  /// In en, this message translates to:
  /// **'{name}, Super Chat {price} yuan'**
  String browseSuperChatSemantics(String name, String price);

  /// No description provided for @browseSwitchToAscending.
  ///
  /// In en, this message translates to:
  /// **'Switch to ascending order'**
  String get browseSwitchToAscending;

  /// No description provided for @browseSwitchToDescending.
  ///
  /// In en, this message translates to:
  /// **'Switch to descending order'**
  String get browseSwitchToDescending;

  /// No description provided for @browseSwitchToGrid.
  ///
  /// In en, this message translates to:
  /// **'Switch to grid'**
  String get browseSwitchToGrid;

  /// No description provided for @browseSwitchToList.
  ///
  /// In en, this message translates to:
  /// **'Switch to list'**
  String get browseSwitchToList;

  /// No description provided for @browseUndoUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the undo result. You can retry manually.'**
  String get browseUndoUncertain;

  /// No description provided for @browseUnfavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get browseUnfavorite;

  /// No description provided for @browseUnfavoriteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove “{title}” from this folder?'**
  String browseUnfavoriteConfirm(String title);

  /// No description provided for @browseUnfavoriteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove from favorites. Please try again.'**
  String get browseUnfavoriteFailed;

  /// No description provided for @browseUnfavoriteUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Removing from favorites isn\'t available right now'**
  String get browseUnfavoriteUnavailable;

  /// No description provided for @browseUnfavoriteUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the removal from favorites. Refresh the list to check.'**
  String get browseUnfavoriteUncertain;

  /// No description provided for @browseUnfavorited.
  ///
  /// In en, this message translates to:
  /// **'Removed from favorites'**
  String get browseUnfavorited;

  /// No description provided for @browseUnlike.
  ///
  /// In en, this message translates to:
  /// **'Unlike'**
  String get browseUnlike;

  /// No description provided for @browseUnsubscribe.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribe'**
  String get browseUnsubscribe;

  /// No description provided for @browseUnsubscribeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribe from “{title}”?'**
  String browseUnsubscribeConfirm(String title);

  /// No description provided for @browseUnsubscribeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribing isn\'t available right now'**
  String get browseUnsubscribeUnavailable;

  /// No description provided for @browseUnsubscribeUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm unsubscribing. Refresh the list to check.'**
  String get browseUnsubscribeUncertain;

  /// No description provided for @browseUnsubscribed.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribed'**
  String get browseUnsubscribed;

  /// No description provided for @browseUnsubscribing.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribing'**
  String get browseUnsubscribing;

  /// No description provided for @browseVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get browseVerified;

  /// No description provided for @browseVideoLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load videos. Please try again later.'**
  String get browseVideoLoadFailed;

  /// No description provided for @browseVideoNotInFavoritesQueue.
  ///
  /// In en, this message translates to:
  /// **'This video isn\'t in the folder\'s playlist. Refresh and try again.'**
  String get browseVideoNotInFavoritesQueue;

  /// No description provided for @browseVideoNotInList.
  ///
  /// In en, this message translates to:
  /// **'This video is no longer in the list. Refresh and try again.'**
  String get browseVideoNotInList;

  /// No description provided for @browseViewCollection.
  ///
  /// In en, this message translates to:
  /// **'View collection'**
  String get browseViewCollection;

  /// No description provided for @browseViewImage.
  ///
  /// In en, this message translates to:
  /// **'View image {index}'**
  String browseViewImage(String index);

  /// No description provided for @browseViewSuperChats.
  ///
  /// In en, this message translates to:
  /// **'View Super Chats, {count} in total'**
  String browseViewSuperChats(String count);

  /// No description provided for @browseViewersNoData.
  ///
  /// In en, this message translates to:
  /// **'No viewer count data'**
  String get browseViewersNoData;

  /// No description provided for @browseViewersUnknown.
  ///
  /// In en, this message translates to:
  /// **'Viewers unknown'**
  String get browseViewersUnknown;

  /// No description provided for @browseViewersWatching.
  ///
  /// In en, this message translates to:
  /// **'{value} watching'**
  String browseViewersWatching(String value);

  /// No description provided for @browseViewersWatchingNow.
  ///
  /// In en, this message translates to:
  /// **'{value} watching now'**
  String browseViewersWatchingNow(String value);

  /// No description provided for @browseVisibleOnlyToMe.
  ///
  /// In en, this message translates to:
  /// **'Only visible to you'**
  String get browseVisibleOnlyToMe;

  /// No description provided for @browseWatchLaterMissingId.
  ///
  /// In en, this message translates to:
  /// **'This Watch Later entry has no video ID. Please refresh.'**
  String get browseWatchLaterMissingId;

  /// No description provided for @browseWatchLaterRemoveUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Removing from Watch Later isn\'t available right now'**
  String get browseWatchLaterRemoveUnavailable;

  /// No description provided for @browseWatchLaterRemoveUncertain.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t confirm the removal. Refresh the Watch Later list to check.'**
  String get browseWatchLaterRemoveUncertain;

  /// No description provided for @browseWatchLaterUnrecognized.
  ///
  /// In en, this message translates to:
  /// **'Can\'t identify the Watch Later video'**
  String get browseWatchLaterUnrecognized;

  /// No description provided for @browseWatchedAt.
  ///
  /// In en, this message translates to:
  /// **'Watched {time}'**
  String browseWatchedAt(String time);

  /// No description provided for @browseWatchedCount.
  ///
  /// In en, this message translates to:
  /// **'{value} watched'**
  String browseWatchedCount(String value);

  /// No description provided for @browseWatchedNoData.
  ///
  /// In en, this message translates to:
  /// **'No watched count data'**
  String get browseWatchedNoData;

  /// No description provided for @browseWordCount.
  ///
  /// In en, this message translates to:
  /// **'{count} words'**
  String browseWordCount(String count);

  /// Product name shown in the app shell.
  ///
  /// In en, this message translates to:
  /// **'BiliSail'**
  String get appName;

  /// No description provided for @playbackWindowTitle.
  ///
  /// In en, this message translates to:
  /// **'BiliSail · Playback'**
  String get playbackWindowTitle;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionExit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get actionExit;

  /// No description provided for @optionAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get optionAutomatic;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get navFeatured;

  /// No description provided for @navDynamic.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get navDynamic;

  /// No description provided for @navLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get navLive;

  /// No description provided for @navMine.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get navMine;

  /// No description provided for @navMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get navMessages;

  /// No description provided for @navDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get navDownloads;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @watchHistory.
  ///
  /// In en, this message translates to:
  /// **'Watch History'**
  String get watchHistory;

  /// No description provided for @channelRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get channelRecommended;

  /// No description provided for @channelPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get channelPopular;

  /// No description provided for @channelDynamic.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get channelDynamic;

  /// No description provided for @channelVideoDynamic.
  ///
  /// In en, this message translates to:
  /// **'Video Feed'**
  String get channelVideoDynamic;

  /// No description provided for @channelLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get channelLive;

  /// No description provided for @channelBangumi.
  ///
  /// In en, this message translates to:
  /// **'Anime'**
  String get channelBangumi;

  /// No description provided for @channelGuochuang.
  ///
  /// In en, this message translates to:
  /// **'Chinese Animation'**
  String get channelGuochuang;

  /// No description provided for @channelCinema.
  ///
  /// In en, this message translates to:
  /// **'Cinema'**
  String get channelCinema;

  /// No description provided for @channelCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get channelCategories;

  /// No description provided for @channelRanking.
  ///
  /// In en, this message translates to:
  /// **'Rankings'**
  String get channelRanking;

  /// No description provided for @channelWatchLater.
  ///
  /// In en, this message translates to:
  /// **'Watch Later'**
  String get channelWatchLater;

  /// No description provided for @channelFavorites.
  ///
  /// In en, this message translates to:
  /// **'My Favorites'**
  String get channelFavorites;

  /// No description provided for @liveSectionRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended Live'**
  String get liveSectionRecommended;

  /// No description provided for @liveSectionFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get liveSectionFollowing;

  /// No description provided for @liveSectionHistory.
  ///
  /// In en, this message translates to:
  /// **'Watch History'**
  String get liveSectionHistory;

  /// No description provided for @tabBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get tabBrowse;

  /// No description provided for @tabSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get tabSearch;

  /// No description provided for @tabSearchQuery.
  ///
  /// In en, this message translates to:
  /// **'Search: {query}'**
  String tabSearchQuery(String query);

  /// No description provided for @tabMessages.
  ///
  /// In en, this message translates to:
  /// **'My Messages'**
  String get tabMessages;

  /// No description provided for @tabOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline Playback'**
  String get tabOffline;

  /// No description provided for @tabCourse.
  ///
  /// In en, this message translates to:
  /// **'Course · {id}'**
  String tabCourse(String id);

  /// No description provided for @tabPgc.
  ///
  /// In en, this message translates to:
  /// **'Movies & Series · {id}'**
  String tabPgc(String id);

  /// No description provided for @tabLiveRoom.
  ///
  /// In en, this message translates to:
  /// **'Live · {id}'**
  String tabLiveRoom(String id);

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'User Profile · {id}'**
  String tabProfile(String id);

  /// No description provided for @tabTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic · {id}'**
  String tabTopic(String id);

  /// No description provided for @tabArticle.
  ///
  /// In en, this message translates to:
  /// **'Article · {id}'**
  String tabArticle(String id);

  /// No description provided for @tabArticleCollection.
  ///
  /// In en, this message translates to:
  /// **'Article Collection · {id}'**
  String tabArticleCollection(String id);

  /// No description provided for @tabDynamicDetail.
  ///
  /// In en, this message translates to:
  /// **'Post Details'**
  String get tabDynamicDetail;

  /// No description provided for @tabBrowsePrefixed.
  ///
  /// In en, this message translates to:
  /// **'Browse · {title}'**
  String tabBrowsePrefixed(String title);

  /// No description provided for @tabClose.
  ///
  /// In en, this message translates to:
  /// **'Close {title}'**
  String tabClose(String title);

  /// No description provided for @tabMute.
  ///
  /// In en, this message translates to:
  /// **'Mute tab'**
  String get tabMute;

  /// No description provided for @tabUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute tab'**
  String get tabUnmute;

  /// No description provided for @tabNew.
  ///
  /// In en, this message translates to:
  /// **'New tab'**
  String get tabNew;

  /// No description provided for @tabLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You can open up to {count} tabs. Close an unused tab first.'**
  String tabLimitReached(int count);

  /// No description provided for @exitTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit BiliSail?'**
  String get exitTitle;

  /// No description provided for @exitMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit the app?'**
  String get exitMessage;

  /// No description provided for @playbackWindowFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the separate playback window. The current playback page was kept. Try again or switch the navigation mode.'**
  String get playbackWindowFailed;

  /// No description provided for @backToPlayback.
  ///
  /// In en, this message translates to:
  /// **'Back to playback'**
  String get backToPlayback;

  /// No description provided for @backToPreviousVideo.
  ///
  /// In en, this message translates to:
  /// **'Back to previous video'**
  String get backToPreviousVideo;

  /// No description provided for @closePlayback.
  ///
  /// In en, this message translates to:
  /// **'Close playback'**
  String get closePlayback;

  /// No description provided for @goToPlayerPage.
  ///
  /// In en, this message translates to:
  /// **'Go to player page'**
  String get goToPlayerPage;

  /// No description provided for @backToPreviousPage.
  ///
  /// In en, this message translates to:
  /// **'Back to previous page'**
  String get backToPreviousPage;

  /// No description provided for @goToHome.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goToHome;

  /// No description provided for @sidebarExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand sidebar'**
  String get sidebarExpand;

  /// No description provided for @sidebarCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse sidebar'**
  String get sidebarCollapse;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsResetDefaults.
  ///
  /// In en, this message translates to:
  /// **'Restore Defaults'**
  String get settingsResetDefaults;

  /// No description provided for @settingsResetMessage.
  ///
  /// In en, this message translates to:
  /// **'All app settings, including shortcuts, will be restored to this platform\'s defaults and saved immediately. Your account, watch history and downloads are not affected.'**
  String get settingsResetMessage;

  /// No description provided for @settingsResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get settingsResetConfirm;

  /// No description provided for @settingsResetDone.
  ///
  /// In en, this message translates to:
  /// **'Restored this platform\'s default settings'**
  String get settingsResetDone;

  /// No description provided for @settingsResetFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t restore default settings. Please try again.'**
  String get settingsResetFailed;

  /// No description provided for @settingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save settings. Please try again.'**
  String get settingsSaveFailed;

  /// No description provided for @settingsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load settings'**
  String get settingsLoadFailed;

  /// No description provided for @settingsCategoryAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsCategoryAppearance;

  /// No description provided for @settingsCategoryCache.
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get settingsCategoryCache;

  /// No description provided for @settingsCategoryRecommendation.
  ///
  /// In en, this message translates to:
  /// **'Recommendations'**
  String get settingsCategoryRecommendation;

  /// No description provided for @settingsCategoryShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get settingsCategoryShortcuts;

  /// No description provided for @settingsCategoryPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get settingsCategoryPlayback;

  /// No description provided for @settingsCategoryDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Danmaku'**
  String get settingsCategoryDanmaku;

  /// No description provided for @settingsCategorySubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get settingsCategorySubtitles;

  /// No description provided for @settingsCategorySponsorBlock.
  ///
  /// In en, this message translates to:
  /// **'SponsorBlock'**
  String get settingsCategorySponsorBlock;

  /// No description provided for @settingsCategoryAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsCategoryAbout;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageVietnamese.
  ///
  /// In en, this message translates to:
  /// **'Tiếng Việt'**
  String get languageVietnamese;

  /// No description provided for @languageHint.
  ///
  /// In en, this message translates to:
  /// **'System Default follows your device language. English is used when the device language isn\'t supported.'**
  String get languageHint;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSection;

  /// No description provided for @orientationTitle.
  ///
  /// In en, this message translates to:
  /// **'App Orientation'**
  String get orientationTitle;

  /// No description provided for @orientationPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get orientationPortrait;

  /// No description provided for @orientationLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get orientationLandscape;

  /// No description provided for @orientationHint.
  ///
  /// In en, this message translates to:
  /// **'Automatic keeps portrait for browsing on narrow mobile devices and adapts to the system orientation or window size elsewhere. Portrait or Landscape locks ordinary pages. Fullscreen playback always follows the video orientation.'**
  String get orientationHint;

  /// No description provided for @navModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Page Navigation Mode'**
  String get navModeTitle;

  /// No description provided for @navModeSingle.
  ///
  /// In en, this message translates to:
  /// **'Single tab'**
  String get navModeSingle;

  /// No description provided for @navModeDual.
  ///
  /// In en, this message translates to:
  /// **'Dual tabs'**
  String get navModeDual;

  /// No description provided for @navModeMultiple.
  ///
  /// In en, this message translates to:
  /// **'Multiple tabs'**
  String get navModeMultiple;

  /// No description provided for @predictiveBackTitle.
  ///
  /// In en, this message translates to:
  /// **'Predictive Back Animation'**
  String get predictiveBackTitle;

  /// No description provided for @predictiveBackDescription.
  ///
  /// In en, this message translates to:
  /// **'Preview the previous page during the back gesture. Only applies to the bottom bar layout; back navigation still works when turned off.'**
  String get predictiveBackDescription;

  /// No description provided for @closeTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Close Tabs (multi-select)'**
  String get closeTabTitle;

  /// No description provided for @closeTabMiddleClick.
  ///
  /// In en, this message translates to:
  /// **'Middle click'**
  String get closeTabMiddleClick;

  /// No description provided for @closeTabRightClick.
  ///
  /// In en, this message translates to:
  /// **'Right click'**
  String get closeTabRightClick;

  /// No description provided for @closeTabDoubleClick.
  ///
  /// In en, this message translates to:
  /// **'Double click'**
  String get closeTabDoubleClick;

  /// No description provided for @closeTabHint.
  ///
  /// In en, this message translates to:
  /// **'Click a tab at the top with the selected method to close it. Pinned tabs can\'t be closed.'**
  String get closeTabHint;

  /// No description provided for @navModeHint.
  ///
  /// In en, this message translates to:
  /// **'Android and iOS default to a single tab; other platforms default to dual tabs. A single tab goes back in visit order and keeps its state when returning to the player. On Windows and macOS, dual tabs use a separate playback window; on Android and iOS they switch between browsing and playback inside the app. Multiple tabs can keep several pages open. Switching modes keeps open pages. On macOS, restart the app after switching to dual tabs.'**
  String get navModeHint;

  /// No description provided for @navBarModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Navigation Bar Mode'**
  String get navBarModeTitle;

  /// No description provided for @navBarModeBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom bar'**
  String get navBarModeBottom;

  /// No description provided for @navBarModeSidebar.
  ///
  /// In en, this message translates to:
  /// **'Sidebar'**
  String get navBarModeSidebar;

  /// No description provided for @navBarModeHint.
  ///
  /// In en, this message translates to:
  /// **'Automatic switches between the bottom bar and the sidebar based on window width. You can also pin either one.'**
  String get navBarModeHint;

  /// No description provided for @featuredEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Featured Entry'**
  String get featuredEntryTitle;

  /// No description provided for @featuredEntryDescription.
  ///
  /// In en, this message translates to:
  /// **'Show the Featured entry in the bottom bar and the sidebar.'**
  String get featuredEntryDescription;

  /// No description provided for @sidebarStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'Sidebar Style'**
  String get sidebarStyleTitle;

  /// No description provided for @sidebarStyleAuto.
  ///
  /// In en, this message translates to:
  /// **'Follow window width'**
  String get sidebarStyleAuto;

  /// No description provided for @sidebarStyleExpanded.
  ///
  /// In en, this message translates to:
  /// **'Full sidebar'**
  String get sidebarStyleExpanded;

  /// No description provided for @sidebarStyleCompact.
  ///
  /// In en, this message translates to:
  /// **'Icon above label'**
  String get sidebarStyleCompact;

  /// No description provided for @sidebarStyleHint.
  ///
  /// In en, this message translates to:
  /// **'Following the window width expands the sidebar at the thresholds below. Use the top-left button to collapse or expand it. On landscape mobile screens the expand button only appears while the sidebar is collapsed.'**
  String get sidebarStyleHint;

  /// No description provided for @coverRatioHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home Card Cover Ratio'**
  String get coverRatioHomeTitle;

  /// No description provided for @coverRatioHomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Applies to video and live cards in the home tabs, live and search results.'**
  String get coverRatioHomeDescription;

  /// No description provided for @coverRatioDynamicTitle.
  ///
  /// In en, this message translates to:
  /// **'Feed Card Cover Ratio'**
  String get coverRatioDynamicTitle;

  /// No description provided for @coverRatioDynamicDescription.
  ///
  /// In en, this message translates to:
  /// **'Applies to the video card grid in Video Feed.'**
  String get coverRatioDynamicDescription;

  /// No description provided for @coverRatioMineTitle.
  ///
  /// In en, this message translates to:
  /// **'Mine Card Cover Ratio'**
  String get coverRatioMineTitle;

  /// No description provided for @coverRatioMineDescription.
  ///
  /// In en, this message translates to:
  /// **'Applies to Watch Later, My Favorites, Watch History, and videos in favorite folders on profile and uploader pages.'**
  String get coverRatioMineDescription;

  /// No description provided for @playbackSidebarWidthTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback Page Sidebar Width'**
  String get playbackSidebarWidthTitle;

  /// No description provided for @playbackSidebarWidthUnit.
  ///
  /// In en, this message translates to:
  /// **' logical px'**
  String get playbackSidebarWidthUnit;

  /// No description provided for @splitLayoutHint.
  ///
  /// In en, this message translates to:
  /// **'Shared by the side-by-side layouts of videos, movies and series, live streams and courses. Defaults to 380. On narrow windows space is reserved for the player.'**
  String get splitLayoutHint;

  /// No description provided for @splitVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Video Page Split Layout'**
  String get splitVideoTitle;

  /// No description provided for @splitPgcTitle.
  ///
  /// In en, this message translates to:
  /// **'Series Page Split Layout'**
  String get splitPgcTitle;

  /// No description provided for @splitCourseTitle.
  ///
  /// In en, this message translates to:
  /// **'Course Page Split Layout'**
  String get splitCourseTitle;

  /// No description provided for @splitLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Page Split Layout'**
  String get splitLiveTitle;

  /// No description provided for @splitInfoRight.
  ///
  /// In en, this message translates to:
  /// **'Info on the right'**
  String get splitInfoRight;

  /// No description provided for @splitInfoBelow.
  ///
  /// In en, this message translates to:
  /// **'Info below'**
  String get splitInfoBelow;

  /// No description provided for @splitAutoHint.
  ///
  /// In en, this message translates to:
  /// **'In the side-by-side layout, Automatic moves the info below the picture when there is enough blank space above and below it.'**
  String get splitAutoHint;

  /// No description provided for @defaultFeedTabTitle.
  ///
  /// In en, this message translates to:
  /// **'Default Feed Tab'**
  String get defaultFeedTabTitle;

  /// No description provided for @defaultFeedTabHint.
  ///
  /// In en, this message translates to:
  /// **'The selected tab opens the first time you enter the feed page. Manual switches are kept for this session. Changes apply the next time you enter the feed page.'**
  String get defaultFeedTabHint;

  /// No description provided for @themeTitle.
  ///
  /// In en, this message translates to:
  /// **'App Theme'**
  String get themeTitle;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @interfaceScaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Interface Scale'**
  String get interfaceScaleTitle;

  /// No description provided for @interfaceScaleHint.
  ///
  /// In en, this message translates to:
  /// **'Automatic follows the desktop or system scale. A manual scale is relative to the platform\'s original interface size.'**
  String get interfaceScaleHint;

  /// No description provided for @fontTitle.
  ///
  /// In en, this message translates to:
  /// **'Interface Font'**
  String get fontTitle;

  /// No description provided for @fontDouyinSans.
  ///
  /// In en, this message translates to:
  /// **'Douyin Sans'**
  String get fontDouyinSans;

  /// No description provided for @fontSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get fontSystemDefault;

  /// No description provided for @fontPreview.
  ///
  /// In en, this message translates to:
  /// **'Font preview: Bilibili BiliSail · Aa 0123456789'**
  String get fontPreview;

  /// No description provided for @scrollAnimationTitle.
  ///
  /// In en, this message translates to:
  /// **'Scroll Animation'**
  String get scrollAnimationTitle;

  /// No description provided for @scrollAnimationSpring.
  ///
  /// In en, this message translates to:
  /// **'Classic spring'**
  String get scrollAnimationSpring;

  /// No description provided for @scrollAnimationChromium.
  ///
  /// In en, this message translates to:
  /// **'Chromium smooth'**
  String get scrollAnimationChromium;

  /// No description provided for @scrollAnimationMultiplatform.
  ///
  /// In en, this message translates to:
  /// **'Multi-platform smooth'**
  String get scrollAnimationMultiplatform;

  /// No description provided for @scrollAnimationHint.
  ///
  /// In en, this message translates to:
  /// **'Used for the desktop mouse wheel. The current scroll position is kept when switching.'**
  String get scrollAnimationHint;

  /// No description provided for @chromiumCurveTitle.
  ///
  /// In en, this message translates to:
  /// **'Chromium Animation Type'**
  String get chromiumCurveTitle;

  /// No description provided for @multiplatformHint.
  ///
  /// In en, this message translates to:
  /// **'smooth_scroll_multiplatform: base duration 380 ms and 2× distance. The multipliers below adjust on top of that.'**
  String get multiplatformHint;

  /// No description provided for @scrollDistanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Scroll Distance Multiplier'**
  String get scrollDistanceTitle;

  /// No description provided for @scrollDurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Animation Duration Multiplier'**
  String get scrollDurationTitle;

  /// No description provided for @scrollDurationHint.
  ///
  /// In en, this message translates to:
  /// **'The default multiplier is 1.30; 1.00 is the original animation duration. Higher values give a gentler transition. Only affects the mouse wheel.'**
  String get scrollDurationHint;

  /// No description provided for @scrollResetParameters.
  ///
  /// In en, this message translates to:
  /// **'Restore Default Scroll Parameters'**
  String get scrollResetParameters;

  /// No description provided for @wheelDampingTitle.
  ///
  /// In en, this message translates to:
  /// **'Wheel Damping Ratio'**
  String get wheelDampingTitle;

  /// No description provided for @wheelDampingHint.
  ///
  /// In en, this message translates to:
  /// **'Used by the classic spring animation and applied when you release the slider. Defaults to 1.30. Below 1 is bouncier; above 1 settles more gently.'**
  String get wheelDampingHint;

  /// No description provided for @wheelDampingReset.
  ///
  /// In en, this message translates to:
  /// **'Restore Default Damping Ratio'**
  String get wheelDampingReset;

  /// No description provided for @dynamicuiAccountChanged.
  ///
  /// In en, this message translates to:
  /// **'Account changed. Please reopen.'**
  String get dynamicuiAccountChanged;

  /// No description provided for @dynamicuiActionFailedLater.
  ///
  /// In en, this message translates to:
  /// **'Post action failed. Please try again later.'**
  String get dynamicuiActionFailedLater;

  /// No description provided for @dynamicuiActionFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Post action failed. Please try again.'**
  String get dynamicuiActionFailedRetry;

  /// No description provided for @dynamicuiActionUncertain.
  ///
  /// In en, this message translates to:
  /// **'The result cannot be confirmed yet. Please verify before trying again. It was not retried automatically.'**
  String get dynamicuiActionUncertain;

  /// No description provided for @dynamicuiAddImage.
  ///
  /// In en, this message translates to:
  /// **'Add image'**
  String get dynamicuiAddImage;

  /// No description provided for @dynamicuiAddOption.
  ///
  /// In en, this message translates to:
  /// **'Add option'**
  String get dynamicuiAddOption;

  /// No description provided for @dynamicuiAddOptionImage.
  ///
  /// In en, this message translates to:
  /// **'Add option image'**
  String get dynamicuiAddOptionImage;

  /// No description provided for @dynamicuiAlreadyBlocked.
  ///
  /// In en, this message translates to:
  /// **'This uploader is already blocked'**
  String get dynamicuiAlreadyBlocked;

  /// No description provided for @dynamicuiArticleLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Article link copied'**
  String get dynamicuiArticleLinkCopied;

  /// No description provided for @dynamicuiBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get dynamicuiBack;

  /// No description provided for @dynamicuiBackToVerify.
  ///
  /// In en, this message translates to:
  /// **'Go back to verify'**
  String get dynamicuiBackToVerify;

  /// No description provided for @dynamicuiBilibiliEmotes.
  ///
  /// In en, this message translates to:
  /// **'Bilibili emotes'**
  String get dynamicuiBilibiliEmotes;

  /// No description provided for @dynamicuiBlockConfirm.
  ///
  /// In en, this message translates to:
  /// **'Block {name}?'**
  String dynamicuiBlockConfirm(String name);

  /// No description provided for @dynamicuiBlockUploader.
  ///
  /// In en, this message translates to:
  /// **'Block this uploader'**
  String get dynamicuiBlockUploader;

  /// No description provided for @dynamicuiBlockUploaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Block Uploader'**
  String get dynamicuiBlockUploaderTitle;

  /// No description provided for @dynamicuiCannotEditAccount.
  ///
  /// In en, this message translates to:
  /// **'This account cannot edit this post'**
  String get dynamicuiCannotEditAccount;

  /// No description provided for @dynamicuiCannotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the link. Please try again later.'**
  String get dynamicuiCannotOpenLink;

  /// No description provided for @dynamicuiChangeOptionImage.
  ///
  /// In en, this message translates to:
  /// **'Change option image'**
  String get dynamicuiChangeOptionImage;

  /// No description provided for @dynamicuiCheckPublicVisibility.
  ///
  /// In en, this message translates to:
  /// **'Check public visibility'**
  String get dynamicuiCheckPublicVisibility;

  /// No description provided for @dynamicuiChoiceCount.
  ///
  /// In en, this message translates to:
  /// **'Number of choices'**
  String get dynamicuiChoiceCount;

  /// No description provided for @dynamicuiChooseDateTime.
  ///
  /// In en, this message translates to:
  /// **'Choose date and time'**
  String get dynamicuiChooseDateTime;

  /// No description provided for @dynamicuiChooseTopic.
  ///
  /// In en, this message translates to:
  /// **'Choose topic'**
  String get dynamicuiChooseTopic;

  /// No description provided for @dynamicuiClearDraft.
  ///
  /// In en, this message translates to:
  /// **'Clear draft'**
  String get dynamicuiClearDraft;

  /// No description provided for @dynamicuiClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get dynamicuiClearSearch;

  /// No description provided for @dynamicuiClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get dynamicuiClose;

  /// No description provided for @dynamicuiCloseEdit.
  ///
  /// In en, this message translates to:
  /// **'Close editor'**
  String get dynamicuiCloseEdit;

  /// No description provided for @dynamicuiCloseKeepDraft.
  ///
  /// In en, this message translates to:
  /// **'Close and keep draft'**
  String get dynamicuiCloseKeepDraft;

  /// No description provided for @dynamicuiClosePoll.
  ///
  /// In en, this message translates to:
  /// **'Close poll'**
  String get dynamicuiClosePoll;

  /// No description provided for @dynamicuiCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get dynamicuiCollapse;

  /// No description provided for @dynamicuiCommentPermission.
  ///
  /// In en, this message translates to:
  /// **'Comment permission'**
  String get dynamicuiCommentPermission;

  /// No description provided for @dynamicuiCommentsClosed.
  ///
  /// In en, this message translates to:
  /// **'Comments closed'**
  String get dynamicuiCommentsClosed;

  /// No description provided for @dynamicuiCommentsClosedPost.
  ///
  /// In en, this message translates to:
  /// **'Comments are closed for this post'**
  String get dynamicuiCommentsClosedPost;

  /// No description provided for @dynamicuiCommentsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Comments are not supported for this post yet. Please view it on the official page.'**
  String get dynamicuiCommentsUnsupported;

  /// No description provided for @dynamicuiComposerImageLimit.
  ///
  /// In en, this message translates to:
  /// **'Up to 18 images, each no larger than 10 MB'**
  String get dynamicuiComposerImageLimit;

  /// No description provided for @dynamicuiComposerPublishFailed.
  ///
  /// In en, this message translates to:
  /// **'Publishing failed. Your draft was kept. Please try again later.'**
  String get dynamicuiComposerPublishFailed;

  /// No description provided for @dynamicuiComposerTimeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the scheduled time (6 minutes to 7 days), poll deadline, and reservation time. Attachment times must be later than the publish time.'**
  String get dynamicuiComposerTimeInvalid;

  /// No description provided for @dynamicuiComposerUncertain.
  ///
  /// In en, this message translates to:
  /// **'The result of creating the post or its attachments cannot be confirmed yet. Check your own posts, polls, and reservations, and continue only after confirming nothing was created.'**
  String get dynamicuiComposerUncertain;

  /// No description provided for @dynamicuiConfirm.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get dynamicuiConfirm;

  /// No description provided for @dynamicuiConfirmNotPublished.
  ///
  /// In en, this message translates to:
  /// **'Confirm not published'**
  String get dynamicuiConfirmNotPublished;

  /// No description provided for @dynamicuiConfirmNotSentRetry.
  ///
  /// In en, this message translates to:
  /// **'Confirm not sent and retry'**
  String get dynamicuiConfirmNotSentRetry;

  /// No description provided for @dynamicuiConfirmPublishBody.
  ///
  /// In en, this message translates to:
  /// **'Check your own posts, polls, and live reservations first, and continue only after confirming nothing was created, to avoid duplicates.'**
  String get dynamicuiConfirmPublishBody;

  /// No description provided for @dynamicuiConfirmPublishResult.
  ///
  /// In en, this message translates to:
  /// **'Confirm publish result'**
  String get dynamicuiConfirmPublishResult;

  /// No description provided for @dynamicuiCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get dynamicuiCopied;

  /// No description provided for @dynamicuiCopyArticleLink.
  ///
  /// In en, this message translates to:
  /// **'Copy article link'**
  String get dynamicuiCopyArticleLink;

  /// No description provided for @dynamicuiCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Copy failed. Please try again.'**
  String get dynamicuiCopyFailed;

  /// No description provided for @dynamicuiCopyFailedLater.
  ///
  /// In en, this message translates to:
  /// **'Copy failed. Please try again later.'**
  String get dynamicuiCopyFailedLater;

  /// No description provided for @dynamicuiCopyPostLink.
  ///
  /// In en, this message translates to:
  /// **'Copy post link'**
  String get dynamicuiCopyPostLink;

  /// No description provided for @dynamicuiCopyPostText.
  ///
  /// In en, this message translates to:
  /// **'Copy post text'**
  String get dynamicuiCopyPostText;

  /// No description provided for @dynamicuiCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get dynamicuiCrop;

  /// No description provided for @dynamicuiCropApply.
  ///
  /// In en, this message translates to:
  /// **'Apply crop'**
  String get dynamicuiCropApply;

  /// No description provided for @dynamicuiCropCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel crop'**
  String get dynamicuiCropCancel;

  /// No description provided for @dynamicuiCropFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to crop this image. The original was kept.'**
  String get dynamicuiCropFailed;

  /// No description provided for @dynamicuiCropHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to select the area to keep'**
  String get dynamicuiCropHint;

  /// No description provided for @dynamicuiCropTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The cropped image exceeds 10 MB. Please select a smaller area.'**
  String get dynamicuiCropTooLarge;

  /// No description provided for @dynamicuiDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this post? This cannot be undone.'**
  String get dynamicuiDeleteConfirm;

  /// No description provided for @dynamicuiDeleteOption.
  ///
  /// In en, this message translates to:
  /// **'Delete option {index}'**
  String dynamicuiDeleteOption(int index);

  /// No description provided for @dynamicuiDeletePost.
  ///
  /// In en, this message translates to:
  /// **'Delete post'**
  String get dynamicuiDeletePost;

  /// No description provided for @dynamicuiDescriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get dynamicuiDescriptionOptional;

  /// No description provided for @dynamicuiDetailInvalidAddress.
  ///
  /// In en, this message translates to:
  /// **'Invalid post address'**
  String get dynamicuiDetailInvalidAddress;

  /// No description provided for @dynamicuiDetailLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the post. Please try again later.'**
  String get dynamicuiDetailLoadFailed;

  /// No description provided for @dynamicuiDetailLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading post…'**
  String get dynamicuiDetailLoading;

  /// No description provided for @dynamicuiEditPost.
  ///
  /// In en, this message translates to:
  /// **'Edit post'**
  String get dynamicuiEditPost;

  /// No description provided for @dynamicuiEditSaved.
  ///
  /// In en, this message translates to:
  /// **'Post changes saved'**
  String get dynamicuiEditSaved;

  /// No description provided for @dynamicuiEditUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The editing service is temporarily unavailable'**
  String get dynamicuiEditUnavailable;

  /// No description provided for @dynamicuiEditUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This post contains content that cannot be edited here yet. Please use the official app to edit it.'**
  String get dynamicuiEditUnsupported;

  /// No description provided for @dynamicuiEmotesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No emotes available'**
  String get dynamicuiEmotesEmpty;

  /// No description provided for @dynamicuiEmotesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load emotes. Please try again.'**
  String get dynamicuiEmotesLoadFailed;

  /// No description provided for @dynamicuiExpandFull.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get dynamicuiExpandFull;

  /// No description provided for @dynamicuiGuardLive.
  ///
  /// In en, this message translates to:
  /// **'Captain-only live stream'**
  String get dynamicuiGuardLive;

  /// No description provided for @dynamicuiHour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get dynamicuiHour;

  /// No description provided for @dynamicuiIdentityMismatch.
  ///
  /// In en, this message translates to:
  /// **'Post identity does not match'**
  String get dynamicuiIdentityMismatch;

  /// No description provided for @dynamicuiImageCountHint.
  ///
  /// In en, this message translates to:
  /// **'{count}/18 images · Tap to preview or crop'**
  String dynamicuiImageCountHint(int count);

  /// No description provided for @dynamicuiImagePoll.
  ///
  /// In en, this message translates to:
  /// **'Image poll'**
  String get dynamicuiImagePoll;

  /// No description provided for @dynamicuiImagePreview.
  ///
  /// In en, this message translates to:
  /// **'Image preview'**
  String get dynamicuiImagePreview;

  /// No description provided for @dynamicuiImagePreviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to preview the image'**
  String get dynamicuiImagePreviewFailed;

  /// No description provided for @dynamicuiImageReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to read the image. Please choose again.'**
  String get dynamicuiImageReadFailed;

  /// No description provided for @dynamicuiImageReadFailedShort.
  ///
  /// In en, this message translates to:
  /// **'Unable to read the image'**
  String get dynamicuiImageReadFailedShort;

  /// No description provided for @dynamicuiInsertEmoji.
  ///
  /// In en, this message translates to:
  /// **'Insert emote'**
  String get dynamicuiInsertEmoji;

  /// No description provided for @dynamicuiInteractionSettings.
  ///
  /// In en, this message translates to:
  /// **'Interaction settings'**
  String get dynamicuiInteractionSettings;

  /// No description provided for @dynamicuiKeptLiveReservation.
  ///
  /// In en, this message translates to:
  /// **'The original live reservation is kept'**
  String get dynamicuiKeptLiveReservation;

  /// No description provided for @dynamicuiKindArticle.
  ///
  /// In en, this message translates to:
  /// **'Article'**
  String get dynamicuiKindArticle;

  /// No description provided for @dynamicuiKindCommon.
  ///
  /// In en, this message translates to:
  /// **'Related content'**
  String get dynamicuiKindCommon;

  /// No description provided for @dynamicuiKindCourse.
  ///
  /// In en, this message translates to:
  /// **'Course'**
  String get dynamicuiKindCourse;

  /// No description provided for @dynamicuiKindGoods.
  ///
  /// In en, this message translates to:
  /// **'Merchandise'**
  String get dynamicuiKindGoods;

  /// No description provided for @dynamicuiKindLottery.
  ///
  /// In en, this message translates to:
  /// **'Giveaway'**
  String get dynamicuiKindLottery;

  /// No description provided for @dynamicuiKindMatch.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get dynamicuiKindMatch;

  /// No description provided for @dynamicuiKindMedialist.
  ///
  /// In en, this message translates to:
  /// **'Favorites list'**
  String get dynamicuiKindMedialist;

  /// No description provided for @dynamicuiKindMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get dynamicuiKindMusic;

  /// No description provided for @dynamicuiKindPgc.
  ///
  /// In en, this message translates to:
  /// **'Film & TV'**
  String get dynamicuiKindPgc;

  /// No description provided for @dynamicuiKindReservation.
  ///
  /// In en, this message translates to:
  /// **'Reservation'**
  String get dynamicuiKindReservation;

  /// No description provided for @dynamicuiKindSeason.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get dynamicuiKindSeason;

  /// No description provided for @dynamicuiKindUgc.
  ///
  /// In en, this message translates to:
  /// **'Related video'**
  String get dynamicuiKindUgc;

  /// No description provided for @dynamicuiKindUnknown.
  ///
  /// In en, this message translates to:
  /// **'More content'**
  String get dynamicuiKindUnknown;

  /// No description provided for @dynamicuiLikePost.
  ///
  /// In en, this message translates to:
  /// **'Like post'**
  String get dynamicuiLikePost;

  /// No description provided for @dynamicuiLikeUncertainRefresh.
  ///
  /// In en, this message translates to:
  /// **'Like result unconfirmed. Refresh status'**
  String get dynamicuiLikeUncertainRefresh;

  /// No description provided for @dynamicuiLiveReservation.
  ///
  /// In en, this message translates to:
  /// **'Live reservation'**
  String get dynamicuiLiveReservation;

  /// No description provided for @dynamicuiLiveStartTime.
  ///
  /// In en, this message translates to:
  /// **'Start time {time}'**
  String dynamicuiLiveStartTime(String time);

  /// No description provided for @dynamicuiLoadFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Failed to load. Retry'**
  String get dynamicuiLoadFailedRetry;

  /// No description provided for @dynamicuiLocalTime.
  ///
  /// In en, this message translates to:
  /// **'Local time {time}'**
  String dynamicuiLocalTime(String time);

  /// No description provided for @dynamicuiLocksNotice.
  ///
  /// In en, this message translates to:
  /// **'Some action results need to be verified, and duplicate submissions are blocked. Refresh the post and check what has been published first.'**
  String get dynamicuiLocksNotice;

  /// No description provided for @dynamicuiLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please sign in first'**
  String get dynamicuiLoginRequired;

  /// No description provided for @dynamicuiLoginToBlock.
  ///
  /// In en, this message translates to:
  /// **'Please sign in before blocking'**
  String get dynamicuiLoginToBlock;

  /// No description provided for @dynamicuiLoginToPublish.
  ///
  /// In en, this message translates to:
  /// **'Please sign in before posting'**
  String get dynamicuiLoginToPublish;

  /// No description provided for @dynamicuiLoginToReport.
  ///
  /// In en, this message translates to:
  /// **'Please sign in before reporting'**
  String get dynamicuiLoginToReport;

  /// No description provided for @dynamicuiLoginToRepost.
  ///
  /// In en, this message translates to:
  /// **'Sign in to repost'**
  String get dynamicuiLoginToRepost;

  /// No description provided for @dynamicuiManagementUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The post management service is temporarily unavailable'**
  String get dynamicuiManagementUnavailable;

  /// No description provided for @dynamicuiManagementUncertain.
  ///
  /// In en, this message translates to:
  /// **'The result is unconfirmed. Please verify before trying again. It was not retried automatically.'**
  String get dynamicuiManagementUncertain;

  /// No description provided for @dynamicuiManageTempBlocks.
  ///
  /// In en, this message translates to:
  /// **'Manage temporary blocks'**
  String get dynamicuiManageTempBlocks;

  /// No description provided for @dynamicuiMentionUser.
  ///
  /// In en, this message translates to:
  /// **'@User'**
  String get dynamicuiMentionUser;

  /// No description provided for @dynamicuiMinute.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get dynamicuiMinute;

  /// No description provided for @dynamicuiMorePostActions.
  ///
  /// In en, this message translates to:
  /// **'More post actions'**
  String get dynamicuiMorePostActions;

  /// No description provided for @dynamicuiMoreRepostsHint.
  ///
  /// In en, this message translates to:
  /// **'View more reposted content in the original post'**
  String get dynamicuiMoreRepostsHint;

  /// No description provided for @dynamicuiMoveEarlier.
  ///
  /// In en, this message translates to:
  /// **'Move earlier'**
  String get dynamicuiMoveEarlier;

  /// No description provided for @dynamicuiMoveLater.
  ///
  /// In en, this message translates to:
  /// **'Move later'**
  String get dynamicuiMoveLater;

  /// No description provided for @dynamicuiNoTempBlockedUploaders.
  ///
  /// In en, this message translates to:
  /// **'No temporarily blocked uploaders'**
  String get dynamicuiNoTempBlockedUploaders;

  /// No description provided for @dynamicuiOptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Option {index}'**
  String dynamicuiOptionLabel(int index);

  /// No description provided for @dynamicuiOriginalUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The original post is no longer available'**
  String get dynamicuiOriginalUnavailable;

  /// No description provided for @dynamicuiPinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get dynamicuiPinned;

  /// No description provided for @dynamicuiPinPost.
  ///
  /// In en, this message translates to:
  /// **'Pin post'**
  String get dynamicuiPinPost;

  /// No description provided for @dynamicuiPinUpdated.
  ///
  /// In en, this message translates to:
  /// **'Pin setting updated'**
  String get dynamicuiPinUpdated;

  /// No description provided for @dynamicuiPoll.
  ///
  /// In en, this message translates to:
  /// **'Poll'**
  String get dynamicuiPoll;

  /// No description provided for @dynamicuiPollAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous vote'**
  String get dynamicuiPollAnonymous;

  /// No description provided for @dynamicuiPollAttachment.
  ///
  /// In en, this message translates to:
  /// **'Poll: {title}'**
  String dynamicuiPollAttachment(String title);

  /// No description provided for @dynamicuiPollChoiceLimit.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} choices'**
  String dynamicuiPollChoiceLimit(int count);

  /// No description provided for @dynamicuiPollConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'No vote record was found after refreshing. Confirm that this vote did not go through before lifting the retry restriction.'**
  String get dynamicuiPollConfirmBody;

  /// No description provided for @dynamicuiPollConfirmNotVoted.
  ///
  /// In en, this message translates to:
  /// **'Confirm not voted'**
  String get dynamicuiPollConfirmNotVoted;

  /// No description provided for @dynamicuiPollConfirmNotVotedChecked.
  ///
  /// In en, this message translates to:
  /// **'Verified, confirm not voted'**
  String get dynamicuiPollConfirmNotVotedChecked;

  /// No description provided for @dynamicuiPollConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm vote result'**
  String get dynamicuiPollConfirmTitle;

  /// No description provided for @dynamicuiPollDeadline.
  ///
  /// In en, this message translates to:
  /// **'Deadline {time}'**
  String dynamicuiPollDeadline(String time);

  /// No description provided for @dynamicuiPollDetail.
  ///
  /// In en, this message translates to:
  /// **'Poll details'**
  String get dynamicuiPollDetail;

  /// No description provided for @dynamicuiPollEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get dynamicuiPollEnded;

  /// No description provided for @dynamicuiPollEndsAt.
  ///
  /// In en, this message translates to:
  /// **'Ends {time}'**
  String dynamicuiPollEndsAt(String time);

  /// No description provided for @dynamicuiPollFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load or submit the poll. Please try again later.'**
  String get dynamicuiPollFailed;

  /// No description provided for @dynamicuiPollFolloweeVotes.
  ///
  /// In en, this message translates to:
  /// **'Votes from people you follow'**
  String get dynamicuiPollFolloweeVotes;

  /// No description provided for @dynamicuiPollInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a title and 2 to 20 complete options. The deadline must be within the next 90 days.'**
  String get dynamicuiPollInvalid;

  /// No description provided for @dynamicuiPollKeepChecking.
  ///
  /// In en, this message translates to:
  /// **'Keep checking'**
  String get dynamicuiPollKeepChecking;

  /// No description provided for @dynamicuiPollLoginToVote.
  ///
  /// In en, this message translates to:
  /// **'Sign in to vote'**
  String get dynamicuiPollLoginToVote;

  /// No description provided for @dynamicuiPollMaxChoices.
  ///
  /// In en, this message translates to:
  /// **'Select up to {count}'**
  String dynamicuiPollMaxChoices(int count);

  /// No description provided for @dynamicuiPollMismatch.
  ///
  /// In en, this message translates to:
  /// **'Poll information does not match'**
  String get dynamicuiPollMismatch;

  /// No description provided for @dynamicuiPollParticipants.
  ///
  /// In en, this message translates to:
  /// **'{count} participants'**
  String dynamicuiPollParticipants(int count);

  /// No description provided for @dynamicuiPollRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh poll'**
  String get dynamicuiPollRefresh;

  /// No description provided for @dynamicuiPollSave.
  ///
  /// In en, this message translates to:
  /// **'Save poll'**
  String get dynamicuiPollSave;

  /// No description provided for @dynamicuiPollShowRatio.
  ///
  /// In en, this message translates to:
  /// **'Show percentages'**
  String get dynamicuiPollShowRatio;

  /// No description provided for @dynamicuiPollSingleChoice.
  ///
  /// In en, this message translates to:
  /// **'Single choice'**
  String get dynamicuiPollSingleChoice;

  /// No description provided for @dynamicuiPollSuccess.
  ///
  /// In en, this message translates to:
  /// **'Vote submitted'**
  String get dynamicuiPollSuccess;

  /// No description provided for @dynamicuiPollTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Poll title'**
  String get dynamicuiPollTitleLabel;

  /// No description provided for @dynamicuiPollUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The poll service is temporarily unavailable'**
  String get dynamicuiPollUnavailable;

  /// No description provided for @dynamicuiPollUncertain.
  ///
  /// In en, this message translates to:
  /// **'The vote result cannot be confirmed yet. Please refresh and verify before trying again.'**
  String get dynamicuiPollUncertain;

  /// No description provided for @dynamicuiPollVoted.
  ///
  /// In en, this message translates to:
  /// **'Voted'**
  String get dynamicuiPollVoted;

  /// No description provided for @dynamicuiPollVotes.
  ///
  /// In en, this message translates to:
  /// **'{count} votes · {percent}%'**
  String dynamicuiPollVotes(int count, String percent);

  /// No description provided for @dynamicuiPollVoting.
  ///
  /// In en, this message translates to:
  /// **'Voting…'**
  String get dynamicuiPollVoting;

  /// No description provided for @dynamicuiPostActions.
  ///
  /// In en, this message translates to:
  /// **'Post actions'**
  String get dynamicuiPostActions;

  /// No description provided for @dynamicuiPostDeleted.
  ///
  /// In en, this message translates to:
  /// **'Post deleted'**
  String get dynamicuiPostDeleted;

  /// No description provided for @dynamicuiPostImageSaved.
  ///
  /// In en, this message translates to:
  /// **'Post image saved'**
  String get dynamicuiPostImageSaved;

  /// No description provided for @dynamicuiPostImageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save the post image. Please try again later or copy the post link.'**
  String get dynamicuiPostImageSaveFailed;

  /// No description provided for @dynamicuiPostLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Post link copied'**
  String get dynamicuiPostLinkCopied;

  /// No description provided for @dynamicuiPostReasonAbuse.
  ///
  /// In en, this message translates to:
  /// **'Personal attack'**
  String get dynamicuiPostReasonAbuse;

  /// No description provided for @dynamicuiPostReasonFalseInfo.
  ///
  /// In en, this message translates to:
  /// **'False information'**
  String get dynamicuiPostReasonFalseInfo;

  /// No description provided for @dynamicuiPostReasonFlameWar.
  ///
  /// In en, this message translates to:
  /// **'Inciting conflict'**
  String get dynamicuiPostReasonFlameWar;

  /// No description provided for @dynamicuiPostReasonIllegal.
  ///
  /// In en, this message translates to:
  /// **'Illegal content'**
  String get dynamicuiPostReasonIllegal;

  /// No description provided for @dynamicuiPostReasonIllegalLink.
  ///
  /// In en, this message translates to:
  /// **'Illegal external links'**
  String get dynamicuiPostReasonIllegalLink;

  /// No description provided for @dynamicuiPostReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other (please add details)'**
  String get dynamicuiPostReasonOther;

  /// No description provided for @dynamicuiPostReasonPoliticalRumor.
  ///
  /// In en, this message translates to:
  /// **'Political rumors'**
  String get dynamicuiPostReasonPoliticalRumor;

  /// No description provided for @dynamicuiPostReasonSocialRumor.
  ///
  /// In en, this message translates to:
  /// **'Rumors about social events'**
  String get dynamicuiPostReasonSocialRumor;

  /// No description provided for @dynamicuiPostReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or ads'**
  String get dynamicuiPostReasonSpam;

  /// No description provided for @dynamicuiPostStateRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Post status refreshed'**
  String get dynamicuiPostStateRefreshed;

  /// No description provided for @dynamicuiPostSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Post submitted'**
  String get dynamicuiPostSubmitted;

  /// No description provided for @dynamicuiProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get dynamicuiProcessing;

  /// No description provided for @dynamicuiPublicNotVisible.
  ///
  /// In en, this message translates to:
  /// **'Guests cannot read this post right now. This can also happen when it is visible only to you or under content review.'**
  String get dynamicuiPublicNotVisible;

  /// No description provided for @dynamicuiPublicVisibility.
  ///
  /// In en, this message translates to:
  /// **'Public visibility'**
  String get dynamicuiPublicVisibility;

  /// No description provided for @dynamicuiPublicVisible.
  ///
  /// In en, this message translates to:
  /// **'Guests can read this post.'**
  String get dynamicuiPublicVisible;

  /// No description provided for @dynamicuiPublish.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get dynamicuiPublish;

  /// No description provided for @dynamicuiPublishing.
  ///
  /// In en, this message translates to:
  /// **'Publishing…'**
  String get dynamicuiPublishing;

  /// No description provided for @dynamicuiPublishingShort.
  ///
  /// In en, this message translates to:
  /// **'Posting…'**
  String get dynamicuiPublishingShort;

  /// No description provided for @dynamicuiPublishPost.
  ///
  /// In en, this message translates to:
  /// **'Create post'**
  String get dynamicuiPublishPost;

  /// No description provided for @dynamicuiReadFullArticle.
  ///
  /// In en, this message translates to:
  /// **'Read full article'**
  String get dynamicuiReadFullArticle;

  /// No description provided for @dynamicuiReadingBlocklist.
  ///
  /// In en, this message translates to:
  /// **'Reading block list status…'**
  String get dynamicuiReadingBlocklist;

  /// No description provided for @dynamicuiReasonAds.
  ///
  /// In en, this message translates to:
  /// **'Ads'**
  String get dynamicuiReasonAds;

  /// No description provided for @dynamicuiReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other issue'**
  String get dynamicuiReasonOther;

  /// No description provided for @dynamicuiReasonPorn.
  ///
  /// In en, this message translates to:
  /// **'Pornography'**
  String get dynamicuiReasonPorn;

  /// No description provided for @dynamicuiRefreshPostState.
  ///
  /// In en, this message translates to:
  /// **'Refresh post status'**
  String get dynamicuiRefreshPostState;

  /// No description provided for @dynamicuiRefreshReservationState.
  ///
  /// In en, this message translates to:
  /// **'Refresh reservation status'**
  String get dynamicuiRefreshReservationState;

  /// No description provided for @dynamicuiRefreshSettings.
  ///
  /// In en, this message translates to:
  /// **'Refresh settings'**
  String get dynamicuiRefreshSettings;

  /// No description provided for @dynamicuiRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get dynamicuiRefreshStatus;

  /// No description provided for @dynamicuiRemoveAttachment.
  ///
  /// In en, this message translates to:
  /// **'Remove {title}'**
  String dynamicuiRemoveAttachment(String title);

  /// No description provided for @dynamicuiRemoveExistingImage.
  ///
  /// In en, this message translates to:
  /// **'Remove existing image {index}'**
  String dynamicuiRemoveExistingImage(int index);

  /// No description provided for @dynamicuiRemoveImage.
  ///
  /// In en, this message translates to:
  /// **'Remove image {index}'**
  String dynamicuiRemoveImage(int index);

  /// No description provided for @dynamicuiReorderImage.
  ///
  /// In en, this message translates to:
  /// **'Reorder image {index}'**
  String dynamicuiReorderImage(int index);

  /// No description provided for @dynamicuiReplyAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow comments'**
  String get dynamicuiReplyAllow;

  /// No description provided for @dynamicuiReplyClose.
  ///
  /// In en, this message translates to:
  /// **'Turn off comments'**
  String get dynamicuiReplyClose;

  /// No description provided for @dynamicuiReplySelected.
  ///
  /// In en, this message translates to:
  /// **'Selected comments'**
  String get dynamicuiReplySelected;

  /// No description provided for @dynamicuiReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get dynamicuiReport;

  /// No description provided for @dynamicuiReportDetail.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get dynamicuiReportDetail;

  /// No description provided for @dynamicuiReportDetailOptional.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get dynamicuiReportDetailOptional;

  /// No description provided for @dynamicuiReportDetailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please describe the report'**
  String get dynamicuiReportDetailRequired;

  /// No description provided for @dynamicuiReported.
  ///
  /// In en, this message translates to:
  /// **'Reported'**
  String get dynamicuiReported;

  /// No description provided for @dynamicuiReportLocked.
  ///
  /// In en, this message translates to:
  /// **'The report was submitted or its result is unconfirmed. Please do not report again.'**
  String get dynamicuiReportLocked;

  /// No description provided for @dynamicuiReportPost.
  ///
  /// In en, this message translates to:
  /// **'Report post'**
  String get dynamicuiReportPost;

  /// No description provided for @dynamicuiReportReason.
  ///
  /// In en, this message translates to:
  /// **'Report reason'**
  String get dynamicuiReportReason;

  /// No description provided for @dynamicuiReportSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Report submitted'**
  String get dynamicuiReportSubmitted;

  /// No description provided for @dynamicuiRepostAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'I have verified the result. Allow reposting again'**
  String get dynamicuiRepostAcknowledge;

  /// No description provided for @dynamicuiRepostArticle.
  ///
  /// In en, this message translates to:
  /// **'Repost article'**
  String get dynamicuiRepostArticle;

  /// No description provided for @dynamicuiReposted.
  ///
  /// In en, this message translates to:
  /// **'Post reposted'**
  String get dynamicuiReposted;

  /// No description provided for @dynamicuiRepostForbidden.
  ///
  /// In en, this message translates to:
  /// **'Reposting is disabled for this post'**
  String get dynamicuiRepostForbidden;

  /// No description provided for @dynamicuiReposting.
  ///
  /// In en, this message translates to:
  /// **'Reposting…'**
  String get dynamicuiReposting;

  /// No description provided for @dynamicuiRepostPost.
  ///
  /// In en, this message translates to:
  /// **'Repost'**
  String get dynamicuiRepostPost;

  /// No description provided for @dynamicuiRepostReasonHint.
  ///
  /// In en, this message translates to:
  /// **'Say why you are reposting (optional)'**
  String get dynamicuiRepostReasonHint;

  /// No description provided for @dynamicuiRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get dynamicuiRequestCancelled;

  /// No description provided for @dynamicuiReservationAttachment.
  ///
  /// In en, this message translates to:
  /// **'Live reservation: {title}'**
  String dynamicuiReservationAttachment(String title);

  /// No description provided for @dynamicuiReservationFailed.
  ///
  /// In en, this message translates to:
  /// **'Reservation action failed. Please try again later.'**
  String get dynamicuiReservationFailed;

  /// No description provided for @dynamicuiReservationHint.
  ///
  /// In en, this message translates to:
  /// **'The reservation is created when you post. Make sure your account has live streaming permission.'**
  String get dynamicuiReservationHint;

  /// No description provided for @dynamicuiReservationInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a title and choose a start time within the next 90 days'**
  String get dynamicuiReservationInvalid;

  /// No description provided for @dynamicuiReservationSave.
  ///
  /// In en, this message translates to:
  /// **'Save reservation'**
  String get dynamicuiReservationSave;

  /// No description provided for @dynamicuiReservationStateUnknown.
  ///
  /// In en, this message translates to:
  /// **'The reservation status cannot be confirmed yet. Please refresh later.'**
  String get dynamicuiReservationStateUnknown;

  /// No description provided for @dynamicuiReservationTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Reservation title'**
  String get dynamicuiReservationTitleLabel;

  /// No description provided for @dynamicuiReservationUncertain.
  ///
  /// In en, this message translates to:
  /// **'The reservation result cannot be confirmed yet. Please refresh the status before trying again. It was not retried automatically.'**
  String get dynamicuiReservationUncertain;

  /// No description provided for @dynamicuiReservedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} reserved'**
  String dynamicuiReservedCount(int count);

  /// No description provided for @dynamicuiRestoreVisible.
  ///
  /// In en, this message translates to:
  /// **'Show again'**
  String get dynamicuiRestoreVisible;

  /// No description provided for @dynamicuiRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get dynamicuiRetry;

  /// No description provided for @dynamicuiSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get dynamicuiSaveChanges;

  /// No description provided for @dynamicuiSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get dynamicuiSaveImage;

  /// No description provided for @dynamicuiSavePost.
  ///
  /// In en, this message translates to:
  /// **'Save post'**
  String get dynamicuiSavePost;

  /// No description provided for @dynamicuiSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get dynamicuiSaving;

  /// No description provided for @dynamicuiScheduledAt.
  ///
  /// In en, this message translates to:
  /// **'Scheduled {time}'**
  String dynamicuiScheduledAt(String time);

  /// No description provided for @dynamicuiSchedulePublish.
  ///
  /// In en, this message translates to:
  /// **'Schedule post'**
  String get dynamicuiSchedulePublish;

  /// No description provided for @dynamicuiScheduleRange.
  ///
  /// In en, this message translates to:
  /// **'Choose a time between 6 minutes and 7 days from now'**
  String get dynamicuiScheduleRange;

  /// No description provided for @dynamicuiSearchTopic.
  ///
  /// In en, this message translates to:
  /// **'Search topics'**
  String get dynamicuiSearchTopic;

  /// No description provided for @dynamicuiSearchUser.
  ///
  /// In en, this message translates to:
  /// **'Search users'**
  String get dynamicuiSearchUser;

  /// No description provided for @dynamicuiSelectedComments.
  ///
  /// In en, this message translates to:
  /// **'Selected comments'**
  String get dynamicuiSelectedComments;

  /// No description provided for @dynamicuiSentToMessage.
  ///
  /// In en, this message translates to:
  /// **'Sent to messages'**
  String get dynamicuiSentToMessage;

  /// No description provided for @dynamicuiServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The post service is temporarily unavailable'**
  String get dynamicuiServiceUnavailable;

  /// No description provided for @dynamicuiShareConfirmArticle.
  ///
  /// In en, this message translates to:
  /// **'Send this article to {name}?'**
  String dynamicuiShareConfirmArticle(String name);

  /// No description provided for @dynamicuiShareConfirmPost.
  ///
  /// In en, this message translates to:
  /// **'Send this post to {name}?'**
  String dynamicuiShareConfirmPost(String name);

  /// No description provided for @dynamicuiSharePost.
  ///
  /// In en, this message translates to:
  /// **'Share post'**
  String get dynamicuiSharePost;

  /// No description provided for @dynamicuiShareRetryArticle.
  ///
  /// In en, this message translates to:
  /// **'The last send to {name} is unconfirmed. Check that conversation first, and try again only after confirming this article was not sent.'**
  String dynamicuiShareRetryArticle(String name);

  /// No description provided for @dynamicuiShareRetryPost.
  ///
  /// In en, this message translates to:
  /// **'The last send to {name} is unconfirmed. Check that conversation first, and try again only after confirming this post was not sent.'**
  String dynamicuiShareRetryPost(String name);

  /// No description provided for @dynamicuiShareToMessage.
  ///
  /// In en, this message translates to:
  /// **'Share to messages'**
  String get dynamicuiShareToMessage;

  /// No description provided for @dynamicuiSignedOutDraftCleared.
  ///
  /// In en, this message translates to:
  /// **'You have signed out and the draft was cleared. Please sign in again.'**
  String get dynamicuiSignedOutDraftCleared;

  /// No description provided for @dynamicuiSubmitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get dynamicuiSubmitReport;

  /// No description provided for @dynamicuiSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting…'**
  String get dynamicuiSubmitting;

  /// No description provided for @dynamicuiTempBlocksRestoreHint.
  ///
  /// In en, this message translates to:
  /// **'Restored after restarting the app or switching accounts.'**
  String get dynamicuiTempBlocksRestoreHint;

  /// No description provided for @dynamicuiTempBlockUploader.
  ///
  /// In en, this message translates to:
  /// **'Temporarily block this uploader'**
  String get dynamicuiTempBlockUploader;

  /// No description provided for @dynamicuiTemporaryBlockedUploaders.
  ///
  /// In en, this message translates to:
  /// **'Temporarily blocked uploaders'**
  String get dynamicuiTemporaryBlockedUploaders;

  /// No description provided for @dynamicuiTextHint.
  ///
  /// In en, this message translates to:
  /// **'Share something new…'**
  String get dynamicuiTextHint;

  /// No description provided for @dynamicuiTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Title (optional, up to 20 characters)'**
  String get dynamicuiTitleHint;

  /// No description provided for @dynamicuiTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get dynamicuiTopic;

  /// No description provided for @dynamicuiTopicActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Action failed. Please try again later.'**
  String get dynamicuiTopicActionFailed;

  /// No description provided for @dynamicuiTopicActions.
  ///
  /// In en, this message translates to:
  /// **'Topic actions'**
  String get dynamicuiTopicActions;

  /// No description provided for @dynamicuiTopicCreator.
  ///
  /// In en, this message translates to:
  /// **'Topic creator'**
  String get dynamicuiTopicCreator;

  /// No description provided for @dynamicuiTopicFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get dynamicuiTopicFavorite;

  /// No description provided for @dynamicuiTopicFavoriteUncertain.
  ///
  /// In en, this message translates to:
  /// **'The favorite result is unconfirmed. Refresh the topic and check.'**
  String get dynamicuiTopicFavoriteUncertain;

  /// No description provided for @dynamicuiTopicFoldedFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load collapsed content. Please try again.'**
  String get dynamicuiTopicFoldedFailed;

  /// No description provided for @dynamicuiTopicIdentityMismatch.
  ///
  /// In en, this message translates to:
  /// **'Topic identity does not match'**
  String get dynamicuiTopicIdentityMismatch;

  /// No description provided for @dynamicuiTopicInvalidAddress.
  ///
  /// In en, this message translates to:
  /// **'Invalid topic address'**
  String get dynamicuiTopicInvalidAddress;

  /// No description provided for @dynamicuiTopicJoin.
  ///
  /// In en, this message translates to:
  /// **'Join topic'**
  String get dynamicuiTopicJoin;

  /// No description provided for @dynamicuiTopicLimitReached.
  ///
  /// In en, this message translates to:
  /// **'500 posts shown. Refresh to see more.'**
  String get dynamicuiTopicLimitReached;

  /// No description provided for @dynamicuiTopicLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the topic. Please try again.'**
  String get dynamicuiTopicLoadFailed;

  /// No description provided for @dynamicuiTopicLoadFailedShort.
  ///
  /// In en, this message translates to:
  /// **'Failed to load the topic'**
  String get dynamicuiTopicLoadFailedShort;

  /// No description provided for @dynamicuiTopicLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more posts'**
  String get dynamicuiTopicLoadMore;

  /// No description provided for @dynamicuiTopicNoMore.
  ///
  /// In en, this message translates to:
  /// **'No more posts'**
  String get dynamicuiTopicNoMore;

  /// No description provided for @dynamicuiTopicNoNewPosts.
  ///
  /// In en, this message translates to:
  /// **'No new posts. Please refresh or try again.'**
  String get dynamicuiTopicNoNewPosts;

  /// No description provided for @dynamicuiTopicNoPosts.
  ///
  /// In en, this message translates to:
  /// **'No posts under this topic yet'**
  String get dynamicuiTopicNoPosts;

  /// No description provided for @dynamicuiTopicNotFound.
  ///
  /// In en, this message translates to:
  /// **'No topics found'**
  String get dynamicuiTopicNotFound;

  /// No description provided for @dynamicuiTopicPagingStalled.
  ///
  /// In en, this message translates to:
  /// **'Topic paging did not advance. Please try again.'**
  String get dynamicuiTopicPagingStalled;

  /// No description provided for @dynamicuiTopicReasonFlameWar.
  ///
  /// In en, this message translates to:
  /// **'Topic inciting conflict'**
  String get dynamicuiTopicReasonFlameWar;

  /// No description provided for @dynamicuiTopicReasonViolation.
  ///
  /// In en, this message translates to:
  /// **'Rule-breaking topic'**
  String get dynamicuiTopicReasonViolation;

  /// No description provided for @dynamicuiTopicRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh topic'**
  String get dynamicuiTopicRefresh;

  /// No description provided for @dynamicuiTopicReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report topic'**
  String get dynamicuiTopicReportTitle;

  /// No description provided for @dynamicuiTopicReportUncertain.
  ///
  /// In en, this message translates to:
  /// **'The report result is unconfirmed. Please do not submit again.'**
  String get dynamicuiTopicReportUncertain;

  /// No description provided for @dynamicuiTopicServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The topic service is temporarily unavailable'**
  String get dynamicuiTopicServiceUnavailable;

  /// No description provided for @dynamicuiTopicStartedBy.
  ///
  /// In en, this message translates to:
  /// **'Started by {name}'**
  String dynamicuiTopicStartedBy(String name);

  /// No description provided for @dynamicuiTopicStats.
  ///
  /// In en, this message translates to:
  /// **'{views} views · {discuss} discussions'**
  String dynamicuiTopicStats(String views, String discuss);

  /// No description provided for @dynamicuiTopicSubmitFailed.
  ///
  /// In en, this message translates to:
  /// **'Submission failed. Check your sign-in status and try again.'**
  String get dynamicuiTopicSubmitFailed;

  /// No description provided for @dynamicuiTopicUnfavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get dynamicuiTopicUnfavorite;

  /// No description provided for @dynamicuiUnlikePost.
  ///
  /// In en, this message translates to:
  /// **'Unlike post'**
  String get dynamicuiUnlikePost;

  /// No description provided for @dynamicuiUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get dynamicuiUnpin;

  /// No description provided for @dynamicuiUploadedPublishing.
  ///
  /// In en, this message translates to:
  /// **'Uploaded {uploaded}/{total} images. Publishing…'**
  String dynamicuiUploadedPublishing(int uploaded, int total);

  /// No description provided for @dynamicuiUploaderBlocked.
  ///
  /// In en, this message translates to:
  /// **'This uploader is temporarily blocked'**
  String get dynamicuiUploaderBlocked;

  /// No description provided for @dynamicuiUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get dynamicuiUserNotFound;

  /// No description provided for @dynamicuiVerifyPublishResult.
  ///
  /// In en, this message translates to:
  /// **'Verify publish result'**
  String get dynamicuiVerifyPublishResult;

  /// No description provided for @dynamicuiVideoStats.
  ///
  /// In en, this message translates to:
  /// **'{plays} views · {danmaku} danmaku'**
  String dynamicuiVideoStats(String plays, String danmaku);

  /// No description provided for @dynamicuiViewComments.
  ///
  /// In en, this message translates to:
  /// **'View comments'**
  String get dynamicuiViewComments;

  /// No description provided for @dynamicuiViewPostDetail.
  ///
  /// In en, this message translates to:
  /// **'View post details'**
  String get dynamicuiViewPostDetail;

  /// No description provided for @dynamicuiViewPostImage.
  ///
  /// In en, this message translates to:
  /// **'View post image'**
  String get dynamicuiViewPostImage;

  /// No description provided for @dynamicuiViewTopic.
  ///
  /// In en, this message translates to:
  /// **'View topic {name}'**
  String dynamicuiViewTopic(String name);

  /// No description provided for @dynamicuiVisibility.
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get dynamicuiVisibility;

  /// No description provided for @dynamicuiVisibilityUpdated.
  ///
  /// In en, this message translates to:
  /// **'Visibility updated'**
  String get dynamicuiVisibilityUpdated;

  /// No description provided for @dynamicuiVisibleEveryone.
  ///
  /// In en, this message translates to:
  /// **'Visible to everyone'**
  String get dynamicuiVisibleEveryone;

  /// No description provided for @dynamicuiVisibleOnlyMe.
  ///
  /// In en, this message translates to:
  /// **'Only visible to me'**
  String get dynamicuiVisibleOnlyMe;

  /// No description provided for @downloadErrIndexInitFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t initialize the download index'**
  String get downloadErrIndexInitFailed;

  /// No description provided for @downloadErrFolderPickerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Folder selection is unavailable'**
  String get downloadErrFolderPickerUnavailable;

  /// No description provided for @downloadErrServiceNotInitialized.
  ///
  /// In en, this message translates to:
  /// **'The download service isn\'t ready yet'**
  String get downloadErrServiceNotInitialized;

  /// No description provided for @downloadErrOfflineNotFound.
  ///
  /// In en, this message translates to:
  /// **'This offline download doesn\'t exist'**
  String get downloadErrOfflineNotFound;

  /// No description provided for @downloadErrPublicLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The public download location is unavailable. Re-authorize it or connect the storage device.'**
  String get downloadErrPublicLocationUnavailable;

  /// No description provided for @downloadErrFolderInfoInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid folder information'**
  String get downloadErrFolderInfoInvalid;

  /// No description provided for @downloadErrFolderUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the folder'**
  String get downloadErrFolderUnreadable;

  /// No description provided for @downloadErrPickPublicLocationFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a public download location first'**
  String get downloadErrPickPublicLocationFirst;

  /// No description provided for @downloadErrSaveCancelled.
  ///
  /// In en, this message translates to:
  /// **'Saving was cancelled'**
  String get downloadErrSaveCancelled;

  /// No description provided for @downloadErrBackgroundUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The background download service is unavailable'**
  String get downloadErrBackgroundUnavailable;

  /// No description provided for @downloadErrBackgroundNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Background downloads aren\'t allowed by the system. Return to the app and try again.'**
  String get downloadErrBackgroundNotAllowed;

  /// No description provided for @downloadErrBackgroundResponseInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid background download response'**
  String get downloadErrBackgroundResponseInvalid;

  /// No description provided for @downloadErrCancelled.
  ///
  /// In en, this message translates to:
  /// **'Download cancelled'**
  String get downloadErrCancelled;

  /// No description provided for @downloadErrBackgroundTempUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The temporary file for the background download is unavailable'**
  String get downloadErrBackgroundTempUnavailable;

  /// No description provided for @downloadErrBackgroundRequestInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid background download request or response'**
  String get downloadErrBackgroundRequestInvalid;

  /// No description provided for @downloadMuxCancelled.
  ///
  /// In en, this message translates to:
  /// **'Merge cancelled'**
  String get downloadMuxCancelled;

  /// No description provided for @downloadMuxTimeout.
  ///
  /// In en, this message translates to:
  /// **'Merge timed out. Please try again.'**
  String get downloadMuxTimeout;

  /// No description provided for @downloadMuxUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Audio and video can\'t be merged right now'**
  String get downloadMuxUnavailable;

  /// No description provided for @downloadMuxInputInvalid.
  ///
  /// In en, this message translates to:
  /// **'The audio/video format isn\'t supported or the file is incomplete'**
  String get downloadMuxInputInvalid;

  /// No description provided for @downloadMuxVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Merged file verification failed. The separate tracks were kept.'**
  String get downloadMuxVerificationFailed;

  /// No description provided for @downloadMuxWriteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t write the merged file. Check the remaining storage space.'**
  String get downloadMuxWriteFailed;

  /// No description provided for @downloadMuxFailed.
  ///
  /// In en, this message translates to:
  /// **'Merge failed. The separate tracks were kept; you can retry.'**
  String get downloadMuxFailed;

  /// No description provided for @downloadErrNoMediaUrl.
  ///
  /// In en, this message translates to:
  /// **'No media download URL is available'**
  String get downloadErrNoMediaUrl;

  /// No description provided for @downloadErrTimeLimit.
  ///
  /// In en, this message translates to:
  /// **'The download exceeded the time limit'**
  String get downloadErrTimeLimit;

  /// No description provided for @downloadErrMediaUrlExpired.
  ///
  /// In en, this message translates to:
  /// **'The media URL has expired (HTTP {status})'**
  String downloadErrMediaUrlExpired(String status);

  /// No description provided for @downloadErrMediaDownloadHttp.
  ///
  /// In en, this message translates to:
  /// **'Media download failed (HTTP {status})'**
  String downloadErrMediaDownloadHttp(String status);

  /// No description provided for @downloadErrResumeRangeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid media resume range'**
  String get downloadErrResumeRangeInvalid;

  /// No description provided for @downloadErrResponseLengthMissing.
  ///
  /// In en, this message translates to:
  /// **'The media response has no valid length'**
  String get downloadErrResponseLengthMissing;

  /// No description provided for @downloadErrResponseLengthMismatch.
  ///
  /// In en, this message translates to:
  /// **'The media response length doesn\'t match'**
  String get downloadErrResponseLengthMismatch;

  /// No description provided for @downloadErrResponseTooLong.
  ///
  /// In en, this message translates to:
  /// **'The media response exceeded its declared length'**
  String get downloadErrResponseTooLong;

  /// No description provided for @downloadErrResponseEndedEarly.
  ///
  /// In en, this message translates to:
  /// **'The media response ended early'**
  String get downloadErrResponseEndedEarly;

  /// No description provided for @downloadErrSegmentValidatorMissing.
  ///
  /// In en, this message translates to:
  /// **'The media segment response has no resume validator'**
  String get downloadErrSegmentValidatorMissing;

  /// No description provided for @downloadErrMediaTimeout.
  ///
  /// In en, this message translates to:
  /// **'Media download timed out'**
  String get downloadErrMediaTimeout;

  /// No description provided for @downloadErrConnectionInterrupted.
  ///
  /// In en, this message translates to:
  /// **'The media connection was interrupted'**
  String get downloadErrConnectionInterrupted;

  /// No description provided for @downloadErrConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'The media connection failed'**
  String get downloadErrConnectionFailed;

  /// No description provided for @downloadErrMediaDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Media download failed'**
  String get downloadErrMediaDownloadFailed;

  /// No description provided for @downloadErrExtrasTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Offline extras exceed the size limit'**
  String get downloadErrExtrasTooLarge;

  /// No description provided for @downloadErrOfflineVideoUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The offline video file is missing or unreadable'**
  String get downloadErrOfflineVideoUnreadable;

  /// No description provided for @downloadErrOfflineAudioUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The offline audio file is missing or unreadable'**
  String get downloadErrOfflineAudioUnreadable;

  /// No description provided for @downloadErrAppDirUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The app download folder is missing or inaccessible'**
  String get downloadErrAppDirUnavailable;

  /// No description provided for @downloadErrDirCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t access or create the download folder'**
  String get downloadErrDirCreateFailed;

  /// No description provided for @downloadErrDirUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The download folder is missing or inaccessible'**
  String get downloadErrDirUnavailable;

  /// No description provided for @downloadErrMediaLengthIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The media file length is incomplete'**
  String get downloadErrMediaLengthIncomplete;

  /// No description provided for @downloadErrPreviewOnly.
  ///
  /// In en, this message translates to:
  /// **'This account can only play preview clips and can\'t download the full episode'**
  String get downloadErrPreviewOnly;

  /// No description provided for @downloadErrNoAudioTrack.
  ///
  /// In en, this message translates to:
  /// **'No audio track is available to download'**
  String get downloadErrNoAudioTrack;

  /// No description provided for @downloadErrQualityUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The selected quality or video codec is currently unavailable'**
  String get downloadErrQualityUnavailable;

  /// No description provided for @downloadWarnCoverInfoFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get cover info: {reason}'**
  String downloadWarnCoverInfoFailed(String reason);

  /// No description provided for @downloadWarnCoverSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the cover: {reason}'**
  String downloadWarnCoverSaveFailed(String reason);

  /// No description provided for @downloadWarnSubtitleTracksCapped.
  ///
  /// In en, this message translates to:
  /// **'More than 16 subtitle tracks; only the first 16 were saved'**
  String get downloadWarnSubtitleTracksCapped;

  /// No description provided for @downloadWarnSubtitleTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Subtitle content exceeds the offline limit; skipped \"{label}\"'**
  String downloadWarnSubtitleTooLarge(String label);

  /// No description provided for @downloadWarnSubtitleSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save subtitle \"{label}\": {reason}'**
  String downloadWarnSubtitleSaveFailed(String label, String reason);

  /// No description provided for @downloadWarnSubtitleListFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get the subtitle list: {reason}'**
  String downloadWarnSubtitleListFailed(String reason);

  /// No description provided for @downloadWarnDanmakuSegmentsCapped.
  ///
  /// In en, this message translates to:
  /// **'Danmaku spans more than 120 segments; only the first 120 were saved'**
  String get downloadWarnDanmakuSegmentsCapped;

  /// No description provided for @downloadWarnDanmakuSegmentTooMany.
  ///
  /// In en, this message translates to:
  /// **'Danmaku segment {segment} has more than 6000 entries; only the first 6000 were saved'**
  String downloadWarnDanmakuSegmentTooMany(int segment);

  /// No description provided for @downloadWarnDanmakuLongSkipped.
  ///
  /// In en, this message translates to:
  /// **'Danmaku segment {segment} has overly long entries; they were skipped'**
  String downloadWarnDanmakuLongSkipped(int segment);

  /// No description provided for @downloadWarnDanmakuCapacity.
  ///
  /// In en, this message translates to:
  /// **'Danmaku exceeds the offline storage limit; the rest weren\'t saved'**
  String get downloadWarnDanmakuCapacity;

  /// No description provided for @downloadWarnDanmakuCapped.
  ///
  /// In en, this message translates to:
  /// **'More than 60000 danmaku; only the first 60000 were saved'**
  String get downloadWarnDanmakuCapped;

  /// No description provided for @downloadWarnDanmakuSegmentFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get danmaku segment {segment}: {reason}'**
  String downloadWarnDanmakuSegmentFailed(int segment, String reason);

  /// No description provided for @downloadErrContentFormat.
  ///
  /// In en, this message translates to:
  /// **'Network or content format error'**
  String get downloadErrContentFormat;

  /// No description provided for @downloadErrCoverUrlInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid cover URL'**
  String get downloadErrCoverUrlInvalid;

  /// No description provided for @downloadErrCoverResponseInvalid.
  ///
  /// In en, this message translates to:
  /// **'The cover response is invalid or larger than 4 MiB'**
  String get downloadErrCoverResponseInvalid;

  /// No description provided for @downloadErrCoverTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The cover is larger than 4 MiB'**
  String get downloadErrCoverTooLarge;

  /// No description provided for @downloadErrCoverTimeout.
  ///
  /// In en, this message translates to:
  /// **'Reading the cover timed out'**
  String get downloadErrCoverTimeout;

  /// No description provided for @downloadErrCoverRedirects.
  ///
  /// In en, this message translates to:
  /// **'Too many cover redirects'**
  String get downloadErrCoverRedirects;

  /// No description provided for @downloadErrPublicOpenUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This platform can\'t open this public download'**
  String get downloadErrPublicOpenUnsupported;

  /// No description provided for @downloadErrOfflineFileUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The offline file is missing or unreadable'**
  String get downloadErrOfflineFileUnreadable;

  /// No description provided for @downloadErrOfflineDirUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The offline folder is unavailable'**
  String get downloadErrOfflineDirUnavailable;

  /// No description provided for @downloadErrServiceClosed.
  ///
  /// In en, this message translates to:
  /// **'The download service has been closed'**
  String get downloadErrServiceClosed;

  /// No description provided for @downloadErrMergeUnavailableChooseSeparate.
  ///
  /// In en, this message translates to:
  /// **'Audio and video can\'t be merged right now. Choose to save separate tracks.'**
  String get downloadErrMergeUnavailableChooseSeparate;

  /// No description provided for @downloadErrQueueLimit.
  ///
  /// In en, this message translates to:
  /// **'The download queue keeps at most 500 items'**
  String get downloadErrQueueLimit;

  /// No description provided for @downloadErrTrackUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The selected quality or audio/video tracks are unavailable'**
  String get downloadErrTrackUnavailable;

  /// No description provided for @downloadErrRefreshedTrackUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The selected tracks are unavailable after refresh'**
  String get downloadErrRefreshedTrackUnavailable;

  /// No description provided for @downloadErrIndexWriteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t write the download index'**
  String get downloadErrIndexWriteFailed;

  /// No description provided for @downloadErrFileIoFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read or write the offline file'**
  String get downloadErrFileIoFailed;

  /// No description provided for @downloadErrGeneric.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Please try again.'**
  String get downloadErrGeneric;

  /// No description provided for @downloadErrMediaFileUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The media file is missing or unreadable'**
  String get downloadErrMediaFileUnreadable;

  /// No description provided for @downloadWarnExtrasFailedWith.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download extras: {reason}'**
  String downloadWarnExtrasFailedWith(String reason);

  /// No description provided for @downloadWarnExtrasFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download extras'**
  String get downloadWarnExtrasFailed;

  /// No description provided for @downloadErrPublicDeleteUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This platform can\'t delete this public download'**
  String get downloadErrPublicDeleteUnsupported;

  /// No description provided for @downloadErrIndexSwitchFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t switch the download index'**
  String get downloadErrIndexSwitchFailed;

  /// No description provided for @downloadErrAccountSwitched.
  ///
  /// In en, this message translates to:
  /// **'The account has changed'**
  String get downloadErrAccountSwitched;

  /// No description provided for @downloadFolderAccessRequired.
  ///
  /// In en, this message translates to:
  /// **'File access permission is required to choose and save downloads. Allow access and try again.'**
  String get downloadFolderAccessRequired;

  /// No description provided for @downloadFolderReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the folder. Please try again.'**
  String get downloadFolderReadFailed;

  /// No description provided for @downloadFolderSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save to this folder. Please try again.'**
  String get downloadFolderSaveFailed;

  /// No description provided for @downloadFolderDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Download Folder'**
  String get downloadFolderDialogTitle;

  /// No description provided for @downloadFolderParent.
  ///
  /// In en, this message translates to:
  /// **'Up one level'**
  String get downloadFolderParent;

  /// No description provided for @downloadFolderChooseLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose a storage location'**
  String get downloadFolderChooseLocation;

  /// No description provided for @downloadFolderReauthorize.
  ///
  /// In en, this message translates to:
  /// **'Re-authorize'**
  String get downloadFolderReauthorize;

  /// No description provided for @downloadFolderReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get downloadFolderReload;

  /// No description provided for @downloadFolderNoStorage.
  ///
  /// In en, this message translates to:
  /// **'No storage device available'**
  String get downloadFolderNoStorage;

  /// No description provided for @downloadFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'This folder has no subfolders'**
  String get downloadFolderEmpty;

  /// No description provided for @downloadFolderTruncated.
  ///
  /// In en, this message translates to:
  /// **'Too many subfolders; showing only the first 2000.'**
  String get downloadFolderTruncated;

  /// No description provided for @downloadFolderAffectsNewOnly.
  ///
  /// In en, this message translates to:
  /// **'Only affects tasks added afterwards.'**
  String get downloadFolderAffectsNewOnly;

  /// No description provided for @downloadFolderChooseThis.
  ///
  /// In en, this message translates to:
  /// **'Choose This Folder'**
  String get downloadFolderChooseThis;

  /// No description provided for @downloadDialogNoVideoTrack.
  ///
  /// In en, this message translates to:
  /// **'This episode has no video track available to download'**
  String get downloadDialogNoVideoTrack;

  /// No description provided for @downloadDialogNoAudioTrack.
  ///
  /// In en, this message translates to:
  /// **'This episode has no audio track available to download'**
  String get downloadDialogNoAudioTrack;

  /// No description provided for @downloadDialogOptionsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load download options. Please try again.'**
  String get downloadDialogOptionsFailed;

  /// No description provided for @downloadDialogAccountChanged.
  ///
  /// In en, this message translates to:
  /// **'The account has changed. Reopen the download dialog.'**
  String get downloadDialogAccountChanged;

  /// No description provided for @downloadDialogAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {count} download tasks'**
  String downloadDialogAdded(int count);

  /// No description provided for @downloadDialogAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add the tasks. Please try again.'**
  String get downloadDialogAddFailed;

  /// No description provided for @downloadDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Download Video'**
  String get downloadDialogTitle;

  /// No description provided for @downloadDialogSelectHint.
  ///
  /// In en, this message translates to:
  /// **'Choose parts or episodes · {selected} / {total} selected'**
  String downloadDialogSelectHint(int selected, int total);

  /// No description provided for @downloadDialogSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get downloadDialogSelectAll;

  /// No description provided for @downloadDialogClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get downloadDialogClear;

  /// No description provided for @downloadEpisodeNumber.
  ///
  /// In en, this message translates to:
  /// **'Episode {number}'**
  String downloadEpisodeNumber(String number);

  /// No description provided for @downloadDialogNotDownloadable.
  ///
  /// In en, this message translates to:
  /// **'Not downloadable'**
  String get downloadDialogNotDownloadable;

  /// No description provided for @downloadDialogLoadingOptions.
  ///
  /// In en, this message translates to:
  /// **'Loading available video and audio qualities…'**
  String get downloadDialogLoadingOptions;

  /// No description provided for @downloadDialogQuality.
  ///
  /// In en, this message translates to:
  /// **'Video Quality'**
  String get downloadDialogQuality;

  /// No description provided for @downloadDialogCodec.
  ///
  /// In en, this message translates to:
  /// **'Video Codec'**
  String get downloadDialogCodec;

  /// No description provided for @downloadDialogAudioQuality.
  ///
  /// In en, this message translates to:
  /// **'Audio Quality'**
  String get downloadDialogAudioQuality;

  /// No description provided for @downloadDialogAudioFallbackHint.
  ///
  /// In en, this message translates to:
  /// **'If another episode lacks the selected audio quality, an available tier is chosen automatically'**
  String get downloadDialogAudioFallbackHint;

  /// No description provided for @downloadDialogOutput.
  ///
  /// In en, this message translates to:
  /// **'Save Format'**
  String get downloadDialogOutput;

  /// No description provided for @downloadDialogMergeHint.
  ///
  /// In en, this message translates to:
  /// **'Keeps the original quality; subtitles and danmaku are saved separately'**
  String get downloadDialogMergeHint;

  /// No description provided for @downloadDialogMergeUnavailableHint.
  ///
  /// In en, this message translates to:
  /// **'Merging isn\'t available right now; save as separate tracks'**
  String get downloadDialogMergeUnavailableHint;

  /// No description provided for @downloadDialogSaveDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Save Danmaku'**
  String get downloadDialogSaveDanmaku;

  /// No description provided for @downloadDialogSaveSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Save Subtitles'**
  String get downloadDialogSaveSubtitles;

  /// No description provided for @downloadDialogReloadOptions.
  ///
  /// In en, this message translates to:
  /// **'Reload Download Options'**
  String get downloadDialogReloadOptions;

  /// No description provided for @downloadDialogAdding.
  ///
  /// In en, this message translates to:
  /// **'Adding…'**
  String get downloadDialogAdding;

  /// No description provided for @downloadDialogStart.
  ///
  /// In en, this message translates to:
  /// **'Start Download'**
  String get downloadDialogStart;

  /// No description provided for @downloadOutputSeparate.
  ///
  /// In en, this message translates to:
  /// **'Separate audio/video tracks'**
  String get downloadOutputSeparate;

  /// No description provided for @downloadOutputMp4.
  ///
  /// In en, this message translates to:
  /// **'Merge to MP4'**
  String get downloadOutputMp4;

  /// No description provided for @downloadOutputMkv.
  ///
  /// In en, this message translates to:
  /// **'Merge to MKV'**
  String get downloadOutputMkv;

  /// No description provided for @downloadCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get downloadCategoryAll;

  /// No description provided for @downloadCategoryVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get downloadCategoryVideo;

  /// No description provided for @downloadCategoryBangumi.
  ///
  /// In en, this message translates to:
  /// **'Anime'**
  String get downloadCategoryBangumi;

  /// No description provided for @downloadCategoryGuochuang.
  ///
  /// In en, this message translates to:
  /// **'Chinese Animation'**
  String get downloadCategoryGuochuang;

  /// No description provided for @downloadCategoryCinema.
  ///
  /// In en, this message translates to:
  /// **'Movies & Series'**
  String get downloadCategoryCinema;

  /// No description provided for @downloadGroupSeason.
  ///
  /// In en, this message translates to:
  /// **'This Season'**
  String get downloadGroupSeason;

  /// No description provided for @downloadGroupCollection.
  ///
  /// In en, this message translates to:
  /// **'Video Collection'**
  String get downloadGroupCollection;

  /// No description provided for @downloadGroupVideo.
  ///
  /// In en, this message translates to:
  /// **'Video Parts'**
  String get downloadGroupVideo;

  /// No description provided for @downloadCountEpisodes.
  ///
  /// In en, this message translates to:
  /// **'{count} episodes'**
  String downloadCountEpisodes(int count);

  /// No description provided for @downloadCountCollection.
  ///
  /// In en, this message translates to:
  /// **'{posts} videos · {parts} P'**
  String downloadCountCollection(int posts, int parts);

  /// No description provided for @downloadCountParts.
  ///
  /// In en, this message translates to:
  /// **'{count} P'**
  String downloadCountParts(int count);

  /// No description provided for @downloadCountOneVideo.
  ///
  /// In en, this message translates to:
  /// **'1 video'**
  String get downloadCountOneVideo;

  /// No description provided for @downloadDolbyVision.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision'**
  String get downloadDolbyVision;

  /// No description provided for @downloadQuality1080p60.
  ///
  /// In en, this message translates to:
  /// **'1080P 60 fps'**
  String get downloadQuality1080p60;

  /// No description provided for @downloadQuality720p60.
  ///
  /// In en, this message translates to:
  /// **'720P 60 fps'**
  String get downloadQuality720p60;

  /// No description provided for @downloadQualityFallback.
  ///
  /// In en, this message translates to:
  /// **'Quality {quality}'**
  String downloadQualityFallback(int quality);

  /// No description provided for @downloadNoticeFailed.
  ///
  /// In en, this message translates to:
  /// **'Operation failed. Please try again.'**
  String get downloadNoticeFailed;

  /// No description provided for @downloadScreenRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh downloads'**
  String get downloadScreenRefresh;

  /// No description provided for @downloadScreenSettings.
  ///
  /// In en, this message translates to:
  /// **'Download Settings'**
  String get downloadScreenSettings;

  /// No description provided for @downloadTabCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get downloadTabCompleted;

  /// No description provided for @downloadTabQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get downloadTabQueue;

  /// No description provided for @downloadSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search titles or episodes'**
  String get downloadSearchHint;

  /// No description provided for @downloadPauseAll.
  ///
  /// In en, this message translates to:
  /// **'Pause All'**
  String get downloadPauseAll;

  /// No description provided for @downloadResumeAll.
  ///
  /// In en, this message translates to:
  /// **'Resume All'**
  String get downloadResumeAll;

  /// No description provided for @downloadEmptyNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching download tasks'**
  String get downloadEmptyNoMatch;

  /// No description provided for @downloadEmptyNoCompleted.
  ///
  /// In en, this message translates to:
  /// **'No completed downloads yet'**
  String get downloadEmptyNoCompleted;

  /// No description provided for @downloadEmptyNoCompletedCategory.
  ///
  /// In en, this message translates to:
  /// **'No completed {category} downloads yet'**
  String downloadEmptyNoCompletedCategory(String category);

  /// No description provided for @downloadEmptyNone.
  ///
  /// In en, this message translates to:
  /// **'No download tasks yet'**
  String get downloadEmptyNone;

  /// No description provided for @downloadTransferred.
  ///
  /// In en, this message translates to:
  /// **'Transferred {bytes}'**
  String downloadTransferred(String bytes);

  /// No description provided for @downloadStatusQueued.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get downloadStatusQueued;

  /// No description provided for @downloadStatusResolving.
  ///
  /// In en, this message translates to:
  /// **'Resolving'**
  String get downloadStatusResolving;

  /// No description provided for @downloadStatusDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get downloadStatusDownloading;

  /// No description provided for @downloadStatusVerifying.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get downloadStatusVerifying;

  /// No description provided for @downloadStatusMuxing.
  ///
  /// In en, this message translates to:
  /// **'Merging'**
  String get downloadStatusMuxing;

  /// No description provided for @downloadStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get downloadStatusPaused;

  /// No description provided for @downloadStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get downloadStatusFailed;

  /// No description provided for @downloadStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get downloadStatusCompleted;

  /// No description provided for @downloadActionPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get downloadActionPlay;

  /// No description provided for @downloadActionPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get downloadActionPause;

  /// No description provided for @downloadActionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get downloadActionRetry;

  /// No description provided for @downloadActionResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get downloadActionResume;

  /// No description provided for @downloadActionOpenFolder.
  ///
  /// In en, this message translates to:
  /// **'Open Folder'**
  String get downloadActionOpenFolder;

  /// No description provided for @downloadActionDeleteTask.
  ///
  /// In en, this message translates to:
  /// **'Delete Task'**
  String get downloadActionDeleteTask;

  /// No description provided for @downloadWarningPrefix.
  ///
  /// In en, this message translates to:
  /// **'Note: {warning}'**
  String downloadWarningPrefix(String warning);

  /// No description provided for @downloadDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Download Task'**
  String get downloadDeleteTitle;

  /// No description provided for @downloadDeleteFilesToo.
  ///
  /// In en, this message translates to:
  /// **'Also delete downloaded files'**
  String get downloadDeleteFilesToo;

  /// No description provided for @downloadSettingsAbsolutePath.
  ///
  /// In en, this message translates to:
  /// **'Enter an absolute path'**
  String get downloadSettingsAbsolutePath;

  /// No description provided for @downloadSettingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Please try again.'**
  String get downloadSettingsSaveFailed;

  /// No description provided for @downloadSettingsConcurrency.
  ///
  /// In en, this message translates to:
  /// **'Simultaneous downloads'**
  String get downloadSettingsConcurrency;

  /// No description provided for @downloadSettingsPublicLocation.
  ///
  /// In en, this message translates to:
  /// **'Public download location (changes only affect new tasks)'**
  String get downloadSettingsPublicLocation;

  /// No description provided for @downloadSettingsDefaultLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Downloads are saved by default in the offline folder of the app documents directory. Folder changes only affect tasks added afterwards.'**
  String get downloadSettingsDefaultLocationHint;

  /// No description provided for @downloadSettingsCustomDirectory.
  ///
  /// In en, this message translates to:
  /// **'Custom download folder'**
  String get downloadSettingsCustomDirectory;

  /// No description provided for @downloadSettingsCustomDirectoryHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the default folder'**
  String get downloadSettingsCustomDirectoryHint;

  /// No description provided for @downloadSettingsSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get downloadSettingsSaving;

  /// No description provided for @downloadSettingsSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get downloadSettingsSave;

  /// No description provided for @downloadLocalLabel.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get downloadLocalLabel;

  /// No description provided for @downloadSummaryCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse description'**
  String get downloadSummaryCollapse;

  /// No description provided for @downloadSummaryExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand description'**
  String get downloadSummaryExpand;

  /// No description provided for @downloadOfflineExtrasWarning.
  ///
  /// In en, this message translates to:
  /// **'Offline extras note: {warning}'**
  String downloadOfflineExtrasWarning(String warning);

  /// No description provided for @downloadUnsectioned.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get downloadUnsectioned;

  /// No description provided for @downloadBackToDownloads.
  ///
  /// In en, this message translates to:
  /// **'Back to Downloads'**
  String get downloadBackToDownloads;

  /// No description provided for @downloadAllDownloads.
  ///
  /// In en, this message translates to:
  /// **'All Downloads'**
  String get downloadAllDownloads;

  /// No description provided for @downloadGroupDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded {count}'**
  String downloadGroupDownloaded(String count);

  /// No description provided for @downloadGroupDownloadedWithTitle.
  ///
  /// In en, this message translates to:
  /// **'{title} · Downloaded {count}'**
  String downloadGroupDownloadedWithTitle(String title, String count);

  /// No description provided for @downloadNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get downloadNowPlaying;

  /// No description provided for @downloadLocalVersionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'{count} local versions'**
  String downloadLocalVersionsTooltip(int count);

  /// No description provided for @downloadVersionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} versions'**
  String downloadVersionsCount(int count);

  /// No description provided for @downloadLocalFileUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The local file is unavailable'**
  String get downloadLocalFileUnavailable;

  /// No description provided for @downloadOpeningLocal.
  ///
  /// In en, this message translates to:
  /// **'Opening the local file…'**
  String get downloadOpeningLocal;

  /// No description provided for @downloadOfflineUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This offline download is no longer available. It may have been deleted or the account switched.'**
  String get downloadOfflineUnavailable;

  /// No description provided for @downloadInfoCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse offline info'**
  String get downloadInfoCollapse;

  /// No description provided for @downloadInfoExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand offline info'**
  String get downloadInfoExpand;

  /// No description provided for @inboxErrWriteUncertainRetry.
  ///
  /// In en, this message translates to:
  /// **'The result of the action hasn\'t been confirmed. Refresh to check before deciding whether to retry.'**
  String get inboxErrWriteUncertainRetry;

  /// No description provided for @inboxErrWriteIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The action didn\'t complete. Refresh to check, then try again.'**
  String get inboxErrWriteIncomplete;

  /// No description provided for @inboxErrCenterLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load message features. Please try again.'**
  String get inboxErrCenterLoadFailed;

  /// No description provided for @inboxSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get inboxSettingsSaved;

  /// No description provided for @inboxWordInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a unique blocked word of up to {length} characters; at most {limit} words are allowed'**
  String inboxWordInvalid(int length, int limit);

  /// No description provided for @inboxWordAdded.
  ///
  /// In en, this message translates to:
  /// **'Blocked word added'**
  String get inboxWordAdded;

  /// No description provided for @inboxWordRemoved.
  ///
  /// In en, this message translates to:
  /// **'Blocked word deleted'**
  String get inboxWordRemoved;

  /// No description provided for @inboxBlacklistRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from the blocklist'**
  String get inboxBlacklistRemoved;

  /// No description provided for @inboxContentPushSaved.
  ///
  /// In en, this message translates to:
  /// **'Content push settings saved'**
  String get inboxContentPushSaved;

  /// No description provided for @inboxBlacklistAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to the blocklist'**
  String get inboxBlacklistAdded;

  /// No description provided for @inboxReportSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Report submitted'**
  String get inboxReportSubmitted;

  /// No description provided for @inboxMarkReadAll.
  ///
  /// In en, this message translates to:
  /// **'Marked {count} loaded private conversations as read'**
  String inboxMarkReadAll(int count);

  /// No description provided for @inboxMarkReadPartialUncertain.
  ///
  /// In en, this message translates to:
  /// **'Confirmed {acknowledged}/{requested} conversations as read and stopped further actions. The result of the last action hasn\'t been confirmed; refresh to check.'**
  String inboxMarkReadPartialUncertain(int acknowledged, int requested);

  /// No description provided for @inboxMarkReadPartial.
  ///
  /// In en, this message translates to:
  /// **'Confirmed {acknowledged}/{requested} conversations as read and stopped further actions. Refresh to check before continuing.'**
  String inboxMarkReadPartial(int acknowledged, int requested);

  /// No description provided for @inboxClearAll.
  ///
  /// In en, this message translates to:
  /// **'Removed {count} confirmed conversations'**
  String inboxClearAll(int count);

  /// No description provided for @inboxClearPartialUncertain.
  ///
  /// In en, this message translates to:
  /// **'Confirmed removal of {removed}/{requested} conversations and stopped further actions. The result of the last action hasn\'t been confirmed; refresh to check.'**
  String inboxClearPartialUncertain(int removed, int requested);

  /// No description provided for @inboxClearPartial.
  ///
  /// In en, this message translates to:
  /// **'Confirmed removal of {removed}/{requested} conversations and stopped further actions. Refresh to check before continuing.'**
  String inboxClearPartial(int removed, int requested);

  /// No description provided for @inboxErrLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load messages. Please try again.'**
  String get inboxErrLoadFailed;

  /// No description provided for @inboxErrWriteIncompleteRetry.
  ///
  /// In en, this message translates to:
  /// **'The action didn\'t complete. Refresh to check before trying again.'**
  String get inboxErrWriteIncompleteRetry;

  /// No description provided for @inboxUserFallback.
  ///
  /// In en, this message translates to:
  /// **'User {id}'**
  String inboxUserFallback(String id);

  /// No description provided for @inboxEmotesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No emotes available'**
  String get inboxEmotesEmpty;

  /// No description provided for @inboxMessageLengthInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a message of 1–1000 characters'**
  String get inboxMessageLengthInvalid;

  /// No description provided for @inboxConversationRemoved.
  ///
  /// In en, this message translates to:
  /// **'Conversation removed'**
  String get inboxConversationRemoved;

  /// No description provided for @inboxConversationPinned.
  ///
  /// In en, this message translates to:
  /// **'Conversation pinned'**
  String get inboxConversationPinned;

  /// No description provided for @inboxConversationUnpinned.
  ///
  /// In en, this message translates to:
  /// **'Unpinned'**
  String get inboxConversationUnpinned;

  /// No description provided for @inboxMuteOn.
  ///
  /// In en, this message translates to:
  /// **'Do Not Disturb turned on'**
  String get inboxMuteOn;

  /// No description provided for @inboxMuteOff.
  ///
  /// In en, this message translates to:
  /// **'Do Not Disturb turned off'**
  String get inboxMuteOff;

  /// No description provided for @inboxSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get inboxSent;

  /// No description provided for @inboxMarkedRead.
  ///
  /// In en, this message translates to:
  /// **'Marked as read'**
  String get inboxMarkedRead;

  /// No description provided for @inboxErrLoginToManage.
  ///
  /// In en, this message translates to:
  /// **'Log in to manage messages'**
  String get inboxErrLoginToManage;

  /// No description provided for @inboxErrChatSettingsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Chat settings aren\'t supported for this conversation'**
  String get inboxErrChatSettingsUnsupported;

  /// No description provided for @inboxErrLoginToView.
  ///
  /// In en, this message translates to:
  /// **'Log in to view your messages'**
  String get inboxErrLoginToView;

  /// No description provided for @inboxErrMessageInaccessible.
  ///
  /// In en, this message translates to:
  /// **'This message is inaccessible, or the account can\'t perform this action right now'**
  String get inboxErrMessageInaccessible;

  /// No description provided for @inboxErrSendUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Sending isn\'t supported for this conversation'**
  String get inboxErrSendUnsupported;

  /// No description provided for @inboxErrManageUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Managing isn\'t supported for this conversation'**
  String get inboxErrManageUnsupported;

  /// No description provided for @inboxComposerImageReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the image. Please choose it again.'**
  String get inboxComposerImageReadFailed;

  /// No description provided for @inboxComposerTooLong.
  ///
  /// In en, this message translates to:
  /// **'Private messages can be at most 1000 characters'**
  String get inboxComposerTooLong;

  /// No description provided for @inboxEmotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Message Emotes'**
  String get inboxEmotesTitle;

  /// No description provided for @inboxPickImageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Choose an image to send'**
  String get inboxPickImageTooltip;

  /// No description provided for @inboxImageSendSeparately.
  ///
  /// In en, this message translates to:
  /// **'The image will be sent separately'**
  String get inboxImageSendSeparately;

  /// No description provided for @inboxImageRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove Image'**
  String get inboxImageRemove;

  /// No description provided for @inboxImageSend.
  ///
  /// In en, this message translates to:
  /// **'Send Image'**
  String get inboxImageSend;

  /// No description provided for @inboxComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Type a private message'**
  String get inboxComposerHint;

  /// No description provided for @inboxSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get inboxSending;

  /// No description provided for @inboxSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get inboxSend;

  /// No description provided for @inboxImageNoPreview.
  ///
  /// In en, this message translates to:
  /// **'No preview'**
  String get inboxImageNoPreview;

  /// No description provided for @inboxEmotesDialogEmpty.
  ///
  /// In en, this message translates to:
  /// **'No message emotes available'**
  String get inboxEmotesDialogEmpty;

  /// No description provided for @inboxVoiceMessage.
  ///
  /// In en, this message translates to:
  /// **'Voice message'**
  String get inboxVoiceMessage;

  /// No description provided for @inboxVoiceSeconds.
  ///
  /// In en, this message translates to:
  /// **'Voice {seconds} s'**
  String inboxVoiceSeconds(int seconds);

  /// No description provided for @inboxViewPrivateImage.
  ///
  /// In en, this message translates to:
  /// **'View private message image'**
  String get inboxViewPrivateImage;

  /// No description provided for @inboxViewMessageImage.
  ///
  /// In en, this message translates to:
  /// **'View message image'**
  String get inboxViewMessageImage;

  /// No description provided for @inboxViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get inboxViewDetails;

  /// No description provided for @inboxViewSharedContent.
  ///
  /// In en, this message translates to:
  /// **'View Shared Content'**
  String get inboxViewSharedContent;

  /// No description provided for @inboxViewContent.
  ///
  /// In en, this message translates to:
  /// **'View Content'**
  String get inboxViewContent;

  /// No description provided for @inboxImageLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'The image can\'t be loaded right now'**
  String get inboxImageLoadFailed;

  /// No description provided for @inboxReplyTo.
  ///
  /// In en, this message translates to:
  /// **'Reply to @{author}'**
  String inboxReplyTo(String author);

  /// No description provided for @inboxReplyClose.
  ///
  /// In en, this message translates to:
  /// **'Close reply'**
  String get inboxReplyClose;

  /// No description provided for @inboxReplyViewOriginal.
  ///
  /// In en, this message translates to:
  /// **'View Original Video or Content'**
  String get inboxReplyViewOriginal;

  /// No description provided for @inboxSectionPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private Messages'**
  String get inboxSectionPrivate;

  /// No description provided for @inboxSectionReplies.
  ///
  /// In en, this message translates to:
  /// **'Replies to Me'**
  String get inboxSectionReplies;

  /// No description provided for @inboxSectionMentions.
  ///
  /// In en, this message translates to:
  /// **'@Me'**
  String get inboxSectionMentions;

  /// No description provided for @inboxSectionLikes.
  ///
  /// In en, this message translates to:
  /// **'Likes Received'**
  String get inboxSectionLikes;

  /// No description provided for @inboxSectionSystem.
  ///
  /// In en, this message translates to:
  /// **'System Notifications'**
  String get inboxSectionSystem;

  /// No description provided for @inboxSettingNotification.
  ///
  /// In en, this message translates to:
  /// **'Message notifications'**
  String get inboxSettingNotification;

  /// No description provided for @inboxSettingReceiveUnfollowed.
  ///
  /// In en, this message translates to:
  /// **'Receive messages from people I don\'t follow'**
  String get inboxSettingReceiveUnfollowed;

  /// No description provided for @inboxSettingFoldUnfollowed.
  ///
  /// In en, this message translates to:
  /// **'Fold messages from people I don\'t follow'**
  String get inboxSettingFoldUnfollowed;

  /// No description provided for @inboxSettingReply.
  ///
  /// In en, this message translates to:
  /// **'Reply notifications'**
  String get inboxSettingReply;

  /// No description provided for @inboxSettingMention.
  ///
  /// In en, this message translates to:
  /// **'@Me notifications'**
  String get inboxSettingMention;

  /// No description provided for @inboxSettingLike.
  ///
  /// In en, this message translates to:
  /// **'Like notifications'**
  String get inboxSettingLike;

  /// No description provided for @inboxSettingSmartIntercept.
  ///
  /// In en, this message translates to:
  /// **'Smart private message filtering'**
  String get inboxSettingSmartIntercept;

  /// No description provided for @inboxOptionOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get inboxOptionOn;

  /// No description provided for @inboxOptionOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get inboxOptionOff;

  /// No description provided for @inboxOptionEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get inboxOptionEveryone;

  /// No description provided for @inboxOptionFollowing.
  ///
  /// In en, this message translates to:
  /// **'People I follow'**
  String get inboxOptionFollowing;

  /// No description provided for @inboxOptionNone.
  ///
  /// In en, this message translates to:
  /// **'Don\'t receive'**
  String get inboxOptionNone;

  /// No description provided for @inboxPeopleFans.
  ///
  /// In en, this message translates to:
  /// **'New Followers'**
  String get inboxPeopleFans;

  /// No description provided for @inboxReadAllTooltip.
  ///
  /// In en, this message translates to:
  /// **'Mark loaded private messages as read'**
  String get inboxReadAllTooltip;

  /// No description provided for @inboxReadAllNone.
  ///
  /// In en, this message translates to:
  /// **'No unread conversations to confirm among the loaded private messages'**
  String get inboxReadAllNone;

  /// No description provided for @inboxReadAllConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark loaded private messages as read?'**
  String get inboxReadAllConfirmTitle;

  /// No description provided for @inboxReadAllConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This confirms the last known message of {count} loaded conversations. New messages that haven\'t loaded and other message categories aren\'t included.'**
  String inboxReadAllConfirmBody(int count);

  /// No description provided for @inboxMoreTooltip.
  ///
  /// In en, this message translates to:
  /// **'More message actions'**
  String get inboxMoreTooltip;

  /// No description provided for @inboxMenuSettings.
  ///
  /// In en, this message translates to:
  /// **'Message Settings'**
  String get inboxMenuSettings;

  /// No description provided for @inboxMenuContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get inboxMenuContacts;

  /// No description provided for @inboxMenuUpAssistant.
  ///
  /// In en, this message translates to:
  /// **'Uploader Assistant'**
  String get inboxMenuUpAssistant;

  /// No description provided for @inboxMenuFanGroups.
  ///
  /// In en, this message translates to:
  /// **'Fan Group Assistant'**
  String get inboxMenuFanGroups;

  /// No description provided for @inboxMenuReload.
  ///
  /// In en, this message translates to:
  /// **'Reload Messages'**
  String get inboxMenuReload;

  /// No description provided for @inboxMenuClear.
  ///
  /// In en, this message translates to:
  /// **'Clear Loaded Private Conversations'**
  String get inboxMenuClear;

  /// No description provided for @inboxClearNone.
  ///
  /// In en, this message translates to:
  /// **'Load the conversations to remove in the private message list first'**
  String get inboxClearNone;

  /// No description provided for @inboxClearConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear loaded private conversations?'**
  String get inboxClearConfirmTitle;

  /// No description provided for @inboxClearConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This removes {count} loaded one-on-one conversations. Messages already sent aren\'t recalled, and conversations that haven\'t loaded aren\'t affected.'**
  String inboxClearConfirmBody(int count);

  /// No description provided for @inboxChatSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Chat Settings'**
  String get inboxChatSettingsTitle;

  /// No description provided for @inboxClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get inboxClose;

  /// No description provided for @inboxBlacklist.
  ///
  /// In en, this message translates to:
  /// **'Blocklist'**
  String get inboxBlacklist;

  /// No description provided for @inboxBlockedWords.
  ///
  /// In en, this message translates to:
  /// **'Blocked Words'**
  String get inboxBlockedWords;

  /// No description provided for @inboxBlockedWordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Private Message Blocked Words'**
  String get inboxBlockedWordsTitle;

  /// No description provided for @inboxBlockedWordAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a blocked word'**
  String get inboxBlockedWordAdd;

  /// No description provided for @inboxAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get inboxAdd;

  /// No description provided for @inboxBlockedWordDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete blocked word'**
  String get inboxBlockedWordDelete;

  /// No description provided for @inboxPeopleEmpty.
  ///
  /// In en, this message translates to:
  /// **'No records yet'**
  String get inboxPeopleEmpty;

  /// No description provided for @inboxUnblockConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from the blocklist?'**
  String get inboxUnblockConfirmTitle;

  /// No description provided for @inboxUnblockConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This user will be able to contact you according to your message settings.'**
  String get inboxUnblockConfirmBody;

  /// No description provided for @inboxUnblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get inboxUnblock;

  /// No description provided for @inboxSendMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get inboxSendMessage;

  /// No description provided for @inboxLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load More'**
  String get inboxLoadMore;

  /// No description provided for @inboxAssistantsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conversations available for this account'**
  String get inboxAssistantsEmpty;

  /// No description provided for @inboxReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get inboxReload;

  /// No description provided for @inboxChatPin.
  ///
  /// In en, this message translates to:
  /// **'Pin Conversation'**
  String get inboxChatPin;

  /// No description provided for @inboxChatMute.
  ///
  /// In en, this message translates to:
  /// **'Do Not Disturb'**
  String get inboxChatMute;

  /// No description provided for @inboxChatContentPush.
  ///
  /// In en, this message translates to:
  /// **'Receive content pushes'**
  String get inboxChatContentPush;

  /// No description provided for @inboxChatBlock.
  ///
  /// In en, this message translates to:
  /// **'Add to Blocklist'**
  String get inboxChatBlock;

  /// No description provided for @inboxBlockConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to the blocklist?'**
  String get inboxBlockConfirmTitle;

  /// No description provided for @inboxBlockConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This unfollows the user and removes collection subscriptions, and restricts the user from interacting with you or viewing your space.'**
  String get inboxBlockConfirmBody;

  /// No description provided for @inboxChatMarkRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as Read'**
  String get inboxChatMarkRead;

  /// No description provided for @inboxChatReload.
  ///
  /// In en, this message translates to:
  /// **'Reload Conversation'**
  String get inboxChatReload;

  /// No description provided for @inboxChatReport.
  ///
  /// In en, this message translates to:
  /// **'Report Conversation'**
  String get inboxChatReport;

  /// No description provided for @inboxChatRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove This Conversation'**
  String get inboxChatRemove;

  /// No description provided for @inboxChatRemoveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Removes it from the list; sent messages aren\'t recalled'**
  String get inboxChatRemoveSubtitle;

  /// No description provided for @inboxChatRemoveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove this conversation?'**
  String get inboxChatRemoveConfirmTitle;

  /// No description provided for @inboxChatRemoveConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Messages already sent aren\'t recalled.'**
  String get inboxChatRemoveConfirmBody;

  /// No description provided for @inboxReportReasonPorn.
  ///
  /// In en, this message translates to:
  /// **'Pornographic or vulgar'**
  String get inboxReportReasonPorn;

  /// No description provided for @inboxReportReasonPolitical.
  ///
  /// In en, this message translates to:
  /// **'Politically sensitive'**
  String get inboxReportReasonPolitical;

  /// No description provided for @inboxReportReasonIllegal.
  ///
  /// In en, this message translates to:
  /// **'Illegal or harmful'**
  String get inboxReportReasonIllegal;

  /// No description provided for @inboxReportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Ads or harassment'**
  String get inboxReportReasonSpam;

  /// No description provided for @inboxReportReasonAbuse.
  ///
  /// In en, this message translates to:
  /// **'Personal attacks'**
  String get inboxReportReasonAbuse;

  /// No description provided for @inboxReportReasonFraud.
  ///
  /// In en, this message translates to:
  /// **'Fraud'**
  String get inboxReportReasonFraud;

  /// No description provided for @inboxReportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get inboxReportReasonOther;

  /// No description provided for @inboxReportDetails.
  ///
  /// In en, this message translates to:
  /// **'Additional details'**
  String get inboxReportDetails;

  /// No description provided for @inboxReportOtherRequired.
  ///
  /// In en, this message translates to:
  /// **'Add details when choosing Other'**
  String get inboxReportOtherRequired;

  /// No description provided for @inboxReportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get inboxReportSubmit;

  /// No description provided for @inboxRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get inboxRetry;

  /// No description provided for @inboxConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get inboxConfirm;

  /// No description provided for @inboxMyMessages.
  ///
  /// In en, this message translates to:
  /// **'My Messages'**
  String get inboxMyMessages;

  /// No description provided for @inboxLogin.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get inboxLogin;

  /// No description provided for @inboxSelectConversation.
  ///
  /// In en, this message translates to:
  /// **'Select a conversation to view messages'**
  String get inboxSelectConversation;

  /// No description provided for @inboxTabReplies.
  ///
  /// In en, this message translates to:
  /// **'Replies'**
  String get inboxTabReplies;

  /// No description provided for @inboxTabMentions.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get inboxTabMentions;

  /// No description provided for @inboxTabMentionsShort.
  ///
  /// In en, this message translates to:
  /// **'@Me'**
  String get inboxTabMentionsShort;

  /// No description provided for @inboxBackToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to messages home'**
  String get inboxBackToHome;

  /// No description provided for @inboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get inboxEmpty;

  /// No description provided for @inboxNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches among the loaded conversations'**
  String get inboxNoMatches;

  /// No description provided for @inboxSearchClose.
  ///
  /// In en, this message translates to:
  /// **'Close conversation search'**
  String get inboxSearchClose;

  /// No description provided for @inboxSearch.
  ///
  /// In en, this message translates to:
  /// **'Search conversations'**
  String get inboxSearch;

  /// No description provided for @inboxUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get inboxUnread;

  /// No description provided for @inboxSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search loaded conversations'**
  String get inboxSearchHint;

  /// No description provided for @inboxConvPin.
  ///
  /// In en, this message translates to:
  /// **'Pin Conversation'**
  String get inboxConvPin;

  /// No description provided for @inboxConvUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get inboxConvUnpin;

  /// No description provided for @inboxConvMute.
  ///
  /// In en, this message translates to:
  /// **'Do Not Disturb'**
  String get inboxConvMute;

  /// No description provided for @inboxConvUnmute.
  ///
  /// In en, this message translates to:
  /// **'Turn off Do Not Disturb'**
  String get inboxConvUnmute;

  /// No description provided for @inboxConvRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove Conversation'**
  String get inboxConvRemove;

  /// No description provided for @inboxConvRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove conversation?'**
  String get inboxConvRemoveTitle;

  /// No description provided for @inboxConvRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'This removes “{title}” from the conversation list. Messages already sent aren\'t recalled.'**
  String inboxConvRemoveBody(String title);

  /// No description provided for @inboxConvRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get inboxConvRemoveConfirm;

  /// No description provided for @inboxConvPinnedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get inboxConvPinnedTooltip;

  /// No description provided for @inboxConvMutedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Do Not Disturb'**
  String get inboxConvMutedTooltip;

  /// No description provided for @inboxConvManage.
  ///
  /// In en, this message translates to:
  /// **'Manage conversation'**
  String get inboxConvManage;

  /// No description provided for @inboxNotificationReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get inboxNotificationReply;

  /// No description provided for @inboxViewOriginal.
  ///
  /// In en, this message translates to:
  /// **'View Original'**
  String get inboxViewOriginal;

  /// No description provided for @inboxEndSystem.
  ///
  /// In en, this message translates to:
  /// **'Showing the latest 20 system notifications. Open the official messages page for more'**
  String get inboxEndSystem;

  /// No description provided for @inboxEndLoaded500.
  ///
  /// In en, this message translates to:
  /// **'500 messages loaded'**
  String get inboxEndLoaded500;

  /// No description provided for @inboxEndNoMore.
  ///
  /// In en, this message translates to:
  /// **'No more messages'**
  String get inboxEndNoMore;

  /// No description provided for @inboxBackToList.
  ///
  /// In en, this message translates to:
  /// **'Back to conversation list'**
  String get inboxBackToList;

  /// No description provided for @inboxViewOnly.
  ///
  /// In en, this message translates to:
  /// **'This conversation is view-only'**
  String get inboxViewOnly;

  /// No description provided for @inboxThreadEmpty.
  ///
  /// In en, this message translates to:
  /// **'No messages in this conversation'**
  String get inboxThreadEmpty;

  /// No description provided for @inboxMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get inboxMe;

  /// No description provided for @inboxLoadEarlier.
  ///
  /// In en, this message translates to:
  /// **'Load earlier messages'**
  String get inboxLoadEarlier;

  /// No description provided for @inboxEndNoEarlier.
  ///
  /// In en, this message translates to:
  /// **'No earlier messages'**
  String get inboxEndNoEarlier;

  /// No description provided for @searchHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Search History'**
  String get searchHistoryTitle;

  /// No description provided for @searchHistoryClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get searchHistoryClear;

  /// No description provided for @searchHistoryRecord.
  ///
  /// In en, this message translates to:
  /// **'Save search history'**
  String get searchHistoryRecord;

  /// No description provided for @searchHistoryDisabledNote.
  ///
  /// In en, this message translates to:
  /// **'History is off. New searches won\'t be saved.'**
  String get searchHistoryDisabledNote;

  /// No description provided for @searchHistorySettingFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the search history setting. Please try again.'**
  String get searchHistorySettingFailed;

  /// No description provided for @searchHistoryAccessFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read or write search history. Please try again later.'**
  String get searchHistoryAccessFailed;

  /// No description provided for @searchHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No search history'**
  String get searchHistoryEmpty;

  /// No description provided for @searchHistoryDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete history entry: {query}'**
  String searchHistoryDelete(String query);

  /// No description provided for @searchCollapse.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get searchCollapse;

  /// No description provided for @searchExpandMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get searchExpandMore;

  /// No description provided for @searchTrendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get searchTrendingTitle;

  /// No description provided for @searchTrendingFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load trending searches'**
  String get searchTrendingFailed;

  /// No description provided for @searchTrendingEmpty.
  ///
  /// In en, this message translates to:
  /// **'No trending searches'**
  String get searchTrendingEmpty;

  /// No description provided for @searchRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get searchRetry;

  /// No description provided for @searchSuggestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get searchSuggestionsTitle;

  /// No description provided for @searchSuggestionsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load suggestions'**
  String get searchSuggestionsFailed;

  /// No description provided for @searchSuggestionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No suggestions. You can search directly.'**
  String get searchSuggestionsEmpty;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search videos, uploaders, anime'**
  String get searchHint;

  /// No description provided for @searchClearInput.
  ///
  /// In en, this message translates to:
  /// **'Clear input'**
  String get searchClearInput;

  /// No description provided for @searchAction.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchAction;

  /// No description provided for @searchSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get searchSortTitle;

  /// No description provided for @searchSortClose.
  ///
  /// In en, this message translates to:
  /// **'Close sorting'**
  String get searchSortClose;

  /// No description provided for @searchFilterButton.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get searchFilterButton;

  /// No description provided for @searchFilterRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove filter: {label}'**
  String searchFilterRemove(String label);

  /// No description provided for @searchDatePickHelp.
  ///
  /// In en, this message translates to:
  /// **'Select publication date'**
  String get searchDatePickHelp;

  /// No description provided for @searchDateConfirm.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get searchDateConfirm;

  /// No description provided for @searchFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Search Filters'**
  String get searchFilterTitle;

  /// No description provided for @searchFilterClose.
  ///
  /// In en, this message translates to:
  /// **'Close filters'**
  String get searchFilterClose;

  /// No description provided for @searchFilterGroupSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get searchFilterGroupSort;

  /// No description provided for @searchFilterGroupDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get searchFilterGroupDuration;

  /// No description provided for @searchFilterGroupPublished.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get searchFilterGroupPublished;

  /// No description provided for @searchFilterGroupVideoZone.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get searchFilterGroupVideoZone;

  /// No description provided for @searchFilterGroupArticleZone.
  ///
  /// In en, this message translates to:
  /// **'Article Category'**
  String get searchFilterGroupArticleZone;

  /// No description provided for @searchFilterGroupUserType.
  ///
  /// In en, this message translates to:
  /// **'User Type'**
  String get searchFilterGroupUserType;

  /// No description provided for @searchFilterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get searchFilterReset;

  /// No description provided for @searchFilterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get searchFilterApply;

  /// No description provided for @searchSeeMore.
  ///
  /// In en, this message translates to:
  /// **'See more {category} ›'**
  String searchSeeMore(String category);

  /// No description provided for @searchEnterProfile.
  ///
  /// In en, this message translates to:
  /// **'Open profile ›'**
  String get searchEnterProfile;

  /// No description provided for @searchUserStats.
  ///
  /// In en, this message translates to:
  /// **'Followers: {fans}  ·  Videos: {videos}'**
  String searchUserStats(String fans, String videos);

  /// No description provided for @searchSeeAllUploads.
  ///
  /// In en, this message translates to:
  /// **'See all their videos ›'**
  String get searchSeeAllUploads;

  /// No description provided for @searchScore.
  ///
  /// In en, this message translates to:
  /// **'{score} pts'**
  String searchScore(String score);

  /// No description provided for @searchArticleStats.
  ///
  /// In en, this message translates to:
  /// **'{views} reads · {likes} likes · {replies} comments'**
  String searchArticleStats(String views, String likes, String replies);

  /// No description provided for @searchReadArticle.
  ///
  /// In en, this message translates to:
  /// **'Read Article'**
  String get searchReadArticle;

  /// No description provided for @searchRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh search results'**
  String get searchRefreshTooltip;

  /// No description provided for @searchPromptEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a keyword to start searching'**
  String get searchPromptEmpty;

  /// No description provided for @searchFailed.
  ///
  /// In en, this message translates to:
  /// **'Search failed. Please try again.'**
  String get searchFailed;

  /// No description provided for @searchNoResultsAll.
  ///
  /// In en, this message translates to:
  /// **'No related content found. Try other keywords or filters.'**
  String get searchNoResultsAll;

  /// No description provided for @searchNoResultsCategory.
  ///
  /// In en, this message translates to:
  /// **'No related {category} found. Try other keywords or filters.'**
  String searchNoResultsCategory(String category);

  /// No description provided for @searchNextPageFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the next page'**
  String get searchNextPageFailed;

  /// No description provided for @searchLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get searchLoadMore;

  /// No description provided for @searchEndReached.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the end'**
  String get searchEndReached;

  /// No description provided for @searchCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get searchCategoryAll;

  /// No description provided for @searchCategoryVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get searchCategoryVideo;

  /// No description provided for @searchCategoryAnime.
  ///
  /// In en, this message translates to:
  /// **'Anime'**
  String get searchCategoryAnime;

  /// No description provided for @searchCategoryFilm.
  ///
  /// In en, this message translates to:
  /// **'Film & TV'**
  String get searchCategoryFilm;

  /// No description provided for @searchCategoryLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get searchCategoryLive;

  /// No description provided for @searchCategoryArticle.
  ///
  /// In en, this message translates to:
  /// **'Articles'**
  String get searchCategoryArticle;

  /// No description provided for @searchCategoryUser.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get searchCategoryUser;

  /// No description provided for @searchOrderRelevance.
  ///
  /// In en, this message translates to:
  /// **'Best Match'**
  String get searchOrderRelevance;

  /// No description provided for @searchOrderViews.
  ///
  /// In en, this message translates to:
  /// **'Most Views'**
  String get searchOrderViews;

  /// No description provided for @searchOrderLatest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get searchOrderLatest;

  /// No description provided for @searchOrderDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Most Danmaku'**
  String get searchOrderDanmaku;

  /// No description provided for @searchOrderFavorites.
  ///
  /// In en, this message translates to:
  /// **'Most Favorites'**
  String get searchOrderFavorites;

  /// No description provided for @searchOrderReads.
  ///
  /// In en, this message translates to:
  /// **'Most Reads'**
  String get searchOrderReads;

  /// No description provided for @searchOrderLikes.
  ///
  /// In en, this message translates to:
  /// **'Most Likes'**
  String get searchOrderLikes;

  /// No description provided for @searchOrderComments.
  ///
  /// In en, this message translates to:
  /// **'Most Comments'**
  String get searchOrderComments;

  /// No description provided for @searchOrderFansDescending.
  ///
  /// In en, this message translates to:
  /// **'Followers: High to Low'**
  String get searchOrderFansDescending;

  /// No description provided for @searchOrderFansAscending.
  ///
  /// In en, this message translates to:
  /// **'Followers: Low to High'**
  String get searchOrderFansAscending;

  /// No description provided for @searchOrderLevelDescending.
  ///
  /// In en, this message translates to:
  /// **'Level: High to Low'**
  String get searchOrderLevelDescending;

  /// No description provided for @searchOrderLevelAscending.
  ///
  /// In en, this message translates to:
  /// **'Level: Low to High'**
  String get searchOrderLevelAscending;

  /// No description provided for @searchDurationAny.
  ///
  /// In en, this message translates to:
  /// **'Any Length'**
  String get searchDurationAny;

  /// No description provided for @searchDurationUnderTen.
  ///
  /// In en, this message translates to:
  /// **'Under 10 min'**
  String get searchDurationUnderTen;

  /// No description provided for @searchDurationTenToThirty.
  ///
  /// In en, this message translates to:
  /// **'10–30 min'**
  String get searchDurationTenToThirty;

  /// No description provided for @searchDurationThirtyToSixty.
  ///
  /// In en, this message translates to:
  /// **'30–60 min'**
  String get searchDurationThirtyToSixty;

  /// No description provided for @searchDurationOverSixty.
  ///
  /// In en, this message translates to:
  /// **'Over 60 min'**
  String get searchDurationOverSixty;

  /// No description provided for @searchUserTypeAny.
  ///
  /// In en, this message translates to:
  /// **'All Users'**
  String get searchUserTypeAny;

  /// No description provided for @searchUserTypeUploader.
  ///
  /// In en, this message translates to:
  /// **'Uploaders'**
  String get searchUserTypeUploader;

  /// No description provided for @searchUserTypeOrdinary.
  ///
  /// In en, this message translates to:
  /// **'Regular Users'**
  String get searchUserTypeOrdinary;

  /// No description provided for @searchUserTypeVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified Users'**
  String get searchUserTypeVerified;

  /// No description provided for @searchZoneAny.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get searchZoneAny;

  /// No description provided for @searchZoneAnimation.
  ///
  /// In en, this message translates to:
  /// **'Animation'**
  String get searchZoneAnimation;

  /// No description provided for @searchZoneAnime.
  ///
  /// In en, this message translates to:
  /// **'Anime'**
  String get searchZoneAnime;

  /// No description provided for @searchZoneChineseAnimation.
  ///
  /// In en, this message translates to:
  /// **'Chinese Animation'**
  String get searchZoneChineseAnimation;

  /// No description provided for @searchZoneMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get searchZoneMusic;

  /// No description provided for @searchZoneDance.
  ///
  /// In en, this message translates to:
  /// **'Dance'**
  String get searchZoneDance;

  /// No description provided for @searchZoneGaming.
  ///
  /// In en, this message translates to:
  /// **'Gaming'**
  String get searchZoneGaming;

  /// No description provided for @searchZoneKnowledge.
  ///
  /// In en, this message translates to:
  /// **'Knowledge'**
  String get searchZoneKnowledge;

  /// No description provided for @searchZoneTechnology.
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get searchZoneTechnology;

  /// No description provided for @searchZoneSports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get searchZoneSports;

  /// No description provided for @searchZoneCars.
  ///
  /// In en, this message translates to:
  /// **'Cars'**
  String get searchZoneCars;

  /// No description provided for @searchZoneLife.
  ///
  /// In en, this message translates to:
  /// **'Life'**
  String get searchZoneLife;

  /// No description provided for @searchZoneFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get searchZoneFood;

  /// No description provided for @searchZoneAnimals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get searchZoneAnimals;

  /// No description provided for @searchZoneRemix.
  ///
  /// In en, this message translates to:
  /// **'Remix'**
  String get searchZoneRemix;

  /// No description provided for @searchZoneFashion.
  ///
  /// In en, this message translates to:
  /// **'Fashion'**
  String get searchZoneFashion;

  /// No description provided for @searchZoneNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get searchZoneNews;

  /// No description provided for @searchZoneEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get searchZoneEntertainment;

  /// No description provided for @searchZoneFilmAndTv.
  ///
  /// In en, this message translates to:
  /// **'Film & TV'**
  String get searchZoneFilmAndTv;

  /// No description provided for @searchZoneDocumentary.
  ///
  /// In en, this message translates to:
  /// **'Documentary'**
  String get searchZoneDocumentary;

  /// No description provided for @searchZoneMovies.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get searchZoneMovies;

  /// No description provided for @searchZoneTelevision.
  ///
  /// In en, this message translates to:
  /// **'TV Shows'**
  String get searchZoneTelevision;

  /// No description provided for @searchZoneInterests.
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get searchZoneInterests;

  /// No description provided for @searchZoneLightNovels.
  ///
  /// In en, this message translates to:
  /// **'Light Novels'**
  String get searchZoneLightNovels;

  /// No description provided for @searchZoneNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get searchZoneNotes;

  /// No description provided for @searchPeriodAny.
  ///
  /// In en, this message translates to:
  /// **'Any Time'**
  String get searchPeriodAny;

  /// No description provided for @searchPeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Past Day'**
  String get searchPeriodDay;

  /// No description provided for @searchPeriodWeek.
  ///
  /// In en, this message translates to:
  /// **'Past Week'**
  String get searchPeriodWeek;

  /// No description provided for @searchPeriodHalfYear.
  ///
  /// In en, this message translates to:
  /// **'Past 6 Months'**
  String get searchPeriodHalfYear;

  /// No description provided for @searchPeriodCustomRange.
  ///
  /// In en, this message translates to:
  /// **'Custom Dates'**
  String get searchPeriodCustomRange;

  /// No description provided for @imageViewerSessionChanged.
  ///
  /// In en, this message translates to:
  /// **'The account session changed. Please reload the image.'**
  String get imageViewerSessionChanged;

  /// No description provided for @imageViewerOriginalUnknown.
  ///
  /// In en, this message translates to:
  /// **'The original size is unknown or exceeds the automatic loading limit. Please view it manually.'**
  String get imageViewerOriginalUnknown;

  /// No description provided for @imageViewerLoadCancelled.
  ///
  /// In en, this message translates to:
  /// **'Image loading was cancelled'**
  String get imageViewerLoadCancelled;

  /// No description provided for @imageViewerOriginalTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The original image exceeds the safe loading limit (32 MiB / about 67.11 megapixels). Please view it on the official page.'**
  String get imageViewerOriginalTooLarge;

  /// No description provided for @imageViewerPreviewTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The preview image exceeds the safe loading limit (32 MiB / about 67.11 megapixels). Please view it on the official page.'**
  String get imageViewerPreviewTooLarge;

  /// No description provided for @imageViewerOriginalTimeout.
  ///
  /// In en, this message translates to:
  /// **'Loading the original image timed out. Please try again.'**
  String get imageViewerOriginalTimeout;

  /// No description provided for @imageViewerPreviewTimeout.
  ///
  /// In en, this message translates to:
  /// **'Loading the preview image timed out. Please try again.'**
  String get imageViewerPreviewTimeout;

  /// No description provided for @imageViewerOriginalDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download the original image. Please try again.'**
  String get imageViewerOriginalDownloadFailed;

  /// No description provided for @imageViewerPreviewDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download the preview image. Please try again.'**
  String get imageViewerPreviewDownloadFailed;

  /// No description provided for @imageViewerOriginalUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the original image. Please try again.'**
  String get imageViewerOriginalUnreadable;

  /// No description provided for @imageViewerPreviewUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the preview image. Please try again.'**
  String get imageViewerPreviewUnreadable;

  /// No description provided for @imageViewerSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}'**
  String imageViewerSaved(String path);

  /// No description provided for @imageViewerCopied.
  ///
  /// In en, this message translates to:
  /// **'Image copied to clipboard'**
  String get imageViewerCopied;

  /// No description provided for @imageViewerSaveTimeout.
  ///
  /// In en, this message translates to:
  /// **'Saving timed out. Check your system pictures folder first.'**
  String get imageViewerSaveTimeout;

  /// No description provided for @imageViewerCopyTimeout.
  ///
  /// In en, this message translates to:
  /// **'Copying timed out. Try pasting to confirm the result.'**
  String get imageViewerCopyTimeout;

  /// No description provided for @imageViewerSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the image. Check folder permissions and free space, then try again.'**
  String get imageViewerSaveFailed;

  /// No description provided for @imageViewerCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t copy the image. Please try again.'**
  String get imageViewerCopyFailed;

  /// No description provided for @miscPageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get miscPageNotFound;

  /// No description provided for @miscSidebarSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the sidebar setting. Please try again.'**
  String get miscSidebarSaveFailed;

  /// No description provided for @miscOpenLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link. Please try again later.'**
  String get miscOpenLinkFailed;

  /// No description provided for @miscFeaturedUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The Featured service is unavailable'**
  String get miscFeaturedUnavailable;

  /// No description provided for @miscVideoAddressInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid video address'**
  String get miscVideoAddressInvalid;

  /// No description provided for @miscHistoryLoginPrompt.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view your watch history'**
  String get miscHistoryLoginPrompt;

  /// No description provided for @miscSignInAction.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get miscSignInAction;

  /// No description provided for @miscOfflineServiceMissing.
  ///
  /// In en, this message translates to:
  /// **'Offline playback isn\'t configured'**
  String get miscOfflineServiceMissing;

  /// No description provided for @miscCourseAddressInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid course address'**
  String get miscCourseAddressInvalid;

  /// No description provided for @miscCinemaAddressInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid movie or series address'**
  String get miscCinemaAddressInvalid;

  /// No description provided for @miscCoursePlaybackMissing.
  ///
  /// In en, this message translates to:
  /// **'Course playback isn\'t configured'**
  String get miscCoursePlaybackMissing;

  /// No description provided for @miscCinemaPlaybackMissing.
  ///
  /// In en, this message translates to:
  /// **'Movie and series playback isn\'t configured'**
  String get miscCinemaPlaybackMissing;

  /// No description provided for @miscLivePlaybackMissing.
  ///
  /// In en, this message translates to:
  /// **'Live playback isn\'t configured'**
  String get miscLivePlaybackMissing;

  /// No description provided for @miscUserAddressInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid user address'**
  String get miscUserAddressInvalid;

  /// No description provided for @miscLiveRoomTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Room'**
  String get miscLiveRoomTitle;

  /// No description provided for @miscDynamicImagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Feed images'**
  String get miscDynamicImagesLabel;

  /// No description provided for @miscImagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get miscImagesLabel;

  /// No description provided for @miscWatchLaterIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The Watch Later list is incomplete. Please refresh.'**
  String get miscWatchLaterIncomplete;

  /// No description provided for @miscErrConnectionTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out. Please try again later.'**
  String get miscErrConnectionTimeout;

  /// No description provided for @miscErrNetworkUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach Bilibili. Check your network and try again.'**
  String get miscErrNetworkUnreachable;

  /// No description provided for @miscErrContentNotFound.
  ///
  /// In en, this message translates to:
  /// **'The requested content doesn\'t exist'**
  String get miscErrContentNotFound;

  /// No description provided for @miscErrServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is temporarily unavailable. Please try again later.'**
  String get miscErrServiceUnavailable;

  /// No description provided for @miscErrUnsupportedStatus.
  ///
  /// In en, this message translates to:
  /// **'The service returned an unsupported status. Please try again later.'**
  String get miscErrUnsupportedStatus;

  /// No description provided for @miscErrLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is required, or your sign-in has expired'**
  String get miscErrLoginRequired;

  /// No description provided for @miscErrChargingExclusive.
  ///
  /// In en, this message translates to:
  /// **'This is a charging-exclusive video, and this account doesn\'t have the full playback content. Sign in with an account that has the required charging tier, or subscribe on the official Bilibili website and try again. For previews, visit the official website.'**
  String get miscErrChargingExclusive;

  /// No description provided for @miscErrPaidVideo.
  ///
  /// In en, this message translates to:
  /// **'This is a paid video, and this account doesn\'t have the full playback content. Sign in with an account that has purchased it, or purchase it on the official Bilibili website and try again. For previews, visit the official website.'**
  String get miscErrPaidVideo;

  /// No description provided for @miscErrNoWatchPermission.
  ///
  /// In en, this message translates to:
  /// **'This account doesn\'t have permission to watch this, or the content is region-restricted'**
  String get miscErrNoWatchPermission;

  /// No description provided for @miscErrCoinVerification.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t complete the coin security check. Please try again later.'**
  String get miscErrCoinVerification;

  /// No description provided for @miscErrVerificationRequired.
  ///
  /// In en, this message translates to:
  /// **'This request needs security verification. Complete it on the official Bilibili website and try again.'**
  String get miscErrVerificationRequired;

  /// No description provided for @miscErrRateLimitedRetry.
  ///
  /// In en, this message translates to:
  /// **'The request was rate limited or flagged. Wait {seconds} seconds and try again. If it persists, check your sign-in and verification status on the official Bilibili website.'**
  String miscErrRateLimitedRetry(int seconds);

  /// No description provided for @miscErrRateLimited.
  ///
  /// In en, this message translates to:
  /// **'The request was rate limited or flagged. Please try again later. If it persists, check your sign-in and verification status on the official Bilibili website.'**
  String get miscErrRateLimited;

  /// No description provided for @miscErrVideoNotFound.
  ///
  /// In en, this message translates to:
  /// **'The video doesn\'t exist or has been deleted'**
  String get miscErrVideoNotFound;

  /// No description provided for @miscErrUnsupportedData.
  ///
  /// In en, this message translates to:
  /// **'The service returned unsupported data. Please try again later.'**
  String get miscErrUnsupportedData;

  /// No description provided for @miscErrCoinBanned.
  ///
  /// In en, this message translates to:
  /// **'Your account has been suspended and can\'t give coins'**
  String get miscErrCoinBanned;

  /// No description provided for @miscErrCoinInsufficient.
  ///
  /// In en, this message translates to:
  /// **'Not enough coins'**
  String get miscErrCoinInsufficient;

  /// No description provided for @miscErrCoinVideoMissing.
  ///
  /// In en, this message translates to:
  /// **'The video doesn\'t exist, so coins can\'t be given'**
  String get miscErrCoinVideoMissing;

  /// No description provided for @miscErrCoinSelf.
  ///
  /// In en, this message translates to:
  /// **'You can\'t give coins to your own video'**
  String get miscErrCoinSelf;

  /// No description provided for @miscErrCoinLimitInvalid.
  ///
  /// In en, this message translates to:
  /// **'The selected number of coins isn\'t allowed for this video'**
  String get miscErrCoinLimitInvalid;

  /// No description provided for @miscErrCoinTooFast.
  ///
  /// In en, this message translates to:
  /// **'Coins were given too quickly. Please try again later.'**
  String get miscErrCoinTooFast;

  /// No description provided for @miscErrCoinMaxed.
  ///
  /// In en, this message translates to:
  /// **'This video has reached its coin limit'**
  String get miscErrCoinMaxed;

  /// No description provided for @miscErrCoinFailedCode.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t give coins (Bilibili error code {code})'**
  String miscErrCoinFailedCode(int code);

  /// No description provided for @miscErrCoinUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Giving coins is unavailable right now. Please try again later.'**
  String get miscErrCoinUnavailable;

  /// No description provided for @miscErrContentUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This content is unavailable. Please try again later.'**
  String get miscErrContentUnavailable;

  /// No description provided for @miscWindowMinimize.
  ///
  /// In en, this message translates to:
  /// **'Minimize'**
  String get miscWindowMinimize;

  /// No description provided for @miscWindowRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get miscWindowRestore;

  /// No description provided for @miscWindowMaximize.
  ///
  /// In en, this message translates to:
  /// **'Maximize'**
  String get miscWindowMaximize;

  /// No description provided for @miscWindowClose.
  ///
  /// In en, this message translates to:
  /// **'Close window'**
  String get miscWindowClose;

  /// No description provided for @miscWindowPin.
  ///
  /// In en, this message translates to:
  /// **'Pin on top'**
  String get miscWindowPin;

  /// No description provided for @miscWindowUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get miscWindowUnpin;

  /// No description provided for @miscWindowMiniPlayer.
  ///
  /// In en, this message translates to:
  /// **'Mini player'**
  String get miscWindowMiniPlayer;

  /// No description provided for @miscMediaChannelName.
  ///
  /// In en, this message translates to:
  /// **'Video Playback'**
  String get miscMediaChannelName;

  /// No description provided for @miscMediaChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Playback status and media controls'**
  String get miscMediaChannelDescription;

  /// No description provided for @miscMediaRewind10.
  ///
  /// In en, this message translates to:
  /// **'Rewind 10 seconds'**
  String get miscMediaRewind10;

  /// No description provided for @miscMediaForward10.
  ///
  /// In en, this message translates to:
  /// **'Forward 10 seconds'**
  String get miscMediaForward10;

  /// No description provided for @miscMediaPlaybackFailed.
  ///
  /// In en, this message translates to:
  /// **'Video playback failed'**
  String get miscMediaPlaybackFailed;

  /// No description provided for @miscDownloadDirMissing.
  ///
  /// In en, this message translates to:
  /// **'The download folder no longer exists'**
  String get miscDownloadDirMissing;

  /// No description provided for @miscDownloadDirOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the download folder'**
  String get miscDownloadDirOpenFailed;

  /// No description provided for @miscDownloadDirAccessFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t access the download folder'**
  String get miscDownloadDirAccessFailed;

  /// No description provided for @miscPickerTooMany.
  ///
  /// In en, this message translates to:
  /// **'You can add up to {limit} images this time. Please choose again.'**
  String miscPickerTooMany(int limit);

  /// No description provided for @miscPickerTooBig.
  ///
  /// In en, this message translates to:
  /// **'Each image must be 10 MB or smaller'**
  String get miscPickerTooBig;

  /// No description provided for @miscPickerEmptyOrTooBig.
  ///
  /// In en, this message translates to:
  /// **'The image is empty or larger than 10 MB'**
  String get miscPickerEmptyOrTooBig;

  /// No description provided for @miscPickerBadFormat.
  ///
  /// In en, this message translates to:
  /// **'Please choose a JPG, PNG or GIF image'**
  String get miscPickerBadFormat;

  /// No description provided for @miscPickerDimensionsTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The image dimensions are too large. Please shrink it and add it again.'**
  String get miscPickerDimensionsTooLarge;

  /// No description provided for @miscPickerWindowUnknown.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t determine the picker window. Please reopen the page.'**
  String get miscPickerWindowUnknown;

  /// No description provided for @miscPickerReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the selected images'**
  String get miscPickerReadFailed;

  /// No description provided for @miscLogNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid log file name'**
  String get miscLogNameInvalid;

  /// No description provided for @miscLogLocationMissing.
  ///
  /// In en, this message translates to:
  /// **'No save location was provided for the log'**
  String get miscLogLocationMissing;

  /// No description provided for @miscCaptchaExpired.
  ///
  /// In en, this message translates to:
  /// **'Verification timed out. Please close and try again.'**
  String get miscCaptchaExpired;

  /// No description provided for @miscCaptchaLoadTimeout.
  ///
  /// In en, this message translates to:
  /// **'The captcha timed out while loading. Please close and try again.'**
  String get miscCaptchaLoadTimeout;

  /// No description provided for @miscCaptchaLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the human verification. Please close and try again.'**
  String get miscCaptchaLoadFailed;

  /// No description provided for @miscCaptchaTitle.
  ///
  /// In en, this message translates to:
  /// **'Security Verification'**
  String get miscCaptchaTitle;

  /// No description provided for @miscCaptchaClose.
  ///
  /// In en, this message translates to:
  /// **'Close security verification'**
  String get miscCaptchaClose;

  /// No description provided for @miscWebLoginTimeout.
  ///
  /// In en, this message translates to:
  /// **'The sign-in page timed out. Please close and try again.'**
  String get miscWebLoginTimeout;

  /// No description provided for @miscWebLoginWebViewIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The system WebView can\'t read the full session. Update it and try again, or sign in with a QR code.'**
  String get miscWebLoginWebViewIncomplete;

  /// No description provided for @miscWebLoginWindowFailedWindows.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the web sign-in window. Install or update Microsoft Edge WebView2 Runtime, or sign in with a QR code.'**
  String get miscWebLoginWindowFailedWindows;

  /// No description provided for @miscWebLoginOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open web sign-in. Try again or sign in with a QR code.'**
  String get miscWebLoginOpenFailed;

  /// No description provided for @miscWebLoginSessionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the web sign-in session. Try again or sign in with a QR code.'**
  String get miscWebLoginSessionFailed;

  /// No description provided for @miscWebLoginPageFailed.
  ///
  /// In en, this message translates to:
  /// **'The sign-in page failed to load. Check your network and try again.'**
  String get miscWebLoginPageFailed;

  /// No description provided for @miscWebLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign In on the Bilibili Website'**
  String get miscWebLoginTitle;

  /// No description provided for @miscWebLoginClose.
  ///
  /// In en, this message translates to:
  /// **'Close web sign-in'**
  String get miscWebLoginClose;

  /// No description provided for @miscWebLoginReopen.
  ///
  /// In en, this message translates to:
  /// **'Reopen sign-in page'**
  String get miscWebLoginReopen;

  /// No description provided for @miscMouseBackButton.
  ///
  /// In en, this message translates to:
  /// **'Mouse side button (Back)'**
  String get miscMouseBackButton;

  /// No description provided for @miscMouseForwardButton.
  ///
  /// In en, this message translates to:
  /// **'Mouse side button (Forward)'**
  String get miscMouseForwardButton;

  /// No description provided for @playbackYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get playbackYes;

  /// No description provided for @playbackNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get playbackNo;

  /// No description provided for @playbackPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playbackPlay;

  /// No description provided for @playbackPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get playbackPause;

  /// No description provided for @playbackLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get playbackLive;

  /// No description provided for @playbackListenVideo.
  ///
  /// In en, this message translates to:
  /// **'Listen to Video'**
  String get playbackListenVideo;

  /// No description provided for @playbackAudioVideo.
  ///
  /// In en, this message translates to:
  /// **'Audio & video'**
  String get playbackAudioVideo;

  /// No description provided for @playbackPlayMode.
  ///
  /// In en, this message translates to:
  /// **'Playback mode'**
  String get playbackPlayMode;

  /// No description provided for @playbackInfoCopied.
  ///
  /// In en, this message translates to:
  /// **'Playback information copied'**
  String get playbackInfoCopied;

  /// No description provided for @playbackInfoCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Copy failed. Please try again.'**
  String get playbackInfoCopyFailed;

  /// No description provided for @playbackInfoNoSession.
  ///
  /// In en, this message translates to:
  /// **'No playback session'**
  String get playbackInfoNoSession;

  /// No description provided for @playbackInfoWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for playback information…'**
  String get playbackInfoWaiting;

  /// No description provided for @playbackInfoSummaryLoaded.
  ///
  /// In en, this message translates to:
  /// **'Refreshes about every second · Unavailable values show as —'**
  String get playbackInfoSummaryLoaded;

  /// No description provided for @playbackInfoSummaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No media loaded'**
  String get playbackInfoSummaryEmpty;

  /// No description provided for @playbackInfoNotes.
  ///
  /// In en, this message translates to:
  /// **'Frame rates are player estimates; cache speed is not total network speed. A/V offset is the audio clock minus the video clock; a positive value means audio leads. Dropped-frame counts reset when the media source is rebuilt.'**
  String get playbackInfoNotes;

  /// No description provided for @playbackInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Playback Information'**
  String get playbackInfoTitle;

  /// No description provided for @playbackInfoCopyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy all'**
  String get playbackInfoCopyAll;

  /// No description provided for @playbackInfoCopyRow.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String playbackInfoCopyRow(String label, String value);

  /// No description provided for @playbackInfoSectionPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback State'**
  String get playbackInfoSectionPlayback;

  /// No description provided for @playbackInfoBackend.
  ///
  /// In en, this message translates to:
  /// **'Playback backend'**
  String get playbackInfoBackend;

  /// No description provided for @playbackInfoStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get playbackInfoStatus;

  /// No description provided for @playbackInfoIntent.
  ///
  /// In en, this message translates to:
  /// **'Playback intent'**
  String get playbackInfoIntent;

  /// No description provided for @playbackInfoMediaType.
  ///
  /// In en, this message translates to:
  /// **'Media type'**
  String get playbackInfoMediaType;

  /// No description provided for @playbackInfoCurrentQuality.
  ///
  /// In en, this message translates to:
  /// **'Current quality'**
  String get playbackInfoCurrentQuality;

  /// No description provided for @playbackInfoPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get playbackInfoPosition;

  /// No description provided for @playbackInfoDuration.
  ///
  /// In en, this message translates to:
  /// **'Media duration'**
  String get playbackInfoDuration;

  /// No description provided for @playbackInfoRate.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get playbackInfoRate;

  /// No description provided for @playbackInfoVolume.
  ///
  /// In en, this message translates to:
  /// **'Player volume'**
  String get playbackInfoVolume;

  /// No description provided for @playbackInfoBufferSeek.
  ///
  /// In en, this message translates to:
  /// **'Buffering / seeking'**
  String get playbackInfoBufferSeek;

  /// No description provided for @playbackInfoSectionVideo.
  ///
  /// In en, this message translates to:
  /// **'Video & Output'**
  String get playbackInfoSectionVideo;

  /// No description provided for @playbackInfoVideoCodec.
  ///
  /// In en, this message translates to:
  /// **'Video codec'**
  String get playbackInfoVideoCodec;

  /// No description provided for @playbackInfoHwDecoder.
  ///
  /// In en, this message translates to:
  /// **'Hardware decoder in use'**
  String get playbackInfoHwDecoder;

  /// No description provided for @playbackInfoSoftwareDecode.
  ///
  /// In en, this message translates to:
  /// **'Software decoding'**
  String get playbackInfoSoftwareDecode;

  /// No description provided for @playbackInfoDecodedSize.
  ///
  /// In en, this message translates to:
  /// **'Decoded size'**
  String get playbackInfoDecodedSize;

  /// No description provided for @playbackInfoDisplaySize.
  ///
  /// In en, this message translates to:
  /// **'Display size'**
  String get playbackInfoDisplaySize;

  /// No description provided for @playbackInfoOutputSize.
  ///
  /// In en, this message translates to:
  /// **'Output size'**
  String get playbackInfoOutputSize;

  /// No description provided for @playbackInfoSourceFps.
  ///
  /// In en, this message translates to:
  /// **'Source frame rate'**
  String get playbackInfoSourceFps;

  /// No description provided for @playbackInfoFilterFps.
  ///
  /// In en, this message translates to:
  /// **'Filter output frame rate (estimated)'**
  String get playbackInfoFilterFps;

  /// No description provided for @playbackInfoVideoBitrateLive.
  ///
  /// In en, this message translates to:
  /// **'Video bitrate (live)'**
  String get playbackInfoVideoBitrateLive;

  /// No description provided for @playbackInfoVideoBitrateNominal.
  ///
  /// In en, this message translates to:
  /// **'Video bitrate (nominal)'**
  String get playbackInfoVideoBitrateNominal;

  /// No description provided for @playbackInfoPixelFormat.
  ///
  /// In en, this message translates to:
  /// **'Pixel format'**
  String get playbackInfoPixelFormat;

  /// No description provided for @playbackInfoHwPixelFormat.
  ///
  /// In en, this message translates to:
  /// **'Hardware decode pixel format'**
  String get playbackInfoHwPixelFormat;

  /// No description provided for @playbackInfoColorMatrix.
  ///
  /// In en, this message translates to:
  /// **'Color matrix'**
  String get playbackInfoColorMatrix;

  /// No description provided for @playbackInfoColorLevels.
  ///
  /// In en, this message translates to:
  /// **'Color range'**
  String get playbackInfoColorLevels;

  /// No description provided for @playbackInfoColorPrimaries.
  ///
  /// In en, this message translates to:
  /// **'Color primaries'**
  String get playbackInfoColorPrimaries;

  /// No description provided for @playbackInfoTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer function'**
  String get playbackInfoTransfer;

  /// No description provided for @playbackInfoVideoOutput.
  ///
  /// In en, this message translates to:
  /// **'Video output'**
  String get playbackInfoVideoOutput;

  /// No description provided for @playbackInfoVideoDecodedOutput.
  ///
  /// In en, this message translates to:
  /// **'Video decoded / output'**
  String get playbackInfoVideoDecodedOutput;

  /// No description provided for @playbackInfoSectionAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get playbackInfoSectionAudio;

  /// No description provided for @playbackInfoAudioCodec.
  ///
  /// In en, this message translates to:
  /// **'Audio codec'**
  String get playbackInfoAudioCodec;

  /// No description provided for @playbackInfoAudioBitrateLive.
  ///
  /// In en, this message translates to:
  /// **'Audio bitrate (live)'**
  String get playbackInfoAudioBitrateLive;

  /// No description provided for @playbackInfoAudioBitrateNominal.
  ///
  /// In en, this message translates to:
  /// **'Audio bitrate (nominal)'**
  String get playbackInfoAudioBitrateNominal;

  /// No description provided for @playbackInfoSampleRate.
  ///
  /// In en, this message translates to:
  /// **'Sample rate'**
  String get playbackInfoSampleRate;

  /// No description provided for @playbackInfoChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get playbackInfoChannels;

  /// No description provided for @playbackInfoEqGain.
  ///
  /// In en, this message translates to:
  /// **'Equalizer gain'**
  String get playbackInfoEqGain;

  /// No description provided for @playbackInfoRequestedAudioOutput.
  ///
  /// In en, this message translates to:
  /// **'Requested audio output'**
  String get playbackInfoRequestedAudioOutput;

  /// No description provided for @playbackInfoAudioOutput.
  ///
  /// In en, this message translates to:
  /// **'Audio output'**
  String get playbackInfoAudioOutput;

  /// No description provided for @playbackInfoOpenSlRequested.
  ///
  /// In en, this message translates to:
  /// **'OpenSL ES requested mode'**
  String get playbackInfoOpenSlRequested;

  /// No description provided for @playbackInfoOpenSlActual.
  ///
  /// In en, this message translates to:
  /// **'OpenSL ES actual mode'**
  String get playbackInfoOpenSlActual;

  /// No description provided for @playbackInfoNotApplicable.
  ///
  /// In en, this message translates to:
  /// **'Not applicable'**
  String get playbackInfoNotApplicable;

  /// No description provided for @playbackInfoAudioProcessor.
  ///
  /// In en, this message translates to:
  /// **'Audio processor'**
  String get playbackInfoAudioProcessor;

  /// No description provided for @playbackInfoAudioDecoder.
  ///
  /// In en, this message translates to:
  /// **'Audio decoder'**
  String get playbackInfoAudioDecoder;

  /// No description provided for @playbackInfoTrackFormat.
  ///
  /// In en, this message translates to:
  /// **'Track format'**
  String get playbackInfoTrackFormat;

  /// No description provided for @playbackInfoAudioOutputFormat.
  ///
  /// In en, this message translates to:
  /// **'Audio output format'**
  String get playbackInfoAudioOutputFormat;

  /// No description provided for @playbackInfoAudioTransport.
  ///
  /// In en, this message translates to:
  /// **'Audio transport'**
  String get playbackInfoAudioTransport;

  /// No description provided for @playbackInfoAppleJoc.
  ///
  /// In en, this message translates to:
  /// **'Apple system-rendered JOC'**
  String get playbackInfoAppleJoc;

  /// No description provided for @playbackInfoPassthrough.
  ///
  /// In en, this message translates to:
  /// **'Compressed bitstream passthrough'**
  String get playbackInfoPassthrough;

  /// No description provided for @playbackInfoAudioDecoded.
  ///
  /// In en, this message translates to:
  /// **'Audio decoded'**
  String get playbackInfoAudioDecoded;

  /// No description provided for @playbackInfoSectionCache.
  ///
  /// In en, this message translates to:
  /// **'Cache & Sync'**
  String get playbackInfoSectionCache;

  /// No description provided for @playbackInfoBufferedTo.
  ///
  /// In en, this message translates to:
  /// **'Buffered to'**
  String get playbackInfoBufferedTo;

  /// No description provided for @playbackInfoBufferAhead.
  ///
  /// In en, this message translates to:
  /// **'Forward buffer (from position)'**
  String get playbackInfoBufferAhead;

  /// No description provided for @playbackInfoCacheDuration.
  ///
  /// In en, this message translates to:
  /// **'Native cache duration'**
  String get playbackInfoCacheDuration;

  /// No description provided for @playbackInfoCacheSize.
  ///
  /// In en, this message translates to:
  /// **'Forward cache size'**
  String get playbackInfoCacheSize;

  /// No description provided for @playbackInfoCacheSpeed.
  ///
  /// In en, this message translates to:
  /// **'Cache read speed'**
  String get playbackInfoCacheSpeed;

  /// No description provided for @playbackInfoAvSync.
  ///
  /// In en, this message translates to:
  /// **'A/V offset (A−V)'**
  String get playbackInfoAvSync;

  /// No description provided for @playbackInfoAudioClock.
  ///
  /// In en, this message translates to:
  /// **'Audio clock'**
  String get playbackInfoAudioClock;

  /// No description provided for @playbackInfoVideoClock.
  ///
  /// In en, this message translates to:
  /// **'Video clock'**
  String get playbackInfoVideoClock;

  /// No description provided for @playbackInfoFrameDrops.
  ///
  /// In en, this message translates to:
  /// **'Output dropped frames (total)'**
  String get playbackInfoFrameDrops;

  /// No description provided for @playbackInfoDecoderDrops.
  ///
  /// In en, this message translates to:
  /// **'Decoder dropped frames (total)'**
  String get playbackInfoDecoderDrops;

  /// No description provided for @playbackPhaseIdle.
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get playbackPhaseIdle;

  /// No description provided for @playbackPhaseOpening.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get playbackPhaseOpening;

  /// No description provided for @playbackPhaseReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get playbackPhaseReady;

  /// No description provided for @playbackPhasePlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing'**
  String get playbackPhasePlaying;

  /// No description provided for @playbackPhasePaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get playbackPhasePaused;

  /// No description provided for @playbackPhaseBuffering.
  ///
  /// In en, this message translates to:
  /// **'Buffering'**
  String get playbackPhaseBuffering;

  /// No description provided for @playbackPhaseEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get playbackPhaseEnded;

  /// No description provided for @playbackPhaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Playback failed'**
  String get playbackPhaseFailed;

  /// No description provided for @playbackPhaseClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get playbackPhaseClosed;

  /// No description provided for @playbackClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get playbackClose;

  /// No description provided for @playbackOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get playbackOff;

  /// No description provided for @playbackRestoreAuto.
  ///
  /// In en, this message translates to:
  /// **'Restore automatic'**
  String get playbackRestoreAuto;

  /// No description provided for @playbackQualityTitle.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get playbackQualityTitle;

  /// No description provided for @playbackQualityDolbyVision.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision'**
  String get playbackQualityDolbyVision;

  /// No description provided for @playbackLabelAiTranslated.
  ///
  /// In en, this message translates to:
  /// **'{label} · AI translation'**
  String playbackLabelAiTranslated(String label);

  /// No description provided for @playbackAudioLossless.
  ///
  /// In en, this message translates to:
  /// **'Hi-Res / FLAC Lossless'**
  String get playbackAudioLossless;

  /// No description provided for @playbackAudioDolby.
  ///
  /// In en, this message translates to:
  /// **'Dolby Audio'**
  String get playbackAudioDolby;

  /// No description provided for @playbackAudioDefaultSuffix.
  ///
  /// In en, this message translates to:
  /// **'{label} (Default)'**
  String playbackAudioDefaultSuffix(String label);

  /// No description provided for @playbackModePause.
  ///
  /// In en, this message translates to:
  /// **'Pause when finished'**
  String get playbackModePause;

  /// No description provided for @playbackModeContinuous.
  ///
  /// In en, this message translates to:
  /// **'Play continuously'**
  String get playbackModeContinuous;

  /// No description provided for @playbackModeListLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop list'**
  String get playbackModeListLoop;

  /// No description provided for @playbackModeSingleLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop single episode'**
  String get playbackModeSingleLoop;

  /// No description provided for @playbackNormStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get playbackNormStandard;

  /// No description provided for @playbackNormHighDynamic.
  ///
  /// In en, this message translates to:
  /// **'High dynamic'**
  String get playbackNormHighDynamic;

  /// No description provided for @playbackLiveStreamAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic (API order)'**
  String get playbackLiveStreamAuto;

  /// No description provided for @playbackLiveQualityNetwork.
  ///
  /// In en, this message translates to:
  /// **'Follow network (default)'**
  String get playbackLiveQualityNetwork;

  /// No description provided for @playbackLiveQualitySmooth.
  ///
  /// In en, this message translates to:
  /// **'Smooth'**
  String get playbackLiveQualitySmooth;

  /// No description provided for @playbackLiveQualityHd.
  ///
  /// In en, this message translates to:
  /// **'HD'**
  String get playbackLiveQualityHd;

  /// No description provided for @playbackLiveQualityUhd.
  ///
  /// In en, this message translates to:
  /// **'Ultra HD'**
  String get playbackLiveQualityUhd;

  /// No description provided for @playbackLiveQualityBluRay.
  ///
  /// In en, this message translates to:
  /// **'Blu-ray'**
  String get playbackLiveQualityBluRay;

  /// No description provided for @playbackLiveQualityOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get playbackLiveQualityOriginal;

  /// No description provided for @playbackLiveQualityDolby.
  ///
  /// In en, this message translates to:
  /// **'Dolby'**
  String get playbackLiveQualityDolby;

  /// No description provided for @playbackLiveLineMain.
  ///
  /// In en, this message translates to:
  /// **'Main line'**
  String get playbackLiveLineMain;

  /// No description provided for @playbackLiveLineBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup line {line}'**
  String playbackLiveLineBackup(int line);

  /// No description provided for @playbackSponsorAd.
  ///
  /// In en, this message translates to:
  /// **'Sponsored ads'**
  String get playbackSponsorAd;

  /// No description provided for @playbackSponsorIntro.
  ///
  /// In en, this message translates to:
  /// **'Intro'**
  String get playbackSponsorIntro;

  /// No description provided for @playbackSponsorOutro.
  ///
  /// In en, this message translates to:
  /// **'Outro'**
  String get playbackSponsorOutro;

  /// No description provided for @playbackSponsorSelfPromo.
  ///
  /// In en, this message translates to:
  /// **'Self-promotion'**
  String get playbackSponsorSelfPromo;

  /// No description provided for @playbackSponsorInteraction.
  ///
  /// In en, this message translates to:
  /// **'Interaction reminder'**
  String get playbackSponsorInteraction;

  /// No description provided for @playbackSponsorPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get playbackSponsorPreview;

  /// No description provided for @playbackFontInterface.
  ///
  /// In en, this message translates to:
  /// **'Follow interface font'**
  String get playbackFontInterface;

  /// No description provided for @playbackFontSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get playbackFontSystem;

  /// No description provided for @playbackFontDouyin.
  ///
  /// In en, this message translates to:
  /// **'Douyin Sans'**
  String get playbackFontDouyin;

  /// No description provided for @playbackFontInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed font'**
  String get playbackFontInstalled;

  /// No description provided for @playbackSettingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save settings. Please try again.'**
  String get playbackSettingsSaveFailed;

  /// No description provided for @playbackSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Player Settings'**
  String get playbackSettingsTitle;

  /// No description provided for @playbackSettingsTabPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get playbackSettingsTabPlayback;

  /// No description provided for @playbackSettingsTabDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Danmaku'**
  String get playbackSettingsTabDanmaku;

  /// No description provided for @playbackSettingsTabSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get playbackSettingsTabSubtitle;

  /// No description provided for @playbackSettingsTabSponsor.
  ///
  /// In en, this message translates to:
  /// **'SponsorBlock'**
  String get playbackSettingsTabSponsor;

  /// No description provided for @playbackSettingsAutoPlay.
  ///
  /// In en, this message translates to:
  /// **'Autoplay'**
  String get playbackSettingsAutoPlay;

  /// No description provided for @playbackSettingsSkipOfficial.
  ///
  /// In en, this message translates to:
  /// **'Auto-skip official intro / outro'**
  String get playbackSettingsSkipOfficial;

  /// No description provided for @playbackSettingsSkipOfficialHint.
  ///
  /// In en, this message translates to:
  /// **'For anime, Chinese animation and series. When SponsorBlock auto-skips intros and outros, official ranges take priority and community data is used when they are missing.'**
  String get playbackSettingsSkipOfficialHint;

  /// No description provided for @playbackSettingsFeaturedLoop.
  ///
  /// In en, this message translates to:
  /// **'Featured always loops a single episode.'**
  String get playbackSettingsFeaturedLoop;

  /// No description provided for @playbackSettingsPinchShrink.
  ///
  /// In en, this message translates to:
  /// **'Pinch to shrink video (0.75–2x)'**
  String get playbackSettingsPinchShrink;

  /// No description provided for @playbackSettingsFullscreenSwipe.
  ///
  /// In en, this message translates to:
  /// **'Swipe in the middle to toggle fullscreen'**
  String get playbackSettingsFullscreenSwipe;

  /// No description provided for @playbackSettingsGestureReverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse fullscreen gesture'**
  String get playbackSettingsGestureReverse;

  /// No description provided for @playbackSettingsSwipeControls.
  ///
  /// In en, this message translates to:
  /// **'Swipe to adjust brightness and volume (brightness left, volume right)'**
  String get playbackSettingsSwipeControls;

  /// No description provided for @playbackSettingsCollapsedProgress.
  ///
  /// In en, this message translates to:
  /// **'Show bottom progress bar when controls are hidden'**
  String get playbackSettingsCollapsedProgress;

  /// No description provided for @playbackSettingsResume.
  ///
  /// In en, this message translates to:
  /// **'Remember playback progress (local first, cloud as backup)'**
  String get playbackSettingsResume;

  /// No description provided for @playbackSettingsHighEnergy.
  ///
  /// In en, this message translates to:
  /// **'High-energy progress bar (hidden when chapters exist)'**
  String get playbackSettingsHighEnergy;

  /// No description provided for @playbackSettingsDefaultQuality.
  ///
  /// In en, this message translates to:
  /// **'Default video quality'**
  String get playbackSettingsDefaultQuality;

  /// No description provided for @playbackSettingsDefaultLiveQuality.
  ///
  /// In en, this message translates to:
  /// **'Default live quality'**
  String get playbackSettingsDefaultLiveQuality;

  /// No description provided for @playbackSettingsLiveQualityHint.
  ///
  /// In en, this message translates to:
  /// **'Applies to newly opened live rooms. Automatic lets the server choose the quality; permissions and stream limits still apply. Manual choices in the current room are unchanged.'**
  String get playbackSettingsLiveQualityHint;

  /// No description provided for @playbackSettingsLiveStream.
  ///
  /// In en, this message translates to:
  /// **'Live stream preference'**
  String get playbackSettingsLiveStream;

  /// No description provided for @playbackSettingsAudioQuality.
  ///
  /// In en, this message translates to:
  /// **'Preferred audio quality'**
  String get playbackSettingsAudioQuality;

  /// No description provided for @playbackSettingsDefaultRate.
  ///
  /// In en, this message translates to:
  /// **'Default playback speed'**
  String get playbackSettingsDefaultRate;

  /// No description provided for @playbackSettingsNormalization.
  ///
  /// In en, this message translates to:
  /// **'Volume normalization'**
  String get playbackSettingsNormalization;

  /// No description provided for @playbackSettingsNormalizationHint.
  ///
  /// In en, this message translates to:
  /// **'For regular videos and films; takes effect immediately. Standard suits everyday viewing; High dynamic is quieter and suits quiet environments. Original sound is kept when no valid loudness data exists.'**
  String get playbackSettingsNormalizationHint;

  /// No description provided for @playbackSettingsDefaultVolume.
  ///
  /// In en, this message translates to:
  /// **'Default volume'**
  String get playbackSettingsDefaultVolume;

  /// No description provided for @playbackSettingsDefaultsHint.
  ///
  /// In en, this message translates to:
  /// **'Default quality, autoplay and resume apply to newly opened on-demand content. New live rooms start playing automatically. Speed and volume changed on the playback page carry over to later playback in this session and reset to defaults after a restart. If not changed on the playback page, changing the defaults also applies to current playback.'**
  String get playbackSettingsDefaultsHint;

  /// No description provided for @playbackSettingsSubtitlesDefault.
  ///
  /// In en, this message translates to:
  /// **'Turn on subtitles by default'**
  String get playbackSettingsSubtitlesDefault;

  /// No description provided for @playbackSettingsSubtitleFont.
  ///
  /// In en, this message translates to:
  /// **'Subtitle font'**
  String get playbackSettingsSubtitleFont;

  /// No description provided for @playbackSettingsSubtitleSize.
  ///
  /// In en, this message translates to:
  /// **'Subtitle size'**
  String get playbackSettingsSubtitleSize;

  /// No description provided for @playbackSettingsBackgroundOpacity.
  ///
  /// In en, this message translates to:
  /// **'Background opacity'**
  String get playbackSettingsBackgroundOpacity;

  /// No description provided for @playbackSettingsBottomPadding.
  ///
  /// In en, this message translates to:
  /// **'Bottom distance'**
  String get playbackSettingsBottomPadding;

  /// No description provided for @playbackSettingsSubtitleHint.
  ///
  /// In en, this message translates to:
  /// **'The first available subtitle is selected automatically; use the control bar to switch language or turn them off.'**
  String get playbackSettingsSubtitleHint;

  /// No description provided for @playbackSettingsSkipMode.
  ///
  /// In en, this message translates to:
  /// **'Skip mode'**
  String get playbackSettingsSkipMode;

  /// No description provided for @playbackSettingsSkipManual.
  ///
  /// In en, this message translates to:
  /// **'Prompt and skip manually'**
  String get playbackSettingsSkipManual;

  /// No description provided for @playbackSettingsSkipAuto.
  ///
  /// In en, this message translates to:
  /// **'Skip automatically'**
  String get playbackSettingsSkipAuto;

  /// No description provided for @playbackSettingsSkipButtonPadding.
  ///
  /// In en, this message translates to:
  /// **'Skip button bottom distance'**
  String get playbackSettingsSkipButtonPadding;

  /// No description provided for @playbackSettingsSponsorHint.
  ///
  /// In en, this message translates to:
  /// **'When enabled, community segments for the current BV / CID are requested from bsbsb.top. No account cookie is sent, skip counts are not reported, and no segments are submitted. Segments you skipped and then rewatched manually are not skipped again.'**
  String get playbackSettingsSponsorHint;

  /// No description provided for @playbackApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get playbackApply;

  /// No description provided for @playbackSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get playbackSaving;

  /// No description provided for @playbackRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get playbackRetry;

  /// No description provided for @playbackBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get playbackBack;

  /// No description provided for @playbackReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get playbackReload;

  /// No description provided for @playbackReloadLive.
  ///
  /// In en, this message translates to:
  /// **'Reload live stream'**
  String get playbackReloadLive;

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get playbackSpeed;

  /// No description provided for @playbackVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get playbackVolume;

  /// No description provided for @playbackVolumePercent.
  ///
  /// In en, this message translates to:
  /// **'Volume {value}%'**
  String playbackVolumePercent(int value);

  /// No description provided for @playbackBrightnessPercent.
  ///
  /// In en, this message translates to:
  /// **'Brightness {value}%'**
  String playbackBrightnessPercent(int value);

  /// No description provided for @playbackBrightnessFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t adjust brightness'**
  String get playbackBrightnessFailed;

  /// No description provided for @playbackVolumeFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t adjust volume'**
  String get playbackVolumeFailed;

  /// No description provided for @playbackSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String playbackSeconds(int seconds);

  /// No description provided for @playbackMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String playbackMinutes(int minutes);

  /// No description provided for @playbackCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get playbackCustom;

  /// No description provided for @playbackFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen'**
  String get playbackFullscreen;

  /// No description provided for @playbackExitFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exit fullscreen'**
  String get playbackExitFullscreen;

  /// No description provided for @playbackFullscreenPlayer.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen player'**
  String get playbackFullscreenPlayer;

  /// No description provided for @playbackVideoPlayer.
  ///
  /// In en, this message translates to:
  /// **'Video player'**
  String get playbackVideoPlayer;

  /// No description provided for @playbackReturnExpandInfo.
  ///
  /// In en, this message translates to:
  /// **'Return to the playback page and expand info'**
  String get playbackReturnExpandInfo;

  /// No description provided for @playbackReturnVideo.
  ///
  /// In en, this message translates to:
  /// **'Back to video'**
  String get playbackReturnVideo;

  /// No description provided for @playbackGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get playbackGoHome;

  /// No description provided for @playbackOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Open video details'**
  String get playbackOpenDetails;

  /// No description provided for @playbackHideOverlays.
  ///
  /// In en, this message translates to:
  /// **'Hide video info and interaction buttons'**
  String get playbackHideOverlays;

  /// No description provided for @playbackShowOverlays.
  ///
  /// In en, this message translates to:
  /// **'Show video info and interaction buttons'**
  String get playbackShowOverlays;

  /// No description provided for @playbackLiveNow.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get playbackLiveNow;

  /// No description provided for @playbackPlayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get playbackPlayerTitle;

  /// No description provided for @playbackRestorePicture.
  ///
  /// In en, this message translates to:
  /// **'Reset picture'**
  String get playbackRestorePicture;

  /// No description provided for @playbackRateHolding.
  ///
  /// In en, this message translates to:
  /// **'Hold speed {rate}x'**
  String playbackRateHolding(String rate);

  /// No description provided for @playbackRateFixed.
  ///
  /// In en, this message translates to:
  /// **'Locked speed {rate}x'**
  String playbackRateFixed(String rate);

  /// No description provided for @playbackRateCurrent.
  ///
  /// In en, this message translates to:
  /// **'Playback speed {rate}x'**
  String playbackRateCurrent(String rate);

  /// No description provided for @playbackErrorOptions.
  ///
  /// In en, this message translates to:
  /// **'Playback error options'**
  String get playbackErrorOptions;

  /// No description provided for @playbackSkipSponsor.
  ///
  /// In en, this message translates to:
  /// **'Skip {label}'**
  String playbackSkipSponsor(String label);

  /// No description provided for @playbackSponsorMarked.
  ///
  /// In en, this message translates to:
  /// **'marked segment'**
  String get playbackSponsorMarked;

  /// No description provided for @playbackSubtitleLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading subtitles…'**
  String get playbackSubtitleLoading;

  /// No description provided for @playbackSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get playbackSubtitles;

  /// No description provided for @playbackSubtitlesOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off subtitles'**
  String get playbackSubtitlesOff;

  /// No description provided for @playbackNoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No subtitles'**
  String get playbackNoSubtitle;

  /// No description provided for @playbackNoSubtitleAvailable.
  ///
  /// In en, this message translates to:
  /// **'No subtitles available'**
  String get playbackNoSubtitleAvailable;

  /// No description provided for @playbackSubtitleOffHint.
  ///
  /// In en, this message translates to:
  /// **'Subtitles are off. Turn them on in the listening options.'**
  String get playbackSubtitleOffHint;

  /// No description provided for @playbackJumpTo.
  ///
  /// In en, this message translates to:
  /// **'Jump to {time}, {text}'**
  String playbackJumpTo(String time, String text);

  /// No description provided for @playbackDanmakuOff.
  ///
  /// In en, this message translates to:
  /// **'Hide danmaku'**
  String get playbackDanmakuOff;

  /// No description provided for @playbackDanmakuOn.
  ///
  /// In en, this message translates to:
  /// **'Show danmaku'**
  String get playbackDanmakuOn;

  /// No description provided for @playbackSendDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Send danmaku'**
  String get playbackSendDanmaku;

  /// No description provided for @playbackCloseSendWindow.
  ///
  /// In en, this message translates to:
  /// **'Close send window'**
  String get playbackCloseSendWindow;

  /// No description provided for @playbackCollapseDanmakuInput.
  ///
  /// In en, this message translates to:
  /// **'Collapse danmaku input'**
  String get playbackCollapseDanmakuInput;

  /// No description provided for @playbackAudioQuality.
  ///
  /// In en, this message translates to:
  /// **'Audio quality'**
  String get playbackAudioQuality;

  /// No description provided for @playbackVideoQuality.
  ///
  /// In en, this message translates to:
  /// **'Video quality'**
  String get playbackVideoQuality;

  /// No description provided for @playbackVoiceTranslation.
  ///
  /// In en, this message translates to:
  /// **'Voice translation'**
  String get playbackVoiceTranslation;

  /// No description provided for @playbackVoiceOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original audio'**
  String get playbackVoiceOriginal;

  /// No description provided for @playbackMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More playback options'**
  String get playbackMoreOptions;

  /// No description provided for @playbackCloseMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'Close more playback options'**
  String get playbackCloseMoreOptions;

  /// No description provided for @playbackMoreQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality {label}'**
  String playbackMoreQuality(String label);

  /// No description provided for @playbackMoreQualityAuto.
  ///
  /// In en, this message translates to:
  /// **'Quality Automatic'**
  String get playbackMoreQualityAuto;

  /// No description provided for @playbackMoreAudioQuality.
  ///
  /// In en, this message translates to:
  /// **'Audio quality {label}'**
  String playbackMoreAudioQuality(String label);

  /// No description provided for @playbackMoreLiveLine.
  ///
  /// In en, this message translates to:
  /// **'Live line {label}'**
  String playbackMoreLiveLine(String label);

  /// No description provided for @playbackMoreVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice {label}'**
  String playbackMoreVoice(String label);

  /// No description provided for @playbackLiveLines.
  ///
  /// In en, this message translates to:
  /// **'Live lines'**
  String get playbackLiveLines;

  /// No description provided for @playbackSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get playbackSleepTimer;

  /// No description provided for @playbackPreviousPart.
  ///
  /// In en, this message translates to:
  /// **'Previous part'**
  String get playbackPreviousPart;

  /// No description provided for @playbackPreviousEpisode.
  ///
  /// In en, this message translates to:
  /// **'Previous episode'**
  String get playbackPreviousEpisode;

  /// No description provided for @playbackNextEpisode.
  ///
  /// In en, this message translates to:
  /// **'Next episode'**
  String get playbackNextEpisode;

  /// No description provided for @playbackConfigPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback settings'**
  String get playbackConfigPlayback;

  /// No description provided for @playbackConfigDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Danmaku settings'**
  String get playbackConfigDanmaku;

  /// No description provided for @playbackConfigSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle style'**
  String get playbackConfigSubtitle;

  /// No description provided for @playbackBackward10.
  ///
  /// In en, this message translates to:
  /// **'Back 10 seconds'**
  String get playbackBackward10;

  /// No description provided for @playbackForward10.
  ///
  /// In en, this message translates to:
  /// **'Forward 10 seconds'**
  String get playbackForward10;

  /// No description provided for @playbackListenOptions.
  ///
  /// In en, this message translates to:
  /// **'Listen to Video options'**
  String get playbackListenOptions;

  /// No description provided for @playbackAudioSwitching.
  ///
  /// In en, this message translates to:
  /// **'Switching audio…'**
  String get playbackAudioSwitching;

  /// No description provided for @playbackAudioBuffering.
  ///
  /// In en, this message translates to:
  /// **'Buffering audio…'**
  String get playbackAudioBuffering;

  /// No description provided for @playbackAudioListening.
  ///
  /// In en, this message translates to:
  /// **'Listening · audio only'**
  String get playbackAudioListening;

  /// No description provided for @playbackAudioPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused · audio only'**
  String get playbackAudioPaused;

  /// No description provided for @playbackViewersWatching.
  ///
  /// In en, this message translates to:
  /// **'{viewers} watching'**
  String playbackViewersWatching(String viewers);

  /// No description provided for @playbackPin.
  ///
  /// In en, this message translates to:
  /// **'Pin on top'**
  String get playbackPin;

  /// No description provided for @playbackUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin from top'**
  String get playbackUnpin;

  /// No description provided for @playbackMiniPlayer.
  ///
  /// In en, this message translates to:
  /// **'Mini player'**
  String get playbackMiniPlayer;

  /// No description provided for @playbackRestorePlayer.
  ///
  /// In en, this message translates to:
  /// **'Restore playback page'**
  String get playbackRestorePlayer;

  /// No description provided for @playbackCloseMini.
  ///
  /// In en, this message translates to:
  /// **'Close mini player'**
  String get playbackCloseMini;

  /// No description provided for @playbackResizeMini.
  ///
  /// In en, this message translates to:
  /// **'Resize mini player'**
  String get playbackResizeMini;

  /// No description provided for @playbackExitListenFirst.
  ///
  /// In en, this message translates to:
  /// **'Exit Listen to Video before opening the mini player'**
  String get playbackExitListenFirst;

  /// No description provided for @playbackPipDenied.
  ///
  /// In en, this message translates to:
  /// **'The system did not allow picture-in-picture. Check the app\'s window permission.'**
  String get playbackPipDenied;

  /// No description provided for @playbackMiniOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the mini player: {error}'**
  String playbackMiniOpenFailed(String error);

  /// No description provided for @playbackMiniRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to restore the window: {error}'**
  String playbackMiniRestoreFailed(String error);

  /// No description provided for @playbackChapters.
  ///
  /// In en, this message translates to:
  /// **'Video chapters'**
  String get playbackChapters;

  /// No description provided for @playbackPreviewLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading preview…'**
  String get playbackPreviewLoading;

  /// No description provided for @playbackRecovering.
  ///
  /// In en, this message translates to:
  /// **'Recovering playback…'**
  String get playbackRecovering;

  /// No description provided for @playbackPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing audio and video…'**
  String get playbackPreparing;

  /// No description provided for @playbackBuffering.
  ///
  /// In en, this message translates to:
  /// **'Buffering…'**
  String get playbackBuffering;

  /// No description provided for @playbackLiveQualityAndLine.
  ///
  /// In en, this message translates to:
  /// **'Live quality and line'**
  String get playbackLiveQualityAndLine;

  /// No description provided for @playbackLiveStreamAndLine.
  ///
  /// In en, this message translates to:
  /// **'Live stream and line'**
  String get playbackLiveStreamAndLine;

  /// No description provided for @playbackLiveContentChanged.
  ///
  /// In en, this message translates to:
  /// **'Playback content changed. Close and choose again.'**
  String get playbackLiveContentChanged;

  /// No description provided for @playbackLivePreferenceSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save preference. Please try again.'**
  String get playbackLivePreferenceSaveFailed;

  /// No description provided for @playbackLiveCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current {quality} · {stream}'**
  String playbackLiveCurrent(String quality, String stream);

  /// No description provided for @playbackLiveStream.
  ///
  /// In en, this message translates to:
  /// **'Live stream'**
  String get playbackLiveStream;

  /// No description provided for @playbackLiveStreamHint.
  ///
  /// In en, this message translates to:
  /// **'H.264 has the best compatibility; HEVC / AV1 may save bandwidth, but actual decoding depends on your device.'**
  String get playbackLiveStreamHint;

  /// No description provided for @playbackLiveCdn.
  ///
  /// In en, this message translates to:
  /// **'CDN line'**
  String get playbackLiveCdn;

  /// No description provided for @playbackLiveRemember.
  ///
  /// In en, this message translates to:
  /// **'Remember live stream preference'**
  String get playbackLiveRemember;

  /// No description provided for @playbackLiveRememberHint.
  ///
  /// In en, this message translates to:
  /// **'New rooms prefer the selected combination and fall back automatically when it is missing'**
  String get playbackLiveRememberHint;

  /// No description provided for @playbackLiveSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved: {label}'**
  String playbackLiveSaved(String label);

  /// No description provided for @playbackLiveRememberNote.
  ///
  /// In en, this message translates to:
  /// **'Only protocol, format and codec are saved. Quality follows its own default setting, and the CDN line is provided live by each room.'**
  String get playbackLiveRememberNote;

  /// No description provided for @playbackSleepTimerTooltipActive.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer: pauses in {time}'**
  String playbackSleepTimerTooltipActive(String time);

  /// No description provided for @playbackSleepTimerPausesAfter.
  ///
  /// In en, this message translates to:
  /// **'Pauses in {time}'**
  String playbackSleepTimerPausesAfter(String time);

  /// No description provided for @playbackSleepTimerEndedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Timer ended, playback paused'**
  String get playbackSleepTimerEndedTooltip;

  /// No description provided for @playbackSleepTimerEndedPaused.
  ///
  /// In en, this message translates to:
  /// **'Timer ended and playback was paused.'**
  String get playbackSleepTimerEndedPaused;

  /// No description provided for @playbackSleepTimerActiveHint.
  ///
  /// In en, this message translates to:
  /// **'A timer is active. Setting it again restarts the countdown from now.'**
  String get playbackSleepTimerActiveHint;

  /// No description provided for @playbackSleepTimerIdleHint.
  ///
  /// In en, this message translates to:
  /// **'Pause playback when time is up.'**
  String get playbackSleepTimerIdleHint;

  /// No description provided for @playbackSleepTimerInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 1–1440 minutes'**
  String get playbackSleepTimerInvalid;

  /// No description provided for @playbackSleepTimerDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration (minutes)'**
  String get playbackSleepTimerDuration;

  /// No description provided for @playbackSleepTimerNote.
  ///
  /// In en, this message translates to:
  /// **'The timer is shared by this playback session. It keeps counting during continuous play, pauses and buffering, and is kept when you switch videos or Listen to Video. It is cancelled when all playback pages are closed or the app exits.'**
  String get playbackSleepTimerNote;

  /// No description provided for @playbackSleepTimerCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel timer'**
  String get playbackSleepTimerCancel;

  /// No description provided for @playbackSleepTimerStart.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get playbackSleepTimerStart;

  /// No description provided for @playbackCast.
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get playbackCast;

  /// No description provided for @playbackCastUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This content can\'t be cast yet'**
  String get playbackCastUnsupported;

  /// No description provided for @playbackCastResearch.
  ///
  /// In en, this message translates to:
  /// **'Search again'**
  String get playbackCastResearch;

  /// No description provided for @playbackCastHint.
  ///
  /// In en, this message translates to:
  /// **'Connect your TV and this device to the same local network, and turn on DLNA casting on the TV.'**
  String get playbackCastHint;

  /// No description provided for @playbackCastTvDanmaku.
  ///
  /// In en, this message translates to:
  /// **'TV danmaku (experimental)'**
  String get playbackCastTvDanmaku;

  /// No description provided for @playbackCastTvDanmakuHint.
  ///
  /// In en, this message translates to:
  /// **'The TV fetches the video and danmaku and takes over continuous play. Cast again after switching.'**
  String get playbackCastTvDanmakuHint;

  /// No description provided for @playbackCastReconnect.
  ///
  /// In en, this message translates to:
  /// **'Cast again with current settings'**
  String get playbackCastReconnect;

  /// No description provided for @playbackCastPaused.
  ///
  /// In en, this message translates to:
  /// **'Casting paused'**
  String get playbackCastPaused;

  /// No description provided for @playbackCastCasting.
  ///
  /// In en, this message translates to:
  /// **'Casting'**
  String get playbackCastCasting;

  /// No description provided for @playbackCastResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get playbackCastResume;

  /// No description provided for @playbackCastStop.
  ///
  /// In en, this message translates to:
  /// **'Stop casting'**
  String get playbackCastStop;

  /// No description provided for @playbackCastSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching for devices…'**
  String get playbackCastSearching;

  /// No description provided for @playbackCastAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available devices'**
  String get playbackCastAvailable;

  /// No description provided for @playbackCastLooking.
  ///
  /// In en, this message translates to:
  /// **'Looking for nearby TVs or players'**
  String get playbackCastLooking;

  /// No description provided for @playbackCastNoDevice.
  ///
  /// In en, this message translates to:
  /// **'No devices found. Check the TV\'s casting switch and search again.'**
  String get playbackCastNoDevice;

  /// No description provided for @playbackCastFooter.
  ///
  /// In en, this message translates to:
  /// **'Compatible playback is used by default. This device pauses once connected; the TV keeps playing after you close this panel and can be controlled with the TV remote.'**
  String get playbackCastFooter;

  /// No description provided for @playbackCastContentChanged.
  ///
  /// In en, this message translates to:
  /// **'Playback content or account changed. Close and reopen casting.'**
  String get playbackCastContentChanged;

  /// No description provided for @playbackCastSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Device search failed. Check your network and try again.'**
  String get playbackCastSearchFailed;

  /// No description provided for @playbackCastDanmakuUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Casting started, but the TV danmaku setting was not confirmed. Use the TV remote to adjust it.'**
  String get playbackCastDanmakuUnconfirmed;

  /// No description provided for @playbackCastControlFailed.
  ///
  /// In en, this message translates to:
  /// **'Casting action failed. Check the playback status on the TV and try again.'**
  String get playbackCastControlFailed;

  /// No description provided for @playbackHoldUnpinned.
  ///
  /// In en, this message translates to:
  /// **'Speed unlocked'**
  String get playbackHoldUnpinned;

  /// No description provided for @playbackHoldSwipeUnpin.
  ///
  /// In en, this message translates to:
  /// **'Swipe up to unlock'**
  String get playbackHoldSwipeUnpin;

  /// No description provided for @playbackHoldRestored.
  ///
  /// In en, this message translates to:
  /// **'Restored to 1.0x'**
  String get playbackHoldRestored;

  /// No description provided for @playbackHoldSwipeRestore.
  ///
  /// In en, this message translates to:
  /// **'Swipe up to restore 1.0x'**
  String get playbackHoldSwipeRestore;

  /// No description provided for @playbackHoldPinned.
  ///
  /// In en, this message translates to:
  /// **'Speed locked'**
  String get playbackHoldPinned;

  /// No description provided for @playbackHoldSwipePin.
  ///
  /// In en, this message translates to:
  /// **'Swipe up to lock speed'**
  String get playbackHoldSwipePin;

  /// No description provided for @playbackInfoSourceOffline.
  ///
  /// In en, this message translates to:
  /// **'Local offline'**
  String get playbackInfoSourceOffline;

  /// No description provided for @playbackInfoSourceDash.
  ///
  /// In en, this message translates to:
  /// **'DASH separate audio and video'**
  String get playbackInfoSourceDash;

  /// No description provided for @playbackInfoSourceProgressive.
  ///
  /// In en, this message translates to:
  /// **'Progressive media'**
  String get playbackInfoSourceProgressive;

  /// No description provided for @playbackInfoSourceHls.
  ///
  /// In en, this message translates to:
  /// **'Live HLS'**
  String get playbackInfoSourceHls;

  /// No description provided for @playbackInfoSourceFlv.
  ///
  /// In en, this message translates to:
  /// **'Live FLV'**
  String get playbackInfoSourceFlv;

  /// No description provided for @playbackCloudReportFailed.
  ///
  /// In en, this message translates to:
  /// **'Cloud progress report failed. Local progress is still saved.'**
  String get playbackCloudReportFailed;

  /// No description provided for @playbackErrLocalPlayback.
  ///
  /// In en, this message translates to:
  /// **'Local video playback failed. The file may not be decodable or accessible.'**
  String get playbackErrLocalPlayback;

  /// No description provided for @playbackErrLiveInterrupted.
  ///
  /// In en, this message translates to:
  /// **'The live connection keeps dropping. Reload or switch lines.'**
  String get playbackErrLiveInterrupted;

  /// No description provided for @playbackErrLiveStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unable to confirm live status. Please reload.'**
  String get playbackErrLiveStatusUnknown;

  /// No description provided for @playbackErrMediaInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Audio and video loading was interrupted. Reload or switch lines.'**
  String get playbackErrMediaInterrupted;

  /// No description provided for @playbackErrOfflineDolbyVision.
  ///
  /// In en, this message translates to:
  /// **'This device can\'t display the Dolby Vision format of this offline video correctly'**
  String get playbackErrOfflineDolbyVision;

  /// No description provided for @playbackErrVideoFormat.
  ///
  /// In en, this message translates to:
  /// **'This device can\'t display this video format correctly, and no compatible stream was available'**
  String get playbackErrVideoFormat;

  /// No description provided for @playbackErrLocalCannotPlay.
  ///
  /// In en, this message translates to:
  /// **'Unable to play the local video. The file may not be decodable or accessible.'**
  String get playbackErrLocalCannotPlay;

  /// No description provided for @playbackErrLocalCannotOpen.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the local video. Make sure the file exists and its format is supported.'**
  String get playbackErrLocalCannotOpen;

  /// No description provided for @playbackErrPrepareFailed.
  ///
  /// In en, this message translates to:
  /// **'Playback preparation failed. Check your network and try again.'**
  String get playbackErrPrepareFailed;

  /// No description provided for @playbackMsgAudioFallback.
  ///
  /// In en, this message translates to:
  /// **'The selected audio quality is unavailable. An available track is used.'**
  String get playbackMsgAudioFallback;

  /// No description provided for @playbackMsgLiveStreamFallback.
  ///
  /// In en, this message translates to:
  /// **'This room doesn\'t offer the preferred live stream. An available combination is used.'**
  String get playbackMsgLiveStreamFallback;

  /// No description provided for @playbackMsgQualityFallback.
  ///
  /// In en, this message translates to:
  /// **'That quality is unavailable. Switched to {quality}.'**
  String playbackMsgQualityFallback(String quality);

  /// No description provided for @playbackMsgLineFallback.
  ///
  /// In en, this message translates to:
  /// **'The selected live line is unavailable. Switched to {line}.'**
  String playbackMsgLineFallback(String line);

  /// No description provided for @playbackMsgCompatibleStream.
  ///
  /// In en, this message translates to:
  /// **'This device can\'t display the selected video format correctly. A compatible stream is used.'**
  String get playbackMsgCompatibleStream;

  /// No description provided for @playbackMsgLocalProgressFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save local progress. Playback can continue.'**
  String get playbackMsgLocalProgressFailed;

  /// No description provided for @playbackMsgCloudReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to read cloud progress. Playing from the start.'**
  String get playbackMsgCloudReadFailed;

  /// No description provided for @playbackMsgCloudSeekFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to resume from the cloud position. Continuing current playback.'**
  String get playbackMsgCloudSeekFailed;

  /// No description provided for @playbackMsgNoSponsorSegments.
  ///
  /// In en, this message translates to:
  /// **'No segments to skip in this video'**
  String get playbackMsgNoSponsorSegments;

  /// No description provided for @playbackMsgSponsorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'SponsorBlock is temporarily unavailable. Playback is not affected.'**
  String get playbackMsgSponsorUnavailable;

  /// No description provided for @playbackMsgSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped {label}'**
  String playbackMsgSkipped(String label);

  /// No description provided for @playbackMsgSkipFailed.
  ///
  /// In en, this message translates to:
  /// **'Skip failed. You can adjust the progress manually.'**
  String get playbackMsgSkipFailed;

  /// No description provided for @playbackMsgDanmakuUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Danmaku is temporarily unavailable. Playback is not affected.'**
  String get playbackMsgDanmakuUnavailable;

  /// No description provided for @playbackMsgThumbnailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Thumbnails are temporarily unavailable'**
  String get playbackMsgThumbnailUnavailable;

  /// No description provided for @playbackMsgSubtitleEmpty.
  ///
  /// In en, this message translates to:
  /// **'This subtitle has nothing to display'**
  String get playbackMsgSubtitleEmpty;

  /// No description provided for @playbackMsgSubtitleFailed.
  ///
  /// In en, this message translates to:
  /// **'Subtitles failed to load. Select again to retry.'**
  String get playbackMsgSubtitleFailed;

  /// No description provided for @playbackFailRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get playbackFailRequestCancelled;

  /// No description provided for @playbackFailLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please sign in first'**
  String get playbackFailLoginRequired;

  /// No description provided for @playbackFailPreloadCancelled.
  ///
  /// In en, this message translates to:
  /// **'Preload cancelled'**
  String get playbackFailPreloadCancelled;

  /// No description provided for @playbackFailAdjacentMediaExpired.
  ///
  /// In en, this message translates to:
  /// **'The adjacent media address has expired'**
  String get playbackFailAdjacentMediaExpired;

  /// No description provided for @playbackFailVoiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The selected voice is unavailable. Switch back to the original audio.'**
  String get playbackFailVoiceUnavailable;

  /// No description provided for @playbackFailOfflineNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Offline playback service is not configured'**
  String get playbackFailOfflineNotConfigured;

  /// No description provided for @playbackFailNotLive.
  ///
  /// In en, this message translates to:
  /// **'The streamer is not live right now'**
  String get playbackFailNotLive;

  /// No description provided for @playbackFailNoLiveStream.
  ///
  /// In en, this message translates to:
  /// **'No usable live stream was found'**
  String get playbackFailNoLiveStream;

  /// No description provided for @playbackFailNoCastLiveStream.
  ///
  /// In en, this message translates to:
  /// **'No castable H.264 live stream was found'**
  String get playbackFailNoCastLiveStream;

  /// No description provided for @playbackFailCastMissingId.
  ///
  /// In en, this message translates to:
  /// **'This content is missing the video identifier needed for casting'**
  String get playbackFailCastMissingId;

  /// No description provided for @playbackFailCastNoFullMedia.
  ///
  /// In en, this message translates to:
  /// **'This content has no complete audio and video address for casting. Try another video.'**
  String get playbackFailCastNoFullMedia;

  /// No description provided for @playbackFailCastNoBiliInfo.
  ///
  /// In en, this message translates to:
  /// **'This content is missing valid Bilibili casting information'**
  String get playbackFailCastNoBiliInfo;

  /// No description provided for @playbackFailNoPreviewTrack.
  ///
  /// In en, this message translates to:
  /// **'No usable preview video track was found'**
  String get playbackFailNoPreviewTrack;

  /// No description provided for @playbackFailNoMediaTracks.
  ///
  /// In en, this message translates to:
  /// **'No usable video and audio tracks were found'**
  String get playbackFailNoMediaTracks;

  /// No description provided for @playbackFailSourceNoVoice.
  ///
  /// In en, this message translates to:
  /// **'The current playback source does not support voice selection'**
  String get playbackFailSourceNoVoice;

  /// No description provided for @playbackFailSourceSwitched.
  ///
  /// In en, this message translates to:
  /// **'Playback source switched'**
  String get playbackFailSourceSwitched;

  /// No description provided for @playbackFailOfflineIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Offline audio and video are incomplete. Please download again.'**
  String get playbackFailOfflineIncomplete;

  /// No description provided for @playbackFailOfflineIndexInvalid.
  ///
  /// In en, this message translates to:
  /// **'Offline file index is invalid'**
  String get playbackFailOfflineIndexInvalid;

  /// No description provided for @playbackFailOfflineMergedIndexInvalid.
  ///
  /// In en, this message translates to:
  /// **'Offline merged file index is invalid'**
  String get playbackFailOfflineMergedIndexInvalid;

  /// No description provided for @playbackFailOfflineSubtitleIndexInvalid.
  ///
  /// In en, this message translates to:
  /// **'Offline subtitle index is invalid'**
  String get playbackFailOfflineSubtitleIndexInvalid;

  /// No description provided for @playbackFailOfflineFileCorrupt.
  ///
  /// In en, this message translates to:
  /// **'Offline subtitle or danmaku file is corrupted'**
  String get playbackFailOfflineFileCorrupt;

  /// No description provided for @playbackFailOfflineReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to read offline subtitles or danmaku'**
  String get playbackFailOfflineReadFailed;

  /// No description provided for @playbackFailDlnaSearch.
  ///
  /// In en, this message translates to:
  /// **'Unable to search for cast devices. Check local network permission and connection.'**
  String get playbackFailDlnaSearch;

  /// No description provided for @playbackFailDlnaInterfaces.
  ///
  /// In en, this message translates to:
  /// **'Unable to read local network interfaces. Check your network connection.'**
  String get playbackFailDlnaInterfaces;

  /// No description provided for @playbackFailDlnaNoTvDanmaku.
  ///
  /// In en, this message translates to:
  /// **'The cast device does not support TV danmaku mode'**
  String get playbackFailDlnaNoTvDanmaku;

  /// No description provided for @playbackFailDlnaNoMediaUri.
  ///
  /// In en, this message translates to:
  /// **'No castable media address was found'**
  String get playbackFailDlnaNoMediaUri;

  /// No description provided for @playbackFailDlnaNoDanmakuControl.
  ///
  /// In en, this message translates to:
  /// **'The cast device does not support danmaku control'**
  String get playbackFailDlnaNoDanmakuControl;

  /// No description provided for @playbackFailDlnaConnect.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect to the cast device. Search again and retry.'**
  String get playbackFailDlnaConnect;

  /// No description provided for @playbackFailDlnaProtocol.
  ///
  /// In en, this message translates to:
  /// **'The cast device protocol is not supported'**
  String get playbackFailDlnaProtocol;

  /// No description provided for @playbackFailDlnaRejected.
  ///
  /// In en, this message translates to:
  /// **'The device did not accept the cast action. Check the playback status on the TV and try again.'**
  String get playbackFailDlnaRejected;

  /// No description provided for @playbackFailDlnaUnrecognized.
  ///
  /// In en, this message translates to:
  /// **'The cast device returned unrecognized data'**
  String get playbackFailDlnaUnrecognized;

  /// No description provided for @playbackFailDlnaBadAddress.
  ///
  /// In en, this message translates to:
  /// **'The cast device address is invalid'**
  String get playbackFailDlnaBadAddress;

  /// No description provided for @playbackFailDlnaTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The cast device response is too large'**
  String get playbackFailDlnaTooLarge;

  /// No description provided for @playbackFailDlnaRefused.
  ///
  /// In en, this message translates to:
  /// **'The cast device refused the action. Check the device status and try again.'**
  String get playbackFailDlnaRefused;

  /// No description provided for @playbackFailDlnaTimeout.
  ///
  /// In en, this message translates to:
  /// **'The cast device timed out. Check the TV\'s playback status and try again.'**
  String get playbackFailDlnaTimeout;

  /// No description provided for @playbackFailDlnaUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect to the cast device. Make sure it is on the same local network as this device.'**
  String get playbackFailDlnaUnreachable;

  /// No description provided for @playbackFailDlnaCancelled.
  ///
  /// In en, this message translates to:
  /// **'Casting action cancelled'**
  String get playbackFailDlnaCancelled;

  /// No description provided for @playbackFailCloudReport.
  ///
  /// In en, this message translates to:
  /// **'Cloud progress report failed'**
  String get playbackFailCloudReport;

  /// No description provided for @playbackFailPreviewClosing.
  ///
  /// In en, this message translates to:
  /// **'The video preview is still closing. Please try again shortly.'**
  String get playbackFailPreviewClosing;

  /// No description provided for @playbackFailPreviewRelease.
  ///
  /// In en, this message translates to:
  /// **'The video preview could not be released. Restart the app and try again.'**
  String get playbackFailPreviewRelease;

  /// No description provided for @playbackFailDolbyAfterSwitch.
  ///
  /// In en, this message translates to:
  /// **'Dolby audio opens after switching'**
  String get playbackFailDolbyAfterSwitch;

  /// No description provided for @playbackFailNoSeparateAudio.
  ///
  /// In en, this message translates to:
  /// **'This content has no separate audio track. Return to video playback.'**
  String get playbackFailNoSeparateAudio;

  /// No description provided for @playbackFailNoVideoUrl.
  ///
  /// In en, this message translates to:
  /// **'No video playback address was found'**
  String get playbackFailNoVideoUrl;

  /// No description provided for @playbackFailNoAudioTrack.
  ///
  /// In en, this message translates to:
  /// **'No on-demand audio track was found'**
  String get playbackFailNoAudioTrack;

  /// No description provided for @playbackFailContentServiceMissing.
  ///
  /// In en, this message translates to:
  /// **'Content playback service is not configured'**
  String get playbackFailContentServiceMissing;

  /// No description provided for @playbackFailMissingContent.
  ///
  /// In en, this message translates to:
  /// **'Playback content is missing'**
  String get playbackFailMissingContent;

  /// No description provided for @playbackFailOpenTimeout.
  ///
  /// In en, this message translates to:
  /// **'Timed out opening media'**
  String get playbackFailOpenTimeout;

  /// No description provided for @settingsActionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get settingsActionSave;

  /// No description provided for @settingsActionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get settingsActionClose;

  /// No description provided for @settingsActionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get settingsActionDone;

  /// No description provided for @settingsActionRestoreDefault.
  ///
  /// In en, this message translates to:
  /// **'Restore Default'**
  String get settingsActionRestoreDefault;

  /// No description provided for @settingsSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get settingsSaving;

  /// No description provided for @settingsAppIconTitle.
  ///
  /// In en, this message translates to:
  /// **'App Icon'**
  String get settingsAppIconTitle;

  /// No description provided for @settingsAppIconSwitchFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change the app icon. Please try again.'**
  String get settingsAppIconSwitchFailed;

  /// No description provided for @settingsAppIconBiliSail.
  ///
  /// In en, this message translates to:
  /// **'BiliSail'**
  String get settingsAppIconBiliSail;

  /// No description provided for @settingsAppIconBilibili.
  ///
  /// In en, this message translates to:
  /// **'Pink Little TV'**
  String get settingsAppIconBilibili;

  /// No description provided for @settingsAppIconLauncherHint.
  ///
  /// In en, this message translates to:
  /// **'Changes the launcher icon. The system may show a prompt, and the home screen may take a moment to refresh.'**
  String get settingsAppIconLauncherHint;

  /// No description provided for @settingsAppIconWindowsHint.
  ///
  /// In en, this message translates to:
  /// **'Changes the window icon. EXE/MSI installs also update the running taskbar entry and existing Start menu entries. For MSIX, the system decides the taskbar icon; the Start menu and pinned icons stay unchanged. Other shortcuts are unchanged.'**
  String get settingsAppIconWindowsHint;

  /// No description provided for @settingsAppIconWindowHint.
  ///
  /// In en, this message translates to:
  /// **'Changes the icon of the running window; the system decides the taskbar icon. Installers, existing shortcuts and pinned icons stay unchanged.'**
  String get settingsAppIconWindowHint;

  /// No description provided for @settingsAppIconDockHint.
  ///
  /// In en, this message translates to:
  /// **'Changes the running Dock icon and is reapplied after a restart. Finder and Launchpad icons stay unchanged.'**
  String get settingsAppIconDockHint;

  /// No description provided for @settingsAppIconRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'The icon couldn\'t be restored last time. Please choose an icon again.'**
  String get settingsAppIconRestoreFailed;

  /// No description provided for @settingsLogExportedTitle.
  ///
  /// In en, this message translates to:
  /// **'Logs Exported'**
  String get settingsLogExportedTitle;

  /// No description provided for @settingsLogExportedPath.
  ///
  /// In en, this message translates to:
  /// **'Archive saved to:\n{path}'**
  String settingsLogExportedPath(String path);

  /// No description provided for @settingsLogLocationCopied.
  ///
  /// In en, this message translates to:
  /// **'Location copied'**
  String get settingsLogLocationCopied;

  /// No description provided for @settingsLogCopyLocation.
  ///
  /// In en, this message translates to:
  /// **'Copy Location'**
  String get settingsLogCopyLocation;

  /// No description provided for @settingsLogExporting.
  ///
  /// In en, this message translates to:
  /// **'Exporting…'**
  String get settingsLogExporting;

  /// No description provided for @settingsLogExport.
  ///
  /// In en, this message translates to:
  /// **'Export Logs'**
  String get settingsLogExport;

  /// No description provided for @settingsLogExportFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export logs. Please try again later.'**
  String get settingsLogExportFailedRetry;

  /// No description provided for @settingsLogExportFailedLocation.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export logs. Check the save location or storage permission and try again.'**
  String get settingsLogExportFailedLocation;

  /// No description provided for @settingsLogExportFailedSpace.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export logs. Check the storage space and folder permissions and try again.'**
  String get settingsLogExportFailedSpace;

  /// No description provided for @settingsCdnTileTitle.
  ///
  /// In en, this message translates to:
  /// **'Video CDN'**
  String get settingsCdnTileTitle;

  /// No description provided for @settingsCdnTileCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current: {name} · Tap to choose and test speed'**
  String settingsCdnTileCurrent(String name);

  /// No description provided for @settingsCdnDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'CDN Routes and Speed Test'**
  String get settingsCdnDialogTitle;

  /// No description provided for @settingsCdnDialogHint.
  ///
  /// In en, this message translates to:
  /// **'Speed tests start automatically and use a little data. Each address reads at most 1 MiB and results are for reference only. Your choice applies the next time a playback source loads.'**
  String get settingsCdnDialogHint;

  /// No description provided for @settingsCdnTestingProgress.
  ///
  /// In en, this message translates to:
  /// **'Testing {completed}/{total}'**
  String settingsCdnTestingProgress(int completed, int total);

  /// No description provided for @settingsCdnWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting to test'**
  String get settingsCdnWaiting;

  /// No description provided for @settingsCdnStopTest.
  ///
  /// In en, this message translates to:
  /// **'Stop Test'**
  String get settingsCdnStopTest;

  /// No description provided for @settingsCdnRetest.
  ///
  /// In en, this message translates to:
  /// **'Test Again'**
  String get settingsCdnRetest;

  /// No description provided for @settingsCdnStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get settingsCdnStopped;

  /// No description provided for @settingsCdnTestStopped.
  ///
  /// In en, this message translates to:
  /// **'Speed test stopped'**
  String get settingsCdnTestStopped;

  /// No description provided for @settingsCdnFetchingSample.
  ///
  /// In en, this message translates to:
  /// **'Getting the test video…'**
  String get settingsCdnFetchingSample;

  /// No description provided for @settingsCdnUnsupportedRoute.
  ///
  /// In en, this message translates to:
  /// **'This video doesn\'t support this route'**
  String get settingsCdnUnsupportedRoute;

  /// No description provided for @settingsCdnTesting.
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get settingsCdnTesting;

  /// No description provided for @settingsCdnDone.
  ///
  /// In en, this message translates to:
  /// **'Speed test complete'**
  String get settingsCdnDone;

  /// No description provided for @settingsCdnAccountChanged.
  ///
  /// In en, this message translates to:
  /// **'Account changed. Please test again.'**
  String get settingsCdnAccountChanged;

  /// No description provided for @settingsCdnFailed.
  ///
  /// In en, this message translates to:
  /// **'Speed test failed. Please try again.'**
  String get settingsCdnFailed;

  /// No description provided for @settingsCdnNotTested.
  ///
  /// In en, this message translates to:
  /// **'Not tested'**
  String get settingsCdnNotTested;

  /// No description provided for @settingsCdnSampleFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get the test video. Please try again.'**
  String get settingsCdnSampleFailed;

  /// No description provided for @settingsCdnCancelled.
  ///
  /// In en, this message translates to:
  /// **'Speed test cancelled'**
  String get settingsCdnCancelled;

  /// No description provided for @settingsCdnUnsupportedUrl.
  ///
  /// In en, this message translates to:
  /// **'This test address isn\'t supported'**
  String get settingsCdnUnsupportedUrl;

  /// No description provided for @settingsCdnHttpUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable (HTTP {status})'**
  String settingsCdnHttpUnavailable(int status);

  /// No description provided for @settingsCdnNoVideoDataRoute.
  ///
  /// In en, this message translates to:
  /// **'This route returned no video data'**
  String get settingsCdnNoVideoDataRoute;

  /// No description provided for @settingsCdnInvalidSegment.
  ///
  /// In en, this message translates to:
  /// **'Invalid speed test segment response'**
  String get settingsCdnInvalidSegment;

  /// No description provided for @settingsCdnNoVideoData.
  ///
  /// In en, this message translates to:
  /// **'No video data received'**
  String get settingsCdnNoVideoData;

  /// No description provided for @settingsCdnRedirectFailed.
  ///
  /// In en, this message translates to:
  /// **'Speed test redirect failed'**
  String get settingsCdnRedirectFailed;

  /// No description provided for @settingsCdnTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out'**
  String get settingsCdnTimeout;

  /// No description provided for @settingsCdnConnectFailed.
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get settingsCdnConnectFailed;

  /// No description provided for @settingsCdnAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic (default)'**
  String get settingsCdnAutomatic;

  /// No description provided for @settingsCdnPreferRegular.
  ///
  /// In en, this message translates to:
  /// **'Prefer regular CDN'**
  String get settingsCdnPreferRegular;

  /// No description provided for @settingsCdnPreferTencent.
  ///
  /// In en, this message translates to:
  /// **'Prefer Tencent Cloud'**
  String get settingsCdnPreferTencent;

  /// No description provided for @settingsCdnPreferHuawei.
  ///
  /// In en, this message translates to:
  /// **'Prefer Huawei Cloud'**
  String get settingsCdnPreferHuawei;

  /// No description provided for @settingsCdnPreferAlibaba.
  ///
  /// In en, this message translates to:
  /// **'Prefer Alibaba Cloud'**
  String get settingsCdnPreferAlibaba;

  /// No description provided for @settingsCdnPreferBaidu.
  ///
  /// In en, this message translates to:
  /// **'Prefer Baidu Cloud'**
  String get settingsCdnPreferBaidu;

  /// No description provided for @settingsCdnNodeAlibaba.
  ///
  /// In en, this message translates to:
  /// **'{node} (Alibaba Cloud)'**
  String settingsCdnNodeAlibaba(String node);

  /// No description provided for @settingsCdnNodeTencent.
  ///
  /// In en, this message translates to:
  /// **'{node} (Tencent Cloud)'**
  String settingsCdnNodeTencent(String node);

  /// No description provided for @settingsCdnNodeTencentVod.
  ///
  /// In en, this message translates to:
  /// **'{node} (Tencent Cloud VOD)'**
  String settingsCdnNodeTencentVod(String node);

  /// No description provided for @settingsCdnNodeHuawei.
  ///
  /// In en, this message translates to:
  /// **'{node} (Huawei Cloud)'**
  String settingsCdnNodeHuawei(String node);

  /// No description provided for @settingsCdnNodeOverseas.
  ///
  /// In en, this message translates to:
  /// **'{node} (Overseas)'**
  String settingsCdnNodeOverseas(String node);

  /// No description provided for @settingsCdnNodeAlibabaOverseas.
  ///
  /// In en, this message translates to:
  /// **'{node} (Alibaba Cloud Overseas)'**
  String settingsCdnNodeAlibabaOverseas(String node);

  /// No description provided for @settingsCdnNodeTencentOverseas.
  ///
  /// In en, this message translates to:
  /// **'{node} (Tencent Cloud Overseas)'**
  String settingsCdnNodeTencentOverseas(String node);

  /// No description provided for @settingsCdnNodeHuaweiOverseas.
  ///
  /// In en, this message translates to:
  /// **'{node} (Huawei Cloud Overseas)'**
  String settingsCdnNodeHuaweiOverseas(String node);

  /// No description provided for @settingsCdnNodeBilibiliOverseas.
  ///
  /// In en, this message translates to:
  /// **'{node} (Bilibili Overseas)'**
  String settingsCdnNodeBilibiliOverseas(String node);

  /// No description provided for @settingsPlaybackCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback Cache Size'**
  String get settingsPlaybackCacheTitle;

  /// No description provided for @settingsPlaybackCacheSummary.
  ///
  /// In en, this message translates to:
  /// **'On-demand ahead {videoForward} MiB · behind {videoBackward} MiB\nLive ahead {liveForward} MiB'**
  String settingsPlaybackCacheSummary(
    int videoForward,
    int videoBackward,
    int liveForward,
  );

  /// No description provided for @settingsPlaybackCacheVideoForward.
  ///
  /// In en, this message translates to:
  /// **'On-demand Forward Cache'**
  String get settingsPlaybackCacheVideoForward;

  /// No description provided for @settingsPlaybackCacheVideoBackward.
  ///
  /// In en, this message translates to:
  /// **'On-demand Backward Cache'**
  String get settingsPlaybackCacheVideoBackward;

  /// No description provided for @settingsPlaybackCacheLiveForward.
  ///
  /// In en, this message translates to:
  /// **'Live Forward Cache'**
  String get settingsPlaybackCacheLiveForward;

  /// No description provided for @settingsPlaybackCacheRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from {min} to {max}'**
  String settingsPlaybackCacheRange(int min, int max);

  /// No description provided for @settingsPlaybackModePause.
  ///
  /// In en, this message translates to:
  /// **'Pause After Ending'**
  String get settingsPlaybackModePause;

  /// No description provided for @settingsPlaybackModeContinuous.
  ///
  /// In en, this message translates to:
  /// **'Continuous Play'**
  String get settingsPlaybackModeContinuous;

  /// No description provided for @settingsPlaybackModeListLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop List'**
  String get settingsPlaybackModeListLoop;

  /// No description provided for @settingsPlaybackModeSingleLoop.
  ///
  /// In en, this message translates to:
  /// **'Loop Single'**
  String get settingsPlaybackModeSingleLoop;

  /// No description provided for @settingsAudioLossless.
  ///
  /// In en, this message translates to:
  /// **'Hi-Res / FLAC Lossless'**
  String get settingsAudioLossless;

  /// No description provided for @settingsAudioDolby.
  ///
  /// In en, this message translates to:
  /// **'Dolby Audio'**
  String get settingsAudioDolby;

  /// No description provided for @settingsAudioDefaultLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} (default)'**
  String settingsAudioDefaultLabel(String label);

  /// No description provided for @settingsLiveStreamAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic (API order)'**
  String get settingsLiveStreamAutomatic;

  /// No description provided for @settingsDolbyVision.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision'**
  String get settingsDolbyVision;

  /// No description provided for @settingsDolby.
  ///
  /// In en, this message translates to:
  /// **'Dolby'**
  String get settingsDolby;

  /// No description provided for @settingsLiveQualityNetwork.
  ///
  /// In en, this message translates to:
  /// **'Follow network (default)'**
  String get settingsLiveQualityNetwork;

  /// No description provided for @settingsLiveQualityAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get settingsLiveQualityAuto;

  /// No description provided for @settingsLiveQualitySmooth.
  ///
  /// In en, this message translates to:
  /// **'Smooth'**
  String get settingsLiveQualitySmooth;

  /// No description provided for @settingsLiveQualityHd.
  ///
  /// In en, this message translates to:
  /// **'HD'**
  String get settingsLiveQualityHd;

  /// No description provided for @settingsLiveQualityUhd.
  ///
  /// In en, this message translates to:
  /// **'Ultra HD'**
  String get settingsLiveQualityUhd;

  /// No description provided for @settingsLiveQualityBluRay.
  ///
  /// In en, this message translates to:
  /// **'Blu-ray'**
  String get settingsLiveQualityBluRay;

  /// No description provided for @settingsLiveQualityOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get settingsLiveQualityOriginal;

  /// No description provided for @settingsAudioDriverHintAuto.
  ///
  /// In en, this message translates to:
  /// **'Tries OpenSL ES, AAudio and AudioTrack in order.'**
  String get settingsAudioDriverHintAuto;

  /// No description provided for @settingsAudioDriverHintOpenSl.
  ///
  /// In en, this message translates to:
  /// **'Always uses OpenSL ES; you can adjust the performance mode below.'**
  String get settingsAudioDriverHintOpenSl;

  /// No description provided for @settingsAudioDriverHintAAudio.
  ///
  /// In en, this message translates to:
  /// **'Always uses Android\'s native AAudio output.'**
  String get settingsAudioDriverHintAAudio;

  /// No description provided for @settingsAudioDriverHintAudioTrack.
  ///
  /// In en, this message translates to:
  /// **'Always uses the system AudioTrack output.'**
  String get settingsAudioDriverHintAudioTrack;

  /// No description provided for @settingsAudioModeHintLatency.
  ///
  /// In en, this message translates to:
  /// **'Prioritizes low latency; system audio effects may be limited.'**
  String get settingsAudioModeHintLatency;

  /// No description provided for @settingsAudioModeHintNone.
  ///
  /// In en, this message translates to:
  /// **'Allows device audio effects; try this if the speaker lacks bass.'**
  String get settingsAudioModeHintNone;

  /// No description provided for @settingsAudioModeHintLatencyEffects.
  ///
  /// In en, this message translates to:
  /// **'Balances low latency and system audio effects, depending on device support.'**
  String get settingsAudioModeHintLatencyEffects;

  /// No description provided for @settingsAudioModeHintPowerSaving.
  ///
  /// In en, this message translates to:
  /// **'Prioritizes power saving and allows system audio effects.'**
  String get settingsAudioModeHintPowerSaving;

  /// No description provided for @settingsAudioModeHintInactive.
  ///
  /// In en, this message translates to:
  /// **'Only applies when OpenSL ES is actually used.'**
  String get settingsAudioModeHintInactive;

  /// No description provided for @settingsShortcutActionPlayPause.
  ///
  /// In en, this message translates to:
  /// **'Play / Pause'**
  String get settingsShortcutActionPlayPause;

  /// No description provided for @settingsShortcutActionFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Toggle Fullscreen'**
  String get settingsShortcutActionFullscreen;

  /// No description provided for @settingsShortcutActionExitFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Exit Fullscreen'**
  String get settingsShortcutActionExitFullscreen;

  /// No description provided for @settingsShortcutActionFullWindow.
  ///
  /// In en, this message translates to:
  /// **'Collapse / Expand Video Info'**
  String get settingsShortcutActionFullWindow;

  /// No description provided for @settingsShortcutActionSeekBack.
  ///
  /// In en, this message translates to:
  /// **'Rewind'**
  String get settingsShortcutActionSeekBack;

  /// No description provided for @settingsShortcutActionSeekForward.
  ///
  /// In en, this message translates to:
  /// **'Forward (hold for temporary speed)'**
  String get settingsShortcutActionSeekForward;

  /// No description provided for @settingsShortcutActionSeekLarge.
  ///
  /// In en, this message translates to:
  /// **'Forward 90 Seconds'**
  String get settingsShortcutActionSeekLarge;

  /// No description provided for @settingsShortcutActionVolumeUp.
  ///
  /// In en, this message translates to:
  /// **'Volume Up'**
  String get settingsShortcutActionVolumeUp;

  /// No description provided for @settingsShortcutActionVolumeDown.
  ///
  /// In en, this message translates to:
  /// **'Volume Down'**
  String get settingsShortcutActionVolumeDown;

  /// No description provided for @settingsShortcutActionVolumeUpTen.
  ///
  /// In en, this message translates to:
  /// **'Volume Up 10%'**
  String get settingsShortcutActionVolumeUpTen;

  /// No description provided for @settingsShortcutActionVolumeDownTen.
  ///
  /// In en, this message translates to:
  /// **'Volume Down 10%'**
  String get settingsShortcutActionVolumeDownTen;

  /// No description provided for @settingsShortcutActionMute.
  ///
  /// In en, this message translates to:
  /// **'Mute / Unmute'**
  String get settingsShortcutActionMute;

  /// No description provided for @settingsShortcutActionDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Show / Hide Danmaku'**
  String get settingsShortcutActionDanmaku;

  /// No description provided for @settingsShortcutActionComposeDanmaku.
  ///
  /// In en, this message translates to:
  /// **'Type / Send Danmaku'**
  String get settingsShortcutActionComposeDanmaku;

  /// No description provided for @settingsShortcutActionSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Turn Subtitles On / Off'**
  String get settingsShortcutActionSubtitles;

  /// No description provided for @settingsShortcutActionSlower.
  ///
  /// In en, this message translates to:
  /// **'Slower Playback'**
  String get settingsShortcutActionSlower;

  /// No description provided for @settingsShortcutActionFaster.
  ///
  /// In en, this message translates to:
  /// **'Faster Playback'**
  String get settingsShortcutActionFaster;

  /// No description provided for @settingsShortcutActionToggleRate.
  ///
  /// In en, this message translates to:
  /// **'Toggle 1x / 2x Speed'**
  String get settingsShortcutActionToggleRate;

  /// No description provided for @settingsShortcutActionNormalRate.
  ///
  /// In en, this message translates to:
  /// **'Set Speed to 1x'**
  String get settingsShortcutActionNormalRate;

  /// No description provided for @settingsShortcutActionDoubleRate.
  ///
  /// In en, this message translates to:
  /// **'Set Speed to 2x'**
  String get settingsShortcutActionDoubleRate;

  /// No description provided for @settingsShortcutActionPreviousPart.
  ///
  /// In en, this message translates to:
  /// **'Previous Part'**
  String get settingsShortcutActionPreviousPart;

  /// No description provided for @settingsShortcutActionNextPart.
  ///
  /// In en, this message translates to:
  /// **'Next Part'**
  String get settingsShortcutActionNextPart;

  /// No description provided for @settingsShortcutActionLikeVideo.
  ///
  /// In en, this message translates to:
  /// **'Like / Unlike Video'**
  String get settingsShortcutActionLikeVideo;

  /// No description provided for @settingsShortcutActionCoinVideo.
  ///
  /// In en, this message translates to:
  /// **'Give Coins to Video'**
  String get settingsShortcutActionCoinVideo;

  /// No description provided for @settingsShortcutActionFavoriteVideo.
  ///
  /// In en, this message translates to:
  /// **'Favorite Video'**
  String get settingsShortcutActionFavoriteVideo;

  /// No description provided for @settingsShortcutActionShareVideo.
  ///
  /// In en, this message translates to:
  /// **'Share Video (Copy Link)'**
  String get settingsShortcutActionShareVideo;

  /// No description provided for @settingsShortcutActionToggleVideoDescription.
  ///
  /// In en, this message translates to:
  /// **'Expand / Collapse Video Description'**
  String get settingsShortcutActionToggleVideoDescription;

  /// No description provided for @settingsShortcutActionToggleVideoComments.
  ///
  /// In en, this message translates to:
  /// **'Open / Close Video Comments'**
  String get settingsShortcutActionToggleVideoComments;

  /// No description provided for @settingsShortcutActionPreviousPlayback.
  ///
  /// In en, this message translates to:
  /// **'Previous in Playback History'**
  String get settingsShortcutActionPreviousPlayback;

  /// No description provided for @settingsShortcutActionNextPlayback.
  ///
  /// In en, this message translates to:
  /// **'Next in Playback History'**
  String get settingsShortcutActionNextPlayback;

  /// No description provided for @settingsShortcutActionReturnToBrowser.
  ///
  /// In en, this message translates to:
  /// **'Return to Browsing from Playback'**
  String get settingsShortcutActionReturnToBrowser;

  /// No description provided for @settingsShortcutActionSwitchPlaybackWindow.
  ///
  /// In en, this message translates to:
  /// **'Switch Between Browse and Playback Windows'**
  String get settingsShortcutActionSwitchPlaybackWindow;

  /// No description provided for @settingsShortcutActionToggleMaximized.
  ///
  /// In en, this message translates to:
  /// **'Maximize / Restore Window'**
  String get settingsShortcutActionToggleMaximized;

  /// No description provided for @settingsShortcutActionToggleMiniPlayer.
  ///
  /// In en, this message translates to:
  /// **'Enter / Exit Mini Player'**
  String get settingsShortcutActionToggleMiniPlayer;

  /// No description provided for @settingsShortcutActionToggleSidebar.
  ///
  /// In en, this message translates to:
  /// **'Collapse / Expand Sidebar'**
  String get settingsShortcutActionToggleSidebar;

  /// No description provided for @settingsShortcutActionBossKey.
  ///
  /// In en, this message translates to:
  /// **'Boss Key'**
  String get settingsShortcutActionBossKey;

  /// No description provided for @settingsShortcutActionNewTab.
  ///
  /// In en, this message translates to:
  /// **'New Browse Tab'**
  String get settingsShortcutActionNewTab;

  /// No description provided for @settingsShortcutActionCloseTab.
  ///
  /// In en, this message translates to:
  /// **'Close Current Tab'**
  String get settingsShortcutActionCloseTab;

  /// No description provided for @settingsShortcutActionNextTab.
  ///
  /// In en, this message translates to:
  /// **'Switch to Next Tab'**
  String get settingsShortcutActionNextTab;

  /// No description provided for @settingsShortcutActionPreviousTab.
  ///
  /// In en, this message translates to:
  /// **'Switch to Previous Tab'**
  String get settingsShortcutActionPreviousTab;

  /// No description provided for @settingsShortcutActionRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh Current Page'**
  String get settingsShortcutActionRefresh;

  /// No description provided for @settingsUpdateTimeout.
  ///
  /// In en, this message translates to:
  /// **'Update check timed out. Please try again later.'**
  String get settingsUpdateTimeout;

  /// No description provided for @settingsUpdateFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check for updates. Please try again later.'**
  String get settingsUpdateFailedRetry;

  /// No description provided for @settingsUpdateFailedNetwork.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check for updates. Please check your network connection.'**
  String get settingsUpdateFailedNetwork;

  /// No description provided for @settingsUpdateCancelled.
  ///
  /// In en, this message translates to:
  /// **'Update check cancelled'**
  String get settingsUpdateCancelled;

  /// No description provided for @settingsUpdateRateLimited.
  ///
  /// In en, this message translates to:
  /// **'GitHub requests are limited. Please try again later.'**
  String get settingsUpdateRateLimited;

  /// No description provided for @settingsUpdateInfoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get update info from GitHub'**
  String get settingsUpdateInfoUnavailable;

  /// No description provided for @settingsUpdateInfoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The update info exceeds the size limit'**
  String get settingsUpdateInfoTooLarge;

  /// No description provided for @settingsUpdateInfoInvalid.
  ///
  /// In en, this message translates to:
  /// **'The update info has an unexpected format'**
  String get settingsUpdateInfoInvalid;

  /// No description provided for @settingsUpdateGithubInfoInvalid.
  ///
  /// In en, this message translates to:
  /// **'The GitHub update info has an unexpected format'**
  String get settingsUpdateGithubInfoInvalid;

  /// No description provided for @settingsUpdateNotesTruncated.
  ///
  /// In en, this message translates to:
  /// **'{notes}\n…See the Release page for the full notes'**
  String settingsUpdateNotesTruncated(String notes);

  /// No description provided for @settingsUpdateBuildVersionInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid build version format'**
  String get settingsUpdateBuildVersionInvalid;

  /// No description provided for @settingsUpdateVersionUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the current app version'**
  String get settingsUpdateVersionUnreadable;

  /// No description provided for @settingsUpdateSaveDateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the update check date'**
  String get settingsUpdateSaveDateFailed;

  /// No description provided for @settingsUpdatePromptSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the update reminder record'**
  String get settingsUpdatePromptSaveFailed;

  /// No description provided for @settingsUpdateNewVersion.
  ///
  /// In en, this message translates to:
  /// **'New version {version} available'**
  String settingsUpdateNewVersion(String version);

  /// No description provided for @settingsUpdateNoRelease.
  ///
  /// In en, this message translates to:
  /// **'No releases published yet'**
  String get settingsUpdateNoRelease;

  /// No description provided for @settingsUpdateNoStableRelease.
  ///
  /// In en, this message translates to:
  /// **'No stable releases published yet'**
  String get settingsUpdateNoStableRelease;

  /// No description provided for @settingsUpdateLatest.
  ///
  /// In en, this message translates to:
  /// **'You\'re on the latest version ({version})'**
  String settingsUpdateLatest(String version);

  /// No description provided for @settingsUpdatePreview.
  ///
  /// In en, this message translates to:
  /// **'This is a preview version; features are still being refined.'**
  String get settingsUpdatePreview;

  /// No description provided for @settingsUpdateNotesEmpty.
  ///
  /// In en, this message translates to:
  /// **'A new version has been released. Visit the Release page for details and downloads.'**
  String get settingsUpdateNotesEmpty;

  /// No description provided for @settingsUpdateImageFailed.
  ///
  /// In en, this message translates to:
  /// **'Image failed to load'**
  String get settingsUpdateImageFailed;

  /// No description provided for @settingsUpdateLater.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get settingsUpdateLater;

  /// No description provided for @settingsUpdateOpenRelease.
  ///
  /// In en, this message translates to:
  /// **'Go to Release'**
  String get settingsUpdateOpenRelease;

  /// No description provided for @settingsUpdateBrowserFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the browser. Please try again later.'**
  String get settingsUpdateBrowserFailed;

  /// No description provided for @settingsUpdateBrowserFailedAbout.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the browser. See the GitHub address on the About page.'**
  String get settingsUpdateBrowserFailedAbout;

  /// No description provided for @settingsListSeparator.
  ///
  /// In en, this message translates to:
  /// **', '**
  String get settingsListSeparator;

  /// No description provided for @settingsSecondsSuffix.
  ///
  /// In en, this message translates to:
  /// **' s'**
  String get settingsSecondsSuffix;

  /// No description provided for @settingsRecommendSource.
  ///
  /// In en, this message translates to:
  /// **'Recommendation Source'**
  String get settingsRecommendSource;

  /// No description provided for @settingsRecommendSourceWeb.
  ///
  /// In en, this message translates to:
  /// **'Web Recommendations'**
  String get settingsRecommendSourceWeb;

  /// No description provided for @settingsRecommendSourceApp.
  ///
  /// In en, this message translates to:
  /// **'App Recommendations'**
  String get settingsRecommendSourceApp;

  /// No description provided for @settingsRecommendSourceDesktop.
  ///
  /// In en, this message translates to:
  /// **'Desktop / PC'**
  String get settingsRecommendSourceDesktop;

  /// No description provided for @settingsRecommendFeaturedSource.
  ///
  /// In en, this message translates to:
  /// **'Featured Video Feed Source'**
  String get settingsRecommendFeaturedSource;

  /// No description provided for @settingsRecommendFeaturedAuto.
  ///
  /// In en, this message translates to:
  /// **'Follow Platform'**
  String get settingsRecommendFeaturedAuto;

  /// No description provided for @settingsRecommendFeaturedDesktop.
  ///
  /// In en, this message translates to:
  /// **'Desktop Featured API'**
  String get settingsRecommendFeaturedDesktop;

  /// No description provided for @settingsRecommendFeaturedMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile Story API'**
  String get settingsRecommendFeaturedMobile;

  /// No description provided for @settingsRecommendStoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Home Story Cards in Swipe Mode'**
  String get settingsRecommendStoryTitle;

  /// No description provided for @settingsRecommendStoryDescription.
  ///
  /// In en, this message translates to:
  /// **'On Android and iOS, when turned off, tapping a Home Story card opens the regular video details.'**
  String get settingsRecommendStoryDescription;

  /// No description provided for @settingsRecommendReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report Recommendation Card Impressions and Clicks'**
  String get settingsRecommendReportTitle;

  /// No description provided for @settingsRecommendReportDescription.
  ///
  /// In en, this message translates to:
  /// **'Sends Bilibili the cards you actually saw and clicked in Home recommendations, for recommendation feedback.'**
  String get settingsRecommendReportDescription;

  /// No description provided for @settingsRecommendKeepTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep Previous Home Recommendations on Refresh'**
  String get settingsRecommendKeepTitle;

  /// No description provided for @settingsRecommendKeepDescription.
  ///
  /// In en, this message translates to:
  /// **'After refreshing, new items come first and up to 200 items from before are kept.'**
  String get settingsRecommendKeepDescription;

  /// No description provided for @settingsRecommendMarkerTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Last-Seen Position Marker'**
  String get settingsRecommendMarkerTitle;

  /// No description provided for @settingsRecommendMarkerDescription.
  ///
  /// In en, this message translates to:
  /// **'Shows a marker between the new recommendations and the kept items.'**
  String get settingsRecommendMarkerDescription;

  /// No description provided for @settingsRecommendLikeRatio.
  ///
  /// In en, this message translates to:
  /// **'Minimum Like Ratio'**
  String get settingsRecommendLikeRatio;

  /// No description provided for @settingsRecommendLikeRatioHint.
  ///
  /// In en, this message translates to:
  /// **'Applies to recommended, popular, ranking, category and related videos with filtering enabled. Videos without like or play counts are not filtered by like ratio.'**
  String get settingsRecommendLikeRatioHint;

  /// No description provided for @settingsRecommendTitleKeywords.
  ///
  /// In en, this message translates to:
  /// **'Title Keyword Filter'**
  String get settingsRecommendTitleKeywords;

  /// No description provided for @settingsRecommendNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get settingsRecommendNotSet;

  /// No description provided for @settingsRecommendCategoryKeywords.
  ///
  /// In en, this message translates to:
  /// **'Category Keyword Filter'**
  String get settingsRecommendCategoryKeywords;

  /// No description provided for @settingsRecommendCategoryKeywordsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Not set; only videos that provide a category name are filtered'**
  String get settingsRecommendCategoryKeywordsEmpty;

  /// No description provided for @settingsRecommendMinDuration.
  ///
  /// In en, this message translates to:
  /// **'Minimum Video Duration'**
  String get settingsRecommendMinDuration;

  /// No description provided for @settingsRecommendDurationHint.
  ///
  /// In en, this message translates to:
  /// **'Applies only to recommendations and related videos with filtering enabled. Videos with unknown duration are not filtered.'**
  String get settingsRecommendDurationHint;

  /// No description provided for @settingsRecommendMinPlays.
  ///
  /// In en, this message translates to:
  /// **'Minimum Play Count'**
  String get settingsRecommendMinPlays;

  /// No description provided for @settingsRecommendFollowedExempt.
  ///
  /// In en, this message translates to:
  /// **'Exempt Followed Uploaders from Recommendation Filters'**
  String get settingsRecommendFollowedExempt;

  /// No description provided for @settingsRecommendFollowedExemptDescription.
  ///
  /// In en, this message translates to:
  /// **'When Home recommendations mark an uploader as followed, their videos are kept; other lists are still filtered by the rules.'**
  String get settingsRecommendFollowedExemptDescription;

  /// No description provided for @settingsRecommendFilterRelated.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters to Related Videos on Detail Pages'**
  String get settingsRecommendFilterRelated;

  /// No description provided for @settingsRecommendFilterRelatedDescription.
  ///
  /// In en, this message translates to:
  /// **'Affects only the related videos list; search, feed, history, favorites and downloads keep their original content.'**
  String get settingsRecommendFilterRelatedDescription;

  /// No description provided for @settingsRecommendFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Changing filters immediately re-filters loaded videos without refetching. Keywords match as plain text and ignore case.'**
  String get settingsRecommendFilterHint;

  /// No description provided for @settingsRecommendRestoreDefaults.
  ///
  /// In en, this message translates to:
  /// **'Restore Recommendation Defaults'**
  String get settingsRecommendRestoreDefaults;

  /// No description provided for @settingsRecommendUnlimited.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get settingsRecommendUnlimited;

  /// No description provided for @settingsRecommendCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get settingsRecommendCustom;

  /// No description provided for @settingsRecommendCustomTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom: {title}'**
  String settingsRecommendCustomTitle(String title);

  /// No description provided for @settingsRecommendCustomHelper.
  ///
  /// In en, this message translates to:
  /// **'0 means no limit, max {maximum}'**
  String settingsRecommendCustomHelper(int maximum);

  /// No description provided for @settingsRecommendCustomInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number from 0 to {maximum}'**
  String settingsRecommendCustomInvalid(int maximum);

  /// No description provided for @settingsRecommendKeywordsHelper.
  ///
  /// In en, this message translates to:
  /// **'One plain-text keyword per line, up to 32\nUp to 64 characters each; clear the field to turn this filter off'**
  String get settingsRecommendKeywordsHelper;

  /// No description provided for @settingsRecommendKeywordsTooMany.
  ///
  /// In en, this message translates to:
  /// **'Set at most 32 keywords'**
  String get settingsRecommendKeywordsTooMany;

  /// No description provided for @settingsRecommendKeywordTooLong.
  ///
  /// In en, this message translates to:
  /// **'Each keyword can have at most 64 characters'**
  String get settingsRecommendKeywordTooLong;

  /// No description provided for @settingsLayoutUnit.
  ///
  /// In en, this message translates to:
  /// **'logical px'**
  String get settingsLayoutUnit;

  /// No description provided for @settingsLayoutRange.
  ///
  /// In en, this message translates to:
  /// **'Range {min}–{max}'**
  String settingsLayoutRange(int min, int max);

  /// No description provided for @settingsLayoutEnterInteger.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number between {min} and {max}'**
  String settingsLayoutEnterInteger(int min, int max);

  /// No description provided for @settingsLayoutGridTitle.
  ///
  /// In en, this message translates to:
  /// **'Video Card Column Thresholds'**
  String get settingsLayoutGridTitle;

  /// No description provided for @settingsLayoutGridDefaultSummary.
  ///
  /// In en, this message translates to:
  /// **'Default rules: 2 columns from 300, 3 from 492, 4 from 1100'**
  String get settingsLayoutGridDefaultSummary;

  /// No description provided for @settingsLayoutGridCustomSummary.
  ///
  /// In en, this message translates to:
  /// **'Custom: 2 columns from {two}, 3 from {three}, 4 from {four}'**
  String settingsLayoutGridCustomSummary(int two, int three, int four);

  /// No description provided for @settingsLayoutGridDescription.
  ///
  /// In en, this message translates to:
  /// **'Drag the sliders to set the minimum width for entering 2–12 columns, based on the grid width after subtracting the sidebar and margins. Home, search and history update together; thresholds scale up with larger title text, and restoring defaults uses the original rules.'**
  String get settingsLayoutGridDescription;

  /// No description provided for @settingsLayoutColumnsFrom.
  ///
  /// In en, this message translates to:
  /// **'From {count} columns'**
  String settingsLayoutColumnsFrom(int count);

  /// No description provided for @settingsLayoutNavTitle.
  ///
  /// In en, this message translates to:
  /// **'Navigation Bar Auto-Switch Thresholds'**
  String get settingsLayoutNavTitle;

  /// No description provided for @settingsLayoutNavSummary.
  ///
  /// In en, this message translates to:
  /// **'Sidebar from {sidebar}, full sidebar from {expanded} logical pixels'**
  String settingsLayoutNavSummary(int sidebar, int expanded);

  /// No description provided for @settingsLayoutNavDescription.
  ///
  /// In en, this message translates to:
  /// **'Adjusts by the window width available inside the safe area. The first threshold switches between the bottom bar and sidebar when Navigation Bar Mode is “Automatic”; the second expands the full sidebar when Sidebar Style is “Follow window width”. The small-screen bottom bar protection on phones still applies.'**
  String get settingsLayoutNavDescription;

  /// No description provided for @settingsLayoutNavLabelBottomToSidebar.
  ///
  /// In en, this message translates to:
  /// **'Bottom bar → Sidebar'**
  String get settingsLayoutNavLabelBottomToSidebar;

  /// No description provided for @settingsLayoutNavLabelSidebarToFull.
  ///
  /// In en, this message translates to:
  /// **'Sidebar → Full sidebar'**
  String get settingsLayoutNavLabelSidebarToFull;

  /// No description provided for @settingsLayoutPlaybackTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback Side-by-Side Layout Threshold'**
  String get settingsLayoutPlaybackTitle;

  /// No description provided for @settingsLayoutPlaybackSummary.
  ///
  /// In en, this message translates to:
  /// **'{width} logical pixels (shared by video, anime and live rooms)'**
  String settingsLayoutPlaybackSummary(int width);

  /// No description provided for @settingsLayoutPlaybackDescription.
  ///
  /// In en, this message translates to:
  /// **'The side-by-side layout is used when the available width of the playback page reaches this value; otherwise the stacked layout is used.'**
  String get settingsLayoutPlaybackDescription;

  /// No description provided for @settingsLayoutPlaybackLabel.
  ///
  /// In en, this message translates to:
  /// **'Side-by-Side Layout Width'**
  String get settingsLayoutPlaybackLabel;

  /// No description provided for @settingsLayoutGridOrderError.
  ///
  /// In en, this message translates to:
  /// **'More columns need a larger switching threshold'**
  String get settingsLayoutGridOrderError;

  /// No description provided for @settingsGridEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Column Switch Widths'**
  String get settingsGridEditorTitle;

  /// No description provided for @settingsGridEditorScale.
  ///
  /// In en, this message translates to:
  /// **'Scale {maximum}'**
  String settingsGridEditorScale(int maximum);

  /// No description provided for @settingsGridEditorThresholdLabel.
  ///
  /// In en, this message translates to:
  /// **'Threshold from {columns} columns'**
  String settingsGridEditorThresholdLabel(int columns);

  /// No description provided for @settingsGridEditorValue.
  ///
  /// In en, this message translates to:
  /// **'{width} logical pixels'**
  String settingsGridEditorValue(int width);

  /// No description provided for @settingsGridEditorColumns.
  ///
  /// In en, this message translates to:
  /// **'{columns} columns'**
  String settingsGridEditorColumns(int columns);

  /// No description provided for @settingsGridEditorTooltip.
  ///
  /// In en, this message translates to:
  /// **'{columns} columns: from {width} logical pixels'**
  String settingsGridEditorTooltip(int columns, int width);

  /// No description provided for @settingsGridEditorExactLabel.
  ///
  /// In en, this message translates to:
  /// **'Exact width from {columns} columns'**
  String settingsGridEditorExactLabel(int columns);

  /// No description provided for @settingsGridEditorHelper.
  ///
  /// In en, this message translates to:
  /// **'Range {lower}–{upper}; sliders increase from left to right'**
  String settingsGridEditorHelper(int lower, int upper);

  /// No description provided for @settingsGridEditorHint.
  ///
  /// In en, this message translates to:
  /// **'Drag a slider to adjust, or select a column count first. Arrow keys adjust by 1; Shift + arrow keys adjust by 10.'**
  String get settingsGridEditorHint;

  /// No description provided for @settingsShortcutUnbound.
  ///
  /// In en, this message translates to:
  /// **'Unbound'**
  String get settingsShortcutUnbound;

  /// No description provided for @settingsShortcutMacLogoutHint.
  ///
  /// In en, this message translates to:
  /// **'{keys}\nSame as the macOS log-out shortcut; you can rebind it'**
  String settingsShortcutMacLogoutHint(String keys);

  /// No description provided for @settingsShortcutEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Shortcut'**
  String get settingsShortcutEdit;

  /// No description provided for @settingsShortcutEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable Shortcuts'**
  String get settingsShortcutEnable;

  /// No description provided for @settingsShortcutEnableDescription.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts work inside the app window. While typing, text editing is preserved; explicitly bound tab-switch combos, side buttons or Ctrl / Command close combos can still operate tabs. Dialogs isolate the layer beneath; image controls are not affected by the master switch.'**
  String get settingsShortcutEnableDescription;

  /// No description provided for @settingsShortcutIssueInvalid.
  ///
  /// In en, this message translates to:
  /// **'{action}: Invalid key bindings were disabled'**
  String settingsShortcutIssueInvalid(String action);

  /// No description provided for @settingsShortcutIssueConflict.
  ///
  /// In en, this message translates to:
  /// **'{key}: The conflicting key was disabled. Please set it again.'**
  String settingsShortcutIssueConflict(String key);

  /// No description provided for @settingsShortcutTabsAndPages.
  ///
  /// In en, this message translates to:
  /// **'Tabs and Pages'**
  String get settingsShortcutTabsAndPages;

  /// No description provided for @settingsShortcutPlaybackControls.
  ///
  /// In en, this message translates to:
  /// **'Playback Controls'**
  String get settingsShortcutPlaybackControls;

  /// No description provided for @settingsShortcutSeekStep.
  ///
  /// In en, this message translates to:
  /// **'Forward / Back Step (seconds)'**
  String get settingsShortcutSeekStep;

  /// No description provided for @settingsShortcutHoldDelay.
  ///
  /// In en, this message translates to:
  /// **'Hold Trigger Delay (ms)'**
  String get settingsShortcutHoldDelay;

  /// No description provided for @settingsShortcutSliderValue.
  ///
  /// In en, this message translates to:
  /// **'{label}: {value}'**
  String settingsShortcutSliderValue(String label, String value);

  /// No description provided for @settingsShortcutHoldRate.
  ///
  /// In en, this message translates to:
  /// **'Temporary Speed on Hold'**
  String get settingsShortcutHoldRate;

  /// No description provided for @settingsShortcutHoldRateDescription.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold the video, or hold the forward key; release to return to the original speed.'**
  String get settingsShortcutHoldRateDescription;

  /// No description provided for @settingsShortcutRestoreDefaults.
  ///
  /// In en, this message translates to:
  /// **'Restore Default Shortcuts'**
  String get settingsShortcutRestoreDefaults;

  /// No description provided for @settingsShortcutInvalidKeyName.
  ///
  /// In en, this message translates to:
  /// **'Invalid key name, for example Space, Ctrl+K, Command+K, MouseBack'**
  String get settingsShortcutInvalidKeyName;

  /// No description provided for @settingsShortcutConflictInvalidName.
  ///
  /// In en, this message translates to:
  /// **'{key} is not a valid key name'**
  String settingsShortcutConflictInvalidName(String key);

  /// No description provided for @settingsShortcutConflictInUse.
  ///
  /// In en, this message translates to:
  /// **'{key} is already used by {action}'**
  String settingsShortcutConflictInUse(String key, String action);

  /// No description provided for @settingsShortcutSaveFailedInactive.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save settings. Please try again; the current keys are not in effect yet.'**
  String get settingsShortcutSaveFailedInactive;

  /// No description provided for @settingsShortcutEditorHint.
  ///
  /// In en, this message translates to:
  /// **'Enter key names separated by commas; leave empty to unbind. Mouse side buttons are MouseBack / MouseForward; you can also use the record button.'**
  String get settingsShortcutEditorHint;

  /// No description provided for @settingsShortcutFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Shortcut'**
  String get settingsShortcutFieldLabel;

  /// No description provided for @settingsShortcutHintApple.
  ///
  /// In en, this message translates to:
  /// **'e.g. Command+W, MouseBack'**
  String get settingsShortcutHintApple;

  /// No description provided for @settingsShortcutHintDefault.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ctrl+W, MouseBack'**
  String get settingsShortcutHintDefault;

  /// No description provided for @settingsShortcutRecord.
  ///
  /// In en, this message translates to:
  /// **'Record Combination'**
  String get settingsShortcutRecord;

  /// No description provided for @settingsShortcutRecorderTitle.
  ///
  /// In en, this message translates to:
  /// **'Press a Key or Mouse Side Button'**
  String get settingsShortcutRecorderTitle;

  /// No description provided for @settingsShortcutRecorderPrompt.
  ///
  /// In en, this message translates to:
  /// **'Press a keyboard key or a mouse side button. Ctrl / Alt / Shift / Meta combinations are supported; side buttons can be recorded anywhere in the app client area.'**
  String get settingsShortcutRecorderPrompt;

  /// No description provided for @settingsShortcutRecorderRecognized.
  ///
  /// In en, this message translates to:
  /// **'Recognized {key}. Release the key to finish recording.'**
  String settingsShortcutRecorderRecognized(String key);

  /// No description provided for @settingsShortcutDiagnosticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Shortcut Diagnostics (this run)'**
  String get settingsShortcutDiagnosticsTitle;

  /// No description provided for @settingsShortcutDiagnosticsDescription.
  ///
  /// In en, this message translates to:
  /// **'Keeps up to 256 input and dispatch results. Text fields only record the protection reason. Cleared when turned off.'**
  String get settingsShortcutDiagnosticsDescription;

  /// No description provided for @settingsShortcutDiagnosticsCaptured.
  ///
  /// In en, this message translates to:
  /// **'{count} captured'**
  String settingsShortcutDiagnosticsCaptured(int count);

  /// No description provided for @settingsShortcutDiagnosticsInputProtected.
  ///
  /// In en, this message translates to:
  /// **'input protection'**
  String get settingsShortcutDiagnosticsInputProtected;

  /// No description provided for @settingsShortcutDiagnosticsFallback.
  ///
  /// In en, this message translates to:
  /// **'physical fallback'**
  String get settingsShortcutDiagnosticsFallback;

  /// No description provided for @settingsShortcutDiagnosticsLogical.
  ///
  /// In en, this message translates to:
  /// **'logical match'**
  String get settingsShortcutDiagnosticsLogical;

  /// No description provided for @settingsUsageNoticeThirdParty.
  ///
  /// In en, this message translates to:
  /// **'This app is a third-party Bilibili client. Videos, shows, live streams, courses and related content all come from Bilibili, and the app is not affiliated with the official service.'**
  String get settingsUsageNoticeThirdParty;

  /// No description provided for @settingsUsageNoticeLearning.
  ///
  /// In en, this message translates to:
  /// **'This program is for learning, exchange and programming research only.'**
  String get settingsUsageNoticeLearning;

  /// No description provided for @settingsUsageNoticeContact.
  ///
  /// In en, this message translates to:
  /// **'If it infringes your legal rights, please contact the developer promptly. We will handle it and remove the related content right away.'**
  String get settingsUsageNoticeContact;

  /// No description provided for @settingsRecommendSection.
  ///
  /// In en, this message translates to:
  /// **'Recommendation Settings'**
  String get settingsRecommendSection;

  /// No description provided for @settingsCacheImagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Cache Images'**
  String get settingsCacheImagesTitle;

  /// No description provided for @settingsCacheImagesDescription.
  ///
  /// In en, this message translates to:
  /// **'Shares the cover and avatar cache to reduce repeated loading when switching pages. When off, image cache reads and writes stop, and images already shown stay.'**
  String get settingsCacheImagesDescription;

  /// No description provided for @settingsPlaybackPinchShrinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Pinch to Shrink Video'**
  String get settingsPlaybackPinchShrinkTitle;

  /// No description provided for @settingsPlaybackPinchShrinkDescription.
  ///
  /// In en, this message translates to:
  /// **'Pinch to zoom and pan the picture; it can shrink to 0.75x and enlarge up to 2x'**
  String get settingsPlaybackPinchShrinkDescription;

  /// No description provided for @settingsPlaybackSwipeFullscreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Swipe in the Middle to Toggle Fullscreen'**
  String get settingsPlaybackSwipeFullscreenTitle;

  /// No description provided for @settingsPlaybackSwipeFullscreenDescription.
  ///
  /// In en, this message translates to:
  /// **'Touch the middle third of the video: swipe up to enter fullscreen, swipe down to exit'**
  String get settingsPlaybackSwipeFullscreenDescription;

  /// No description provided for @settingsPlaybackGestureReverseTitle.
  ///
  /// In en, this message translates to:
  /// **'Reverse Fullscreen Gesture'**
  String get settingsPlaybackGestureReverseTitle;

  /// No description provided for @settingsPlaybackGestureReverseDescription.
  ///
  /// In en, this message translates to:
  /// **'When on, swiping down in the middle enters fullscreen and swiping up exits'**
  String get settingsPlaybackGestureReverseDescription;

  /// No description provided for @settingsPlaybackSwipeAdjustTitle.
  ///
  /// In en, this message translates to:
  /// **'Swipe to Adjust Brightness and Volume'**
  String get settingsPlaybackSwipeAdjustTitle;

  /// No description provided for @settingsPlaybackSwipeAdjustDescription.
  ///
  /// In en, this message translates to:
  /// **'Works in both normal and fullscreen views: touch the left third to adjust brightness and the right third to adjust volume'**
  String get settingsPlaybackSwipeAdjustDescription;

  /// No description provided for @settingsPlaybackFeaturedOpacityTitle.
  ///
  /// In en, this message translates to:
  /// **'Featured / Swipe Page Background Opacity'**
  String get settingsPlaybackFeaturedOpacityTitle;

  /// No description provided for @settingsPlaybackCollapsedProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Bottom Progress Bar When Controls Are Hidden'**
  String get settingsPlaybackCollapsedProgressTitle;

  /// No description provided for @settingsPlaybackCollapsedProgressDescription.
  ///
  /// In en, this message translates to:
  /// **'While playing videos and shows, display a thin progress bar at the bottom of the picture'**
  String get settingsPlaybackCollapsedProgressDescription;

  /// No description provided for @settingsPlaybackDefaultCommentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Comments by Default on the Playback Page'**
  String get settingsPlaybackDefaultCommentsTitle;

  /// No description provided for @settingsPlaybackDefaultCommentsDescription.
  ///
  /// In en, this message translates to:
  /// **'Opening a video, show or course shows the comments first; when off, the description is shown by default'**
  String get settingsPlaybackDefaultCommentsDescription;

  /// No description provided for @settingsPlaybackAutoCollapseTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Collapse Playback Page Sidebar'**
  String get settingsPlaybackAutoCollapseTitle;

  /// No description provided for @settingsPlaybackAutoCollapseDescription.
  ///
  /// In en, this message translates to:
  /// **'Collapses the info on the right or below the picture when entering the playback page; you can expand it manually'**
  String get settingsPlaybackAutoCollapseDescription;

  /// No description provided for @settingsPlaybackAutoPlayTitle.
  ///
  /// In en, this message translates to:
  /// **'Autoplay'**
  String get settingsPlaybackAutoPlayTitle;

  /// No description provided for @settingsPlaybackAutoPlayDescription.
  ///
  /// In en, this message translates to:
  /// **'Starts playing after opening on-demand content; entering a new live room starts playback automatically'**
  String get settingsPlaybackAutoPlayDescription;

  /// No description provided for @settingsPlaybackAutoSkipTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Skip Official Intro / Outro'**
  String get settingsPlaybackAutoSkipTitle;

  /// No description provided for @settingsPlaybackAutoSkipDescription.
  ///
  /// In en, this message translates to:
  /// **'Applies to anime, Chinese animation and series, using the ranges provided by Bilibili. When SponsorBlock auto-skips intros / outros it also prefers the official ranges and uses SponsorBlock data when they are missing.'**
  String get settingsPlaybackAutoSkipDescription;

  /// No description provided for @settingsPlaybackBackgroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Background Playback'**
  String get settingsPlaybackBackgroundTitle;

  /// No description provided for @settingsPlaybackBackgroundDescription.
  ///
  /// In en, this message translates to:
  /// **'Lets mobile keep playing in the background; when off, playback pauses automatically in the background and must be resumed manually after returning'**
  String get settingsPlaybackBackgroundDescription;

  /// No description provided for @settingsPlaybackHoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Hover to Play on Cards'**
  String get settingsPlaybackHoverTitle;

  /// No description provided for @settingsPlaybackHoverDescription.
  ///
  /// In en, this message translates to:
  /// **'A muted preview plays while the mouse rests on a video or live card; turn it off to reduce resource and data usage'**
  String get settingsPlaybackHoverDescription;

  /// No description provided for @settingsPlaybackAudioOutput.
  ///
  /// In en, this message translates to:
  /// **'Audio Output'**
  String get settingsPlaybackAudioOutput;

  /// No description provided for @settingsPlaybackOpenSlMode.
  ///
  /// In en, this message translates to:
  /// **'OpenSL ES Performance Mode'**
  String get settingsPlaybackOpenSlMode;

  /// No description provided for @settingsPlaybackHighEnergyTitle.
  ///
  /// In en, this message translates to:
  /// **'High-Energy Progress Bar'**
  String get settingsPlaybackHighEnergyTitle;

  /// No description provided for @settingsPlaybackHighEnergyDescription.
  ///
  /// In en, this message translates to:
  /// **'Shows the video heat curve; chapters take priority when available'**
  String get settingsPlaybackHighEnergyDescription;

  /// No description provided for @settingsPlaybackModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback Mode'**
  String get settingsPlaybackModeTitle;

  /// No description provided for @settingsPlaybackModeDescription.
  ///
  /// In en, this message translates to:
  /// **'List loop plays parts, the play queue, a collection or the current show group in their original order. The Featured page always loops a single item.'**
  String get settingsPlaybackModeDescription;

  /// No description provided for @settingsPlaybackContinuousRelatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Continuously Play Related Videos'**
  String get settingsPlaybackContinuousRelatedTitle;

  /// No description provided for @settingsPlaybackContinuousRelatedDescription.
  ///
  /// In en, this message translates to:
  /// **'In continuous play mode, related videos keep playing after parts / collections finish; the play queue and shows still stop at the end'**
  String get settingsPlaybackContinuousRelatedDescription;

  /// No description provided for @settingsPlaybackConcurrentTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow Multiple Tabs to Play at Once'**
  String get settingsPlaybackConcurrentTitle;

  /// No description provided for @settingsPlaybackConcurrentDescription.
  ///
  /// In en, this message translates to:
  /// **'Only applies in multi-tab mode; when off, switching playback tabs pauses the other tabs'**
  String get settingsPlaybackConcurrentDescription;

  /// No description provided for @settingsPlaybackResumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Remember Playback Position'**
  String get settingsPlaybackResumeTitle;

  /// No description provided for @settingsPlaybackResumeDescription.
  ///
  /// In en, this message translates to:
  /// **'Resumes from the local record first, and uses cloud progress when there is no local record'**
  String get settingsPlaybackResumeDescription;

  /// No description provided for @settingsPlaybackDefaultQuality.
  ///
  /// In en, this message translates to:
  /// **'Default Video Quality'**
  String get settingsPlaybackDefaultQuality;

  /// No description provided for @settingsPlaybackDefaultQualityHint.
  ///
  /// In en, this message translates to:
  /// **'Chosen from the qualities the API reports as available; permission and source limits still apply'**
  String get settingsPlaybackDefaultQualityHint;

  /// No description provided for @settingsPlaybackDefaultLiveQuality.
  ///
  /// In en, this message translates to:
  /// **'Default Live Quality'**
  String get settingsPlaybackDefaultLiveQuality;

  /// No description provided for @settingsPlaybackLiveStream.
  ///
  /// In en, this message translates to:
  /// **'Live Stream Preference'**
  String get settingsPlaybackLiveStream;

  /// No description provided for @settingsPlaybackLiveStreamSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{preference}; you can choose and remember a combination on the live playback page'**
  String settingsPlaybackLiveStreamSubtitle(String preference);

  /// No description provided for @settingsPlaybackLiveStreamReset.
  ///
  /// In en, this message translates to:
  /// **'Restore Automatic'**
  String get settingsPlaybackLiveStreamReset;

  /// No description provided for @settingsPlaybackLiveStreamHint.
  ///
  /// In en, this message translates to:
  /// **'Applies to newly opened live rooms; automatic lets the server pick the quality, and permission and stream-source limits still apply. Manual choices in the current live room stay unchanged.'**
  String get settingsPlaybackLiveStreamHint;

  /// No description provided for @settingsPlaybackDefaultRate.
  ///
  /// In en, this message translates to:
  /// **'Default Playback Speed'**
  String get settingsPlaybackDefaultRate;

  /// No description provided for @settingsPlaybackDefaultRateHint.
  ///
  /// In en, this message translates to:
  /// **'The default speed is used at startup; when speed memory is off, every new video, part and episode uses this speed'**
  String get settingsPlaybackDefaultRateHint;

  /// No description provided for @settingsPlaybackRememberRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Remember Playback Speed'**
  String get settingsPlaybackRememberRateTitle;

  /// No description provided for @settingsPlaybackRememberRateDescription.
  ///
  /// In en, this message translates to:
  /// **'When on, later videos in this run inherit the speed you last picked manually; after restarting the app the default speed is used'**
  String get settingsPlaybackRememberRateDescription;

  /// No description provided for @settingsPlaybackRememberVolumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Remember Volume Globally'**
  String get settingsPlaybackRememberVolumeTitle;

  /// No description provided for @settingsPlaybackRememberVolumeDescription.
  ///
  /// In en, this message translates to:
  /// **'When on, the default volume is ignored and the last used volume is remembered, including after restarting the app'**
  String get settingsPlaybackRememberVolumeDescription;

  /// No description provided for @settingsPlaybackDefaultVolume.
  ///
  /// In en, this message translates to:
  /// **'Default Volume'**
  String get settingsPlaybackDefaultVolume;

  /// No description provided for @settingsPlaybackVolumeGlobalHint.
  ///
  /// In en, this message translates to:
  /// **'Global volume memory is on, so the default volume is not in effect for now; after turning it off, the app uses the default volume on next launch'**
  String get settingsPlaybackVolumeGlobalHint;

  /// No description provided for @settingsPlaybackVolumeDefaultHint.
  ///
  /// In en, this message translates to:
  /// **'The default volume is used at startup; after changing it on the playback page, later playback in this run inherits the new volume'**
  String get settingsPlaybackVolumeDefaultHint;

  /// No description provided for @settingsCdnSection.
  ///
  /// In en, this message translates to:
  /// **'CDN Routes'**
  String get settingsCdnSection;

  /// No description provided for @settingsCdnSectionHint.
  ///
  /// In en, this message translates to:
  /// **'Automatic follows the scheduling returned by the API; carrier preferences prefer the returned routes, or you can pick a specific CDN node. If a connection fails, the original backup address is tried.'**
  String get settingsCdnSectionHint;

  /// No description provided for @settingsCdnSectionScope.
  ///
  /// In en, this message translates to:
  /// **'Applies to videos, shows, courses and hover previews, and takes effect the next time a playback source loads.'**
  String get settingsCdnSectionScope;

  /// No description provided for @settingsCodecSection.
  ///
  /// In en, this message translates to:
  /// **'Video Codecs'**
  String get settingsCodecSection;

  /// No description provided for @settingsCodecDecoding.
  ///
  /// In en, this message translates to:
  /// **'Video Decoding'**
  String get settingsCodecDecoding;

  /// No description provided for @settingsCodecSoftware.
  ///
  /// In en, this message translates to:
  /// **'Software Decoding'**
  String get settingsCodecSoftware;

  /// No description provided for @settingsCodecHardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware Decoding (Preferred)'**
  String get settingsCodecHardware;

  /// No description provided for @settingsCodecHardwareHint.
  ///
  /// In en, this message translates to:
  /// **'Prefers hardware decoding and falls back to software decoding when the current codec is not supported.'**
  String get settingsCodecHardwareHint;

  /// No description provided for @settingsCodecSoftwareHint.
  ///
  /// In en, this message translates to:
  /// **'Uses media_kit for software decoding, which may increase CPU usage and power consumption.'**
  String get settingsCodecSoftwareHint;

  /// No description provided for @settingsCodecAndroidOutput.
  ///
  /// In en, this message translates to:
  /// **'Android Video Output'**
  String get settingsCodecAndroidOutput;

  /// No description provided for @settingsCodecRendered.
  ///
  /// In en, this message translates to:
  /// **'Compatible Rendering (Default)'**
  String get settingsCodecRendered;

  /// No description provided for @settingsCodecDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct Decoder Texture (Experimental)'**
  String get settingsCodecDirect;

  /// No description provided for @settingsCodecSoftwareOutputHint.
  ///
  /// In en, this message translates to:
  /// **'Software decoding uses compatible rendering; the saved output preference is restored after switching back to hardware decoding.'**
  String get settingsCodecSoftwareOutputHint;

  /// No description provided for @settingsCodecDirectHint.
  ///
  /// In en, this message translates to:
  /// **'Danmaku, subtitles and controls are kept. Direct output needs device hardware decoding support; HDR / Dolby Vision automatically use compatible rendering, and you can switch back if the picture misbehaves otherwise.'**
  String get settingsCodecDirectHint;

  /// No description provided for @settingsCodecScopeHint.
  ///
  /// In en, this message translates to:
  /// **'Decoding settings apply to videos, shows, live streams, courses, offline playback and hover previews, and take effect the next time a playback source is opened or reloaded.'**
  String get settingsCodecScopeHint;

  /// No description provided for @settingsCodecPreferredVideo.
  ///
  /// In en, this message translates to:
  /// **'Preferred Video Codec'**
  String get settingsCodecPreferredVideo;

  /// No description provided for @settingsCodecH264.
  ///
  /// In en, this message translates to:
  /// **'H.264 / AVC (Default)'**
  String get settingsCodecH264;

  /// No description provided for @settingsCodecDolbyVision.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision / dvh1'**
  String get settingsCodecDolbyVision;

  /// No description provided for @settingsCodecPreferredVideoHint.
  ///
  /// In en, this message translates to:
  /// **'For videos and shows: pick an available quality first, then the codec. Live streams choose protocol, format and codec separately on the playback page; the actual Dolby result depends on the device and output.'**
  String get settingsCodecPreferredVideoHint;

  /// No description provided for @settingsCodecPreferredAudio.
  ///
  /// In en, this message translates to:
  /// **'Preferred Audio Quality'**
  String get settingsCodecPreferredAudio;

  /// No description provided for @settingsCodecPreferredAudioHint.
  ///
  /// In en, this message translates to:
  /// **'Applies to videos and shows; the selected quality is preferred and falls back to regular AAC when missing. Takes effect the next time a playback source loads.'**
  String get settingsCodecPreferredAudioHint;

  /// No description provided for @settingsSubtitlesDefaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Subtitles by Default'**
  String get settingsSubtitlesDefaultTitle;

  /// No description provided for @settingsSubtitlesDefaultDescription.
  ///
  /// In en, this message translates to:
  /// **'Selects subtitles automatically when available'**
  String get settingsSubtitlesDefaultDescription;

  /// No description provided for @settingsSubtitleFontSize.
  ///
  /// In en, this message translates to:
  /// **'Subtitle Font Size'**
  String get settingsSubtitleFontSize;

  /// No description provided for @settingsSubtitleBackgroundOpacity.
  ///
  /// In en, this message translates to:
  /// **'Subtitle Background Opacity'**
  String get settingsSubtitleBackgroundOpacity;

  /// No description provided for @settingsSubtitleBottomPadding.
  ///
  /// In en, this message translates to:
  /// **'Subtitle Bottom Distance'**
  String get settingsSubtitleBottomPadding;

  /// No description provided for @settingsSponsorIntro.
  ///
  /// In en, this message translates to:
  /// **'When on, the current video\'s segments are queried from the third-party bsbsb.top without sending your account. By default it prompts manually with all categories selected; you can also turn it off or switch to auto-skip.'**
  String get settingsSponsorIntro;

  /// No description provided for @settingsSponsorMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get settingsSponsorMode;

  /// No description provided for @settingsSponsorModeDisabled.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsSponsorModeDisabled;

  /// No description provided for @settingsSponsorModeManual.
  ///
  /// In en, this message translates to:
  /// **'Manual Prompt'**
  String get settingsSponsorModeManual;

  /// No description provided for @settingsSponsorModeAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Auto-Skip'**
  String get settingsSponsorModeAutomatic;

  /// No description provided for @settingsSponsorBottomPadding.
  ///
  /// In en, this message translates to:
  /// **'Skip Button Bottom Distance'**
  String get settingsSponsorBottomPadding;

  /// No description provided for @settingsSponsorCategorySponsor.
  ///
  /// In en, this message translates to:
  /// **'Sponsor'**
  String get settingsSponsorCategorySponsor;

  /// No description provided for @settingsSponsorCategoryIntro.
  ///
  /// In en, this message translates to:
  /// **'Intro'**
  String get settingsSponsorCategoryIntro;

  /// No description provided for @settingsSponsorCategoryOutro.
  ///
  /// In en, this message translates to:
  /// **'Outro'**
  String get settingsSponsorCategoryOutro;

  /// No description provided for @settingsSponsorCategorySelfPromo.
  ///
  /// In en, this message translates to:
  /// **'Self-Promotion'**
  String get settingsSponsorCategorySelfPromo;

  /// No description provided for @settingsSponsorCategoryInteraction.
  ///
  /// In en, this message translates to:
  /// **'Interaction Reminder'**
  String get settingsSponsorCategoryInteraction;

  /// No description provided for @settingsSponsorCategoryPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get settingsSponsorCategoryPreview;

  /// No description provided for @settingsAboutPrerelease.
  ///
  /// In en, this message translates to:
  /// **'Check for Pre-release Updates'**
  String get settingsAboutPrerelease;

  /// No description provided for @settingsAboutPrereleaseDescription.
  ///
  /// In en, this message translates to:
  /// **'When on, both manual and automatic update checks include pre-release versions.'**
  String get settingsAboutPrereleaseDescription;

  /// No description provided for @settingsAboutTagline.
  ///
  /// In en, this message translates to:
  /// **'A cross-platform third-party Bilibili client focused on the viewing experience'**
  String get settingsAboutTagline;

  /// No description provided for @settingsAboutVersionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Version info is unavailable'**
  String get settingsAboutVersionUnavailable;

  /// No description provided for @settingsAboutVersionLoading.
  ///
  /// In en, this message translates to:
  /// **'Reading version…'**
  String get settingsAboutVersionLoading;

  /// No description provided for @settingsAboutBrowserFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the browser. Please copy the GitHub address and visit it.'**
  String get settingsAboutBrowserFailed;

  /// No description provided for @settingsAboutChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking for updates…'**
  String get settingsAboutChecking;

  /// No description provided for @settingsAboutCheckUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get settingsAboutCheckUpdates;

  /// No description provided for @settingsAboutAutoCheckHint.
  ///
  /// In en, this message translates to:
  /// **'Updates are checked automatically the first time the app opens each day, and each new version (including its build number) is announced automatically only once.'**
  String get settingsAboutAutoCheckHint;

  /// No description provided for @sharedAudioDriverAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Tries OpenSL ES, AAudio and AudioTrack in turn.'**
  String get sharedAudioDriverAutoHint;

  /// No description provided for @sharedAudioDriverOpenSlHint.
  ///
  /// In en, this message translates to:
  /// **'Always uses OpenSL ES. You can adjust the performance mode below.'**
  String get sharedAudioDriverOpenSlHint;

  /// No description provided for @sharedAudioDriverAAudioHint.
  ///
  /// In en, this message translates to:
  /// **'Always uses native Android AAudio output.'**
  String get sharedAudioDriverAAudioHint;

  /// No description provided for @sharedAudioDriverAudioTrackHint.
  ///
  /// In en, this message translates to:
  /// **'Always uses system AudioTrack output.'**
  String get sharedAudioDriverAudioTrackHint;

  /// No description provided for @sharedAudioModeLatencyHint.
  ///
  /// In en, this message translates to:
  /// **'Prefers low latency; system audio effects may be limited.'**
  String get sharedAudioModeLatencyHint;

  /// No description provided for @sharedAudioModeNoneHint.
  ///
  /// In en, this message translates to:
  /// **'Allows device audio effects. Try it if the speaker sounds thin on bass.'**
  String get sharedAudioModeNoneHint;

  /// No description provided for @sharedAudioModeLatencyEffectsHint.
  ///
  /// In en, this message translates to:
  /// **'Balances low latency and system effects, depending on device support.'**
  String get sharedAudioModeLatencyEffectsHint;

  /// No description provided for @sharedAudioModePowerSavingHint.
  ///
  /// In en, this message translates to:
  /// **'Prefers saving power and allows system effects.'**
  String get sharedAudioModePowerSavingHint;

  /// No description provided for @sharedAudioModeOpenSlOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Only applies when OpenSL ES is actually in use.'**
  String get sharedAudioModeOpenSlOnlyHint;

  /// No description provided for @sharedAudioOutputTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio output'**
  String get sharedAudioOutputTitle;

  /// No description provided for @sharedAudioOpenSlModeTitle.
  ///
  /// In en, this message translates to:
  /// **'OpenSL ES performance mode'**
  String get sharedAudioOpenSlModeTitle;

  /// No description provided for @sharedLevelBadge.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String sharedLevelBadge(int level);

  /// No description provided for @sharedVerifyPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal verification'**
  String get sharedVerifyPersonal;

  /// No description provided for @sharedVerifyOrganization.
  ///
  /// In en, this message translates to:
  /// **'Organization verification'**
  String get sharedVerifyOrganization;

  /// No description provided for @sharedUploaderBadge.
  ///
  /// In en, this message translates to:
  /// **'Uploader'**
  String get sharedUploaderBadge;

  /// No description provided for @sharedActionInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get sharedActionInProgress;

  /// No description provided for @sharedMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get sharedMoreActions;

  /// No description provided for @sharedPlaybackPlayNow.
  ///
  /// In en, this message translates to:
  /// **'Play now'**
  String get sharedPlaybackPlayNow;

  /// No description provided for @sharedPlaybackResume.
  ///
  /// In en, this message translates to:
  /// **'Resume playback'**
  String get sharedPlaybackResume;

  /// No description provided for @sharedPlaybackReplay.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get sharedPlaybackReplay;

  /// No description provided for @sharedBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get sharedBack;

  /// No description provided for @sharedBackToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get sharedBackToHome;

  /// No description provided for @sharedMorePlaybackOptions.
  ///
  /// In en, this message translates to:
  /// **'More playback options'**
  String get sharedMorePlaybackOptions;

  /// No description provided for @sharedCommentUnlike.
  ///
  /// In en, this message translates to:
  /// **'Unlike comment'**
  String get sharedCommentUnlike;

  /// No description provided for @sharedCommentLike.
  ///
  /// In en, this message translates to:
  /// **'Like comment'**
  String get sharedCommentLike;

  /// No description provided for @sharedReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get sharedReply;

  /// No description provided for @sharedReplyToComment.
  ///
  /// In en, this message translates to:
  /// **'Reply to comment'**
  String get sharedReplyToComment;

  /// No description provided for @sharedMoreCommentActions.
  ///
  /// In en, this message translates to:
  /// **'More comment actions'**
  String get sharedMoreCommentActions;

  /// No description provided for @sharedMentionSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to search users right now'**
  String get sharedMentionSearchFailed;

  /// No description provided for @sharedMentionUser.
  ///
  /// In en, this message translates to:
  /// **'@User'**
  String get sharedMentionUser;

  /// No description provided for @sharedMentionClose.
  ///
  /// In en, this message translates to:
  /// **'Close user picker'**
  String get sharedMentionClose;

  /// No description provided for @sharedMentionSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search username'**
  String get sharedMentionSearchHint;

  /// No description provided for @sharedErrorTapToRetry.
  ///
  /// In en, this message translates to:
  /// **'{error}. Tap to retry'**
  String sharedErrorTapToRetry(String error);

  /// No description provided for @sharedMentionNoUsers.
  ///
  /// In en, this message translates to:
  /// **'No users found. Try searching a username'**
  String get sharedMentionNoUsers;

  /// No description provided for @sharedConfirm.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get sharedConfirm;

  /// No description provided for @sharedSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get sharedSaving;

  /// No description provided for @sharedSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get sharedSaveImage;

  /// No description provided for @sharedCommentUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get sharedCommentUnpin;

  /// No description provided for @sharedCommentPin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get sharedCommentPin;

  /// No description provided for @sharedCommentCopyAll.
  ///
  /// In en, this message translates to:
  /// **'Copy all'**
  String get sharedCommentCopyAll;

  /// No description provided for @sharedCommentSave.
  ///
  /// In en, this message translates to:
  /// **'Save comment'**
  String get sharedCommentSave;

  /// No description provided for @sharedCommentReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get sharedCommentReport;

  /// No description provided for @sharedCommentDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get sharedCommentDelete;

  /// No description provided for @sharedCommentCopied.
  ///
  /// In en, this message translates to:
  /// **'Comment copied'**
  String get sharedCommentCopied;

  /// No description provided for @sharedCommentCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Copy failed. Please try again'**
  String get sharedCommentCopyFailed;

  /// No description provided for @sharedCommentReportSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Report submitted'**
  String get sharedCommentReportSubmitted;

  /// No description provided for @sharedCommentPinTitle.
  ///
  /// In en, this message translates to:
  /// **'Pin comment'**
  String get sharedCommentPinTitle;

  /// No description provided for @sharedCommentPinConfirm.
  ///
  /// In en, this message translates to:
  /// **'Pin this comment? Any existing uploader-pinned comment will be replaced.'**
  String get sharedCommentPinConfirm;

  /// No description provided for @sharedCommentUnpinned.
  ///
  /// In en, this message translates to:
  /// **'Unpinned'**
  String get sharedCommentUnpinned;

  /// No description provided for @sharedCommentPinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get sharedCommentPinned;

  /// No description provided for @sharedCommentDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete comment'**
  String get sharedCommentDeleteTitle;

  /// No description provided for @sharedCommentDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this comment by @{author}?\n\n{message}'**
  String sharedCommentDeleteConfirm(String author, String message);

  /// No description provided for @sharedCommentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Comment deleted'**
  String get sharedCommentDeleted;

  /// No description provided for @sharedReportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or ads'**
  String get sharedReportReasonSpam;

  /// No description provided for @sharedReportReasonFlooding.
  ///
  /// In en, this message translates to:
  /// **'Flooding'**
  String get sharedReportReasonFlooding;

  /// No description provided for @sharedReportReasonProvoking.
  ///
  /// In en, this message translates to:
  /// **'Provoking arguments'**
  String get sharedReportReasonProvoking;

  /// No description provided for @sharedReportReasonPersonalAttack.
  ///
  /// In en, this message translates to:
  /// **'Personal attacks'**
  String get sharedReportReasonPersonalAttack;

  /// No description provided for @sharedReportReasonPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy violation'**
  String get sharedReportReasonPrivacy;

  /// No description provided for @sharedReportReasonIllegal.
  ///
  /// In en, this message translates to:
  /// **'Illegal content'**
  String get sharedReportReasonIllegal;

  /// No description provided for @sharedReportReasonPornography.
  ///
  /// In en, this message translates to:
  /// **'Pornography'**
  String get sharedReportReasonPornography;

  /// No description provided for @sharedReportReasonVulgar.
  ///
  /// In en, this message translates to:
  /// **'Vulgar content'**
  String get sharedReportReasonVulgar;

  /// No description provided for @sharedReportReasonGamblingFraud.
  ///
  /// In en, this message translates to:
  /// **'Gambling or fraud'**
  String get sharedReportReasonGamblingFraud;

  /// No description provided for @sharedReportReasonIllegalLinks.
  ///
  /// In en, this message translates to:
  /// **'Illegal external links'**
  String get sharedReportReasonIllegalLinks;

  /// No description provided for @sharedReportReasonPoliticalRumor.
  ///
  /// In en, this message translates to:
  /// **'Political rumors'**
  String get sharedReportReasonPoliticalRumor;

  /// No description provided for @sharedReportReasonSocialRumor.
  ///
  /// In en, this message translates to:
  /// **'Rumors about social events'**
  String get sharedReportReasonSocialRumor;

  /// No description provided for @sharedReportReasonFalseInfo.
  ///
  /// In en, this message translates to:
  /// **'False information'**
  String get sharedReportReasonFalseInfo;

  /// No description provided for @sharedReportReasonSpoiler.
  ///
  /// In en, this message translates to:
  /// **'Spoilers'**
  String get sharedReportReasonSpoiler;

  /// No description provided for @sharedReportReasonIrrelevant.
  ///
  /// In en, this message translates to:
  /// **'Unrelated to the video'**
  String get sharedReportReasonIrrelevant;

  /// No description provided for @sharedReportReasonRaffle.
  ///
  /// In en, this message translates to:
  /// **'Rule-breaking giveaways'**
  String get sharedReportReasonRaffle;

  /// No description provided for @sharedReportReasonMinors.
  ///
  /// In en, this message translates to:
  /// **'Harmful to minors'**
  String get sharedReportReasonMinors;

  /// No description provided for @sharedReportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sharedReportReasonOther;

  /// No description provided for @sharedCommentReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report comment'**
  String get sharedCommentReportTitle;

  /// No description provided for @sharedReportReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get sharedReportReasonLabel;

  /// No description provided for @sharedReportDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Additional details (required)'**
  String get sharedReportDescriptionRequired;

  /// No description provided for @sharedReportDescriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Additional details (optional)'**
  String get sharedReportDescriptionOptional;

  /// No description provided for @sharedReportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get sharedReportSubmit;

  /// No description provided for @sharedCommentImageSaved.
  ///
  /// In en, this message translates to:
  /// **'Comment image saved to {path}'**
  String sharedCommentImageSaved(String path);

  /// No description provided for @sharedCommentImageSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save the comment image. Please try again later'**
  String get sharedCommentImageSaveFailed;

  /// No description provided for @sharedCommentVideoLink.
  ///
  /// In en, this message translates to:
  /// **'Video: {title}'**
  String sharedCommentVideoLink(String title);

  /// No description provided for @sharedCommentViewImage.
  ///
  /// In en, this message translates to:
  /// **'View comment image'**
  String get sharedCommentViewImage;

  /// No description provided for @sharedImageLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load image'**
  String get sharedImageLoadFailed;

  /// No description provided for @sharedCommentUploaderLiked.
  ///
  /// In en, this message translates to:
  /// **'Liked by the uploader'**
  String get sharedCommentUploaderLiked;

  /// No description provided for @sharedCommentUploaderReplied.
  ///
  /// In en, this message translates to:
  /// **'Replied by the uploader'**
  String get sharedCommentUploaderReplied;

  /// No description provided for @sharedCommentPinnedBadge.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get sharedCommentPinnedBadge;

  /// No description provided for @sharedCommentDecoration.
  ///
  /// In en, this message translates to:
  /// **'Comment decoration'**
  String get sharedCommentDecoration;

  /// No description provided for @sharedCommentDecorationFan.
  ///
  /// In en, this message translates to:
  /// **'{name}, fan number {number}'**
  String sharedCommentDecorationFan(String name, String number);

  /// No description provided for @sharedLoginFirst.
  ///
  /// In en, this message translates to:
  /// **'Please sign in first'**
  String get sharedLoginFirst;

  /// No description provided for @sharedCannotOpenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the browser. Please try again later'**
  String get sharedCannotOpenBrowser;

  /// No description provided for @sharedCommentImageReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to read the image. Please choose a JPG, PNG or GIF image again'**
  String get sharedCommentImageReadFailed;

  /// No description provided for @sharedPlayerNotReady.
  ///
  /// In en, this message translates to:
  /// **'The player is not ready yet'**
  String get sharedPlayerNotReady;

  /// No description provided for @sharedCommentsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No comment information'**
  String get sharedCommentsUnavailable;

  /// No description provided for @sharedCommentSortHot.
  ///
  /// In en, this message translates to:
  /// **'Hot'**
  String get sharedCommentSortHot;

  /// No description provided for @sharedCommentSortLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get sharedCommentSortLatest;

  /// No description provided for @sharedCommentCount.
  ///
  /// In en, this message translates to:
  /// **'{count} comments'**
  String sharedCommentCount(String count);

  /// No description provided for @sharedCommentsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh comments'**
  String get sharedCommentsRefresh;

  /// No description provided for @sharedBackToComments.
  ///
  /// In en, this message translates to:
  /// **'Back to comments'**
  String get sharedBackToComments;

  /// No description provided for @sharedCommentDetail.
  ///
  /// In en, this message translates to:
  /// **'Comment details'**
  String get sharedCommentDetail;

  /// No description provided for @sharedCommentAcknowledgeSend.
  ///
  /// In en, this message translates to:
  /// **'I have checked the result; allow sending again'**
  String get sharedCommentAcknowledgeSend;

  /// No description provided for @sharedReplyToUser.
  ///
  /// In en, this message translates to:
  /// **'Reply to @{author}'**
  String sharedReplyToUser(String author);

  /// No description provided for @sharedCancelReply.
  ///
  /// In en, this message translates to:
  /// **'Cancel reply'**
  String get sharedCancelReply;

  /// No description provided for @sharedCommentHintTop.
  ///
  /// In en, this message translates to:
  /// **'Post a friendly comment'**
  String get sharedCommentHintTop;

  /// No description provided for @sharedCommentHintReply.
  ///
  /// In en, this message translates to:
  /// **'Post a friendly reply'**
  String get sharedCommentHintReply;

  /// No description provided for @sharedCommentHintSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Sign in to join the conversation'**
  String get sharedCommentHintSignedOut;

  /// No description provided for @sharedRemoveImage.
  ///
  /// In en, this message translates to:
  /// **'Remove image {number}'**
  String sharedRemoveImage(int number);

  /// No description provided for @sharedCommentImagesRootOnly.
  ///
  /// In en, this message translates to:
  /// **'Images are only supported for top-level comments. Cancel the reply to post'**
  String get sharedCommentImagesRootOnly;

  /// No description provided for @sharedChooseEmoticon.
  ///
  /// In en, this message translates to:
  /// **'Choose emoticon'**
  String get sharedChooseEmoticon;

  /// No description provided for @sharedCommentAddImages.
  ///
  /// In en, this message translates to:
  /// **'Add images (up to 9, 10 MB each)'**
  String get sharedCommentAddImages;

  /// No description provided for @sharedInsertPlaybackTime.
  ///
  /// In en, this message translates to:
  /// **'Insert current playback time'**
  String get sharedInsertPlaybackTime;

  /// No description provided for @sharedSyncToFeed.
  ///
  /// In en, this message translates to:
  /// **'Sync to Feed'**
  String get sharedSyncToFeed;

  /// No description provided for @sharedPublish.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get sharedPublish;

  /// No description provided for @sharedSyncToFeedOnPublish.
  ///
  /// In en, this message translates to:
  /// **'Will also be shared to Feed when posted'**
  String get sharedSyncToFeedOnPublish;

  /// No description provided for @sharedCommentsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load comments right now'**
  String get sharedCommentsLoadFailed;

  /// No description provided for @sharedCommentsNoneDisplayable.
  ///
  /// In en, this message translates to:
  /// **'The current session returned no displayable comments'**
  String get sharedCommentsNoneDisplayable;

  /// No description provided for @sharedCommentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No comments yet. Start the conversation'**
  String get sharedCommentsEmpty;

  /// No description provided for @sharedCommentsLimitReached.
  ///
  /// In en, this message translates to:
  /// **'Showing 500 comments'**
  String get sharedCommentsLimitReached;

  /// No description provided for @sharedNoMore.
  ///
  /// In en, this message translates to:
  /// **'No more'**
  String get sharedNoMore;

  /// No description provided for @sharedOriginalComment.
  ///
  /// In en, this message translates to:
  /// **'Original comment'**
  String get sharedOriginalComment;

  /// No description provided for @sharedAllReplies.
  ///
  /// In en, this message translates to:
  /// **'All replies {count}'**
  String sharedAllReplies(int count);

  /// No description provided for @sharedRetryLoad.
  ///
  /// In en, this message translates to:
  /// **'Retry loading'**
  String get sharedRetryLoad;

  /// No description provided for @sharedLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get sharedLoadMore;

  /// No description provided for @sharedCommentEmoticons.
  ///
  /// In en, this message translates to:
  /// **'Comment emoticons'**
  String get sharedCommentEmoticons;

  /// No description provided for @sharedNoEmoticons.
  ///
  /// In en, this message translates to:
  /// **'No emoticons available'**
  String get sharedNoEmoticons;

  /// No description provided for @sharedNotPublic.
  ///
  /// In en, this message translates to:
  /// **'Not public yet'**
  String get sharedNotPublic;

  /// No description provided for @sharedViewAllReplies.
  ///
  /// In en, this message translates to:
  /// **'{count} replies ›'**
  String sharedViewAllReplies(int count);

  /// No description provided for @sharedColorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get sharedColorWhite;

  /// No description provided for @sharedColorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get sharedColorRed;

  /// No description provided for @sharedColorOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get sharedColorOrange;

  /// No description provided for @sharedColorAmber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get sharedColorAmber;

  /// No description provided for @sharedColorGoldenYellow.
  ///
  /// In en, this message translates to:
  /// **'Golden yellow'**
  String get sharedColorGoldenYellow;

  /// No description provided for @sharedColorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get sharedColorYellow;

  /// No description provided for @sharedColorYellowGreen.
  ///
  /// In en, this message translates to:
  /// **'Yellow-green'**
  String get sharedColorYellowGreen;

  /// No description provided for @sharedColorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get sharedColorGreen;

  /// No description provided for @sharedColorCyan.
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get sharedColorCyan;

  /// No description provided for @sharedColorIndigo.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get sharedColorIndigo;

  /// No description provided for @sharedColorLightBlue.
  ///
  /// In en, this message translates to:
  /// **'Light blue'**
  String get sharedColorLightBlue;

  /// No description provided for @sharedColorMagenta.
  ///
  /// In en, this message translates to:
  /// **'Magenta'**
  String get sharedColorMagenta;

  /// No description provided for @sharedColorDarkGray.
  ///
  /// In en, this message translates to:
  /// **'Dark gray'**
  String get sharedColorDarkGray;

  /// No description provided for @sharedColorGray.
  ///
  /// In en, this message translates to:
  /// **'Gray'**
  String get sharedColorGray;

  /// No description provided for @sharedColorPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get sharedColorPink;

  /// No description provided for @sharedColorGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get sharedColorGold;

  /// No description provided for @sharedColorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get sharedColorBlue;

  /// No description provided for @sharedDanmakuModeBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom'**
  String get sharedDanmakuModeBottom;

  /// No description provided for @sharedDanmakuModeTop.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get sharedDanmakuModeTop;

  /// No description provided for @sharedDanmakuModeScroll.
  ///
  /// In en, this message translates to:
  /// **'Scrolling'**
  String get sharedDanmakuModeScroll;

  /// No description provided for @sharedColorSemantics.
  ///
  /// In en, this message translates to:
  /// **'{label}, #{hex}'**
  String sharedColorSemantics(String label, String hex);

  /// No description provided for @sharedDanmakuColorful.
  ///
  /// In en, this message translates to:
  /// **'VIP colorful'**
  String get sharedDanmakuColorful;

  /// No description provided for @sharedDanmakuColorfulVipOnly.
  ///
  /// In en, this message translates to:
  /// **'VIP colorful (premium members only)'**
  String get sharedDanmakuColorfulVipOnly;

  /// No description provided for @sharedDanmakuSendStyle.
  ///
  /// In en, this message translates to:
  /// **'Danmaku style'**
  String get sharedDanmakuSendStyle;

  /// No description provided for @sharedDanmakuCloseStylePanel.
  ///
  /// In en, this message translates to:
  /// **'Close style panel'**
  String get sharedDanmakuCloseStylePanel;

  /// No description provided for @sharedDanmakuPosition.
  ///
  /// In en, this message translates to:
  /// **'Danmaku position'**
  String get sharedDanmakuPosition;

  /// No description provided for @sharedDanmakuColor.
  ///
  /// In en, this message translates to:
  /// **'Danmaku color'**
  String get sharedDanmakuColor;

  /// No description provided for @sharedDanmakuCustomColor.
  ///
  /// In en, this message translates to:
  /// **'Custom color'**
  String get sharedDanmakuCustomColor;

  /// No description provided for @sharedDanmakuColorCode.
  ///
  /// In en, this message translates to:
  /// **'Color code'**
  String get sharedDanmakuColorCode;

  /// No description provided for @sharedDanmakuColorCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a complete 6-digit color code'**
  String get sharedDanmakuColorCodeInvalid;

  /// No description provided for @sharedDanmakuPreviewSummary.
  ///
  /// In en, this message translates to:
  /// **'Preview · {mode} · {color}'**
  String sharedDanmakuPreviewSummary(String mode, String color);

  /// No description provided for @sharedDanmakuPreview.
  ///
  /// In en, this message translates to:
  /// **'Danmaku preview'**
  String get sharedDanmakuPreview;

  /// No description provided for @sharedDanmakuColorfulRequiresVip.
  ///
  /// In en, this message translates to:
  /// **'VIP colorful danmaku requires an active premium membership. Please choose a regular color'**
  String get sharedDanmakuColorfulRequiresVip;

  /// No description provided for @sharedDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get sharedDone;

  /// No description provided for @sharedDanmakuStyleSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to save the danmaku style. Please try again'**
  String get sharedDanmakuStyleSaveFailed;

  /// No description provided for @sharedDanmakuStyleSemantics.
  ///
  /// In en, this message translates to:
  /// **'{mode}, {color}'**
  String sharedDanmakuStyleSemantics(String mode, String color);

  /// No description provided for @sharedDanmakuOffsetRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a danmaku offset between -60 and 60 seconds'**
  String get sharedDanmakuOffsetRange;

  /// No description provided for @sharedDanmakuShow.
  ///
  /// In en, this message translates to:
  /// **'Show danmaku'**
  String get sharedDanmakuShow;

  /// No description provided for @sharedDanmakuHideScrolling.
  ///
  /// In en, this message translates to:
  /// **'Hide scrolling danmaku'**
  String get sharedDanmakuHideScrolling;

  /// No description provided for @sharedDanmakuArea.
  ///
  /// In en, this message translates to:
  /// **'Display area'**
  String get sharedDanmakuArea;

  /// No description provided for @sharedDanmakuAreaHint.
  ///
  /// In en, this message translates to:
  /// **'The maximum area used from the top. It will not fill the screen when there is little danmaku.'**
  String get sharedDanmakuAreaHint;

  /// No description provided for @sharedDanmakuFontScale.
  ///
  /// In en, this message translates to:
  /// **'Font scale'**
  String get sharedDanmakuFontScale;

  /// No description provided for @sharedDanmakuSpeed.
  ///
  /// In en, this message translates to:
  /// **'Scroll speed'**
  String get sharedDanmakuSpeed;

  /// No description provided for @sharedDanmakuLineSpacing.
  ///
  /// In en, this message translates to:
  /// **'Line spacing'**
  String get sharedDanmakuLineSpacing;

  /// No description provided for @sharedDanmakuLineSpacingHint.
  ///
  /// In en, this message translates to:
  /// **'The distance from the bottom of one line to the top of the next. At 0 the lines touch.'**
  String get sharedDanmakuLineSpacingHint;

  /// No description provided for @sharedDanmakuOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get sharedDanmakuOpacity;

  /// No description provided for @sharedDanmakuTopMargin.
  ///
  /// In en, this message translates to:
  /// **'Top margin'**
  String get sharedDanmakuTopMargin;

  /// No description provided for @sharedDanmakuMaxOnScreen.
  ///
  /// In en, this message translates to:
  /// **'On-screen limit (0 = automatic)'**
  String get sharedDanmakuMaxOnScreen;

  /// No description provided for @sharedDanmakuUnitItems.
  ///
  /// In en, this message translates to:
  /// **' items'**
  String get sharedDanmakuUnitItems;

  /// No description provided for @sharedDanmakuMaxOnScreenHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 120 on screen at once. The actual number is also limited by the per-second cap, display area and anti-overlap tracks.'**
  String get sharedDanmakuMaxOnScreenHint;

  /// No description provided for @sharedDanmakuMaxPerSecond.
  ///
  /// In en, this message translates to:
  /// **'Max per second (0 = unlimited)'**
  String get sharedDanmakuMaxPerSecond;

  /// No description provided for @sharedDanmakuFont.
  ///
  /// In en, this message translates to:
  /// **'Danmaku font'**
  String get sharedDanmakuFont;

  /// No description provided for @sharedSystemFontNamed.
  ///
  /// In en, this message translates to:
  /// **'System font: {family}'**
  String sharedSystemFontNamed(String family);

  /// No description provided for @sharedDanmakuOffsetSeconds.
  ///
  /// In en, this message translates to:
  /// **'Danmaku offset (seconds)'**
  String get sharedDanmakuOffsetSeconds;

  /// No description provided for @sharedDanmakuOffsetHint.
  ///
  /// In en, this message translates to:
  /// **'Positive delays, negative advances; live streams only support delay'**
  String get sharedDanmakuOffsetHint;

  /// No description provided for @sharedUnitSeconds.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get sharedUnitSeconds;

  /// No description provided for @sharedDanmakuApplyOffset.
  ///
  /// In en, this message translates to:
  /// **'Apply danmaku offset'**
  String get sharedDanmakuApplyOffset;

  /// No description provided for @sharedDanmakuOffsetMinusOne.
  ///
  /// In en, this message translates to:
  /// **'-1 s'**
  String get sharedDanmakuOffsetMinusOne;

  /// No description provided for @sharedDanmakuOffsetPlusOne.
  ///
  /// In en, this message translates to:
  /// **'+1 s'**
  String get sharedDanmakuOffsetPlusOne;

  /// No description provided for @sharedDanmakuOffsetReset.
  ///
  /// In en, this message translates to:
  /// **'Reset offset'**
  String get sharedDanmakuOffsetReset;

  /// No description provided for @sharedDanmakuBold.
  ///
  /// In en, this message translates to:
  /// **'Bold text'**
  String get sharedDanmakuBold;

  /// No description provided for @sharedDanmakuStyle.
  ///
  /// In en, this message translates to:
  /// **'Danmaku style'**
  String get sharedDanmakuStyle;

  /// No description provided for @sharedDanmakuStyleShadow.
  ///
  /// In en, this message translates to:
  /// **'Shadow'**
  String get sharedDanmakuStyleShadow;

  /// No description provided for @sharedDanmakuStyleStroke.
  ///
  /// In en, this message translates to:
  /// **'Outline'**
  String get sharedDanmakuStyleStroke;

  /// No description provided for @sharedDanmakuStylePlain.
  ///
  /// In en, this message translates to:
  /// **'No effect'**
  String get sharedDanmakuStylePlain;

  /// No description provided for @sharedDanmakuMergeDuplicates.
  ///
  /// In en, this message translates to:
  /// **'Merge duplicate danmaku'**
  String get sharedDanmakuMergeDuplicates;

  /// No description provided for @sharedDanmakuBlockLevel.
  ///
  /// In en, this message translates to:
  /// **'Block level (0 = off, videos only)'**
  String get sharedDanmakuBlockLevel;

  /// No description provided for @sharedDanmakuUnitLevel.
  ///
  /// In en, this message translates to:
  /// **' lvl'**
  String get sharedDanmakuUnitLevel;

  /// No description provided for @sharedDanmakuShowVipColor.
  ///
  /// In en, this message translates to:
  /// **'Show VIP colorful danmaku'**
  String get sharedDanmakuShowVipColor;

  /// No description provided for @sharedDanmakuBlockColored.
  ///
  /// In en, this message translates to:
  /// **'Block colored danmaku'**
  String get sharedDanmakuBlockColored;

  /// No description provided for @sharedDanmakuTop.
  ///
  /// In en, this message translates to:
  /// **'Top danmaku'**
  String get sharedDanmakuTop;

  /// No description provided for @sharedDanmakuBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom danmaku'**
  String get sharedDanmakuBottom;

  /// No description provided for @sharedDanmakuKeywordBlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Keyword blocking (up to 200 items, 100 characters each)'**
  String get sharedDanmakuKeywordBlockTitle;

  /// No description provided for @sharedDanmakuKeywordBlockHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a keyword to block'**
  String get sharedDanmakuKeywordBlockHint;

  /// No description provided for @sharedDanmakuAddKeyword.
  ///
  /// In en, this message translates to:
  /// **'Add keyword'**
  String get sharedDanmakuAddKeyword;

  /// No description provided for @sharedCollapseBottomBar.
  ///
  /// In en, this message translates to:
  /// **'Collapse bottom bar'**
  String get sharedCollapseBottomBar;

  /// No description provided for @sharedExpandBottomBar.
  ///
  /// In en, this message translates to:
  /// **'Expand bottom bar'**
  String get sharedExpandBottomBar;

  /// No description provided for @sharedCollapseSidebar.
  ///
  /// In en, this message translates to:
  /// **'Collapse sidebar'**
  String get sharedCollapseSidebar;

  /// No description provided for @sharedExpandSidebar.
  ///
  /// In en, this message translates to:
  /// **'Expand sidebar'**
  String get sharedExpandSidebar;

  /// No description provided for @sharedBackToList.
  ///
  /// In en, this message translates to:
  /// **'Back to list'**
  String get sharedBackToList;

  /// No description provided for @sharedFavoriteOrderRecentlySaved.
  ///
  /// In en, this message translates to:
  /// **'Recently saved'**
  String get sharedFavoriteOrderRecentlySaved;

  /// No description provided for @sharedFavoriteOrderMostPlayed.
  ///
  /// In en, this message translates to:
  /// **'Most played'**
  String get sharedFavoriteOrderMostPlayed;

  /// No description provided for @sharedFavoriteOrderRecentlyPublished.
  ///
  /// In en, this message translates to:
  /// **'Recently published'**
  String get sharedFavoriteOrderRecentlyPublished;

  /// No description provided for @sharedSearchScope.
  ///
  /// In en, this message translates to:
  /// **'Search scope'**
  String get sharedSearchScope;

  /// No description provided for @sharedFavoriteScopeCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current folder'**
  String get sharedFavoriteScopeCurrent;

  /// No description provided for @sharedFavoriteScopeAll.
  ///
  /// In en, this message translates to:
  /// **'All my favorites'**
  String get sharedFavoriteScopeAll;

  /// No description provided for @sharedFavoriteSearchAllHint.
  ///
  /// In en, this message translates to:
  /// **'Search all my favorites'**
  String get sharedFavoriteSearchAllHint;

  /// No description provided for @sharedFavoriteSearchFolderHint.
  ///
  /// In en, this message translates to:
  /// **'Search videos in this folder'**
  String get sharedFavoriteSearchFolderHint;

  /// No description provided for @sharedFavoriteSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search favorites'**
  String get sharedFavoriteSearchTooltip;

  /// No description provided for @sharedSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by ({order})'**
  String sharedSortBy(String order);

  /// No description provided for @sharedImageLoadingOriginal.
  ///
  /// In en, this message translates to:
  /// **'Loading original image…'**
  String get sharedImageLoadingOriginal;

  /// No description provided for @sharedImageLoadingPreview.
  ///
  /// In en, this message translates to:
  /// **'Loading preview…'**
  String get sharedImageLoadingPreview;

  /// No description provided for @sharedImageViewOriginal.
  ///
  /// In en, this message translates to:
  /// **'View original'**
  String get sharedImageViewOriginal;

  /// No description provided for @sharedRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get sharedRetry;

  /// No description provided for @sharedImageOriginalIndexed.
  ///
  /// In en, this message translates to:
  /// **'Original image {number}'**
  String sharedImageOriginalIndexed(int number);

  /// No description provided for @sharedImagePreviewIndexed.
  ///
  /// In en, this message translates to:
  /// **'Preview image {number}'**
  String sharedImagePreviewIndexed(int number);

  /// No description provided for @sharedImageDecodeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to decode image'**
  String get sharedImageDecodeFailed;

  /// No description provided for @sharedImageSave.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get sharedImageSave;

  /// No description provided for @sharedImageSavePreview.
  ///
  /// In en, this message translates to:
  /// **'Save preview'**
  String get sharedImageSavePreview;

  /// No description provided for @sharedImageCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy image'**
  String get sharedImageCopy;

  /// No description provided for @sharedImageCopyPreview.
  ///
  /// In en, this message translates to:
  /// **'Copy preview'**
  String get sharedImageCopyPreview;

  /// No description provided for @sharedImageFitWindow.
  ///
  /// In en, this message translates to:
  /// **'Fit to window'**
  String get sharedImageFitWindow;

  /// No description provided for @sharedImageActualSize.
  ///
  /// In en, this message translates to:
  /// **'Actual size'**
  String get sharedImageActualSize;

  /// No description provided for @sharedImageZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get sharedImageZoomOut;

  /// No description provided for @sharedImageZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get sharedImageZoomIn;

  /// No description provided for @sharedImagePrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get sharedImagePrevious;

  /// No description provided for @sharedImageNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get sharedImageNext;

  /// No description provided for @sharedImageClose.
  ///
  /// In en, this message translates to:
  /// **'Close image'**
  String get sharedImageClose;

  /// No description provided for @sharedImageDownscaledNotice.
  ///
  /// In en, this message translates to:
  /// **'Large images are shown as downscaled previews. Saving and copying use the original'**
  String get sharedImageDownscaledNotice;

  /// No description provided for @sharedStateLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get sharedStateLoading;

  /// No description provided for @sharedStateLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load. Please try again later'**
  String get sharedStateLoadFailed;

  /// No description provided for @sharedRefreshList.
  ///
  /// In en, this message translates to:
  /// **'Refresh list'**
  String get sharedRefreshList;

  /// No description provided for @sharedBackToTop.
  ///
  /// In en, this message translates to:
  /// **'Back to top'**
  String get sharedBackToTop;

  /// No description provided for @sharedTop.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get sharedTop;

  /// No description provided for @sharedCollapseInfoPanel.
  ///
  /// In en, this message translates to:
  /// **'Collapse right info panel'**
  String get sharedCollapseInfoPanel;

  /// No description provided for @sharedExpandInfoPanel.
  ///
  /// In en, this message translates to:
  /// **'Expand right info panel'**
  String get sharedExpandInfoPanel;

  /// No description provided for @sharedKeySpace.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get sharedKeySpace;

  /// No description provided for @sharedShortcutHint.
  ///
  /// In en, this message translates to:
  /// **'{label} ({key})'**
  String sharedShortcutHint(String label, String key);

  /// No description provided for @sharedLiveBadgeLive.
  ///
  /// In en, this message translates to:
  /// **'Live now'**
  String get sharedLiveBadgeLive;

  /// No description provided for @sharedLiveBadgeOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get sharedLiveBadgeOffline;

  /// No description provided for @sharedLiveBadgeGeneric.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get sharedLiveBadgeGeneric;

  /// No description provided for @sharedUserAvatar.
  ///
  /// In en, this message translates to:
  /// **'User avatar'**
  String get sharedUserAvatar;

  /// No description provided for @sharedUserAvatarNamed.
  ///
  /// In en, this message translates to:
  /// **'Avatar of {name}'**
  String sharedUserAvatarNamed(String name);

  /// No description provided for @sharedRateOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Speed options ({count}/{max})'**
  String sharedRateOptionsTitle(int count, int max);

  /// No description provided for @sharedRateDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete {rate}'**
  String sharedRateDelete(String rate);

  /// No description provided for @sharedRateAdd.
  ///
  /// In en, this message translates to:
  /// **'Add speed'**
  String get sharedRateAdd;

  /// No description provided for @sharedRateOptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 9 options; 0.5x, 1.0x and 2.0x are always kept. Deleting the default speed returns to 1.0x.'**
  String get sharedRateOptionsHint;

  /// No description provided for @sharedRateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 0.25 to 5.0, up to two decimal places'**
  String get sharedRateInvalid;

  /// No description provided for @sharedRateExists.
  ///
  /// In en, this message translates to:
  /// **'This speed already exists'**
  String get sharedRateExists;

  /// No description provided for @sharedRateFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get sharedRateFieldLabel;

  /// No description provided for @sharedRateFieldHint.
  ///
  /// In en, this message translates to:
  /// **'For example 1.75'**
  String get sharedRateFieldHint;

  /// No description provided for @sharedRateFieldHelper.
  ///
  /// In en, this message translates to:
  /// **'0.25 to 5.0, up to two decimal places'**
  String get sharedRateFieldHelper;

  /// No description provided for @sharedAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get sharedAdd;

  /// No description provided for @sharedControlsModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Player controls interaction'**
  String get sharedControlsModeTitle;

  /// No description provided for @sharedControlsModeClick.
  ///
  /// In en, this message translates to:
  /// **'Click'**
  String get sharedControlsModeClick;

  /// No description provided for @sharedControlsModeDynamic.
  ///
  /// In en, this message translates to:
  /// **'Dynamic'**
  String get sharedControlsModeDynamic;

  /// No description provided for @sharedControlsModeClickHint.
  ///
  /// In en, this message translates to:
  /// **'Click the picture to show or hide the controls. The timer restarts after moving the mouse in the player or using a control, and the controls fade out after 5 seconds of stillness. They stay visible while hovering over them, dragging, typing or with a menu open, and the timer restarts afterward.'**
  String get sharedControlsModeClickHint;

  /// No description provided for @sharedControlsModeDynamicHint.
  ///
  /// In en, this message translates to:
  /// **'Controls fade in when the mouse enters or moves, and fade out after 2.5 seconds of stillness or when the mouse leaves the picture. They stay visible while hovering over them, and the timer restarts after moving away. Clicking a video picture plays or pauses; clicking a live picture neither pauses nor toggles the controls.'**
  String get sharedControlsModeDynamicHint;

  /// No description provided for @sharedFontListUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This platform does not provide a list of installed fonts. Use a bundled font or the system default'**
  String get sharedFontListUnsupported;

  /// No description provided for @sharedFontPick.
  ///
  /// In en, this message translates to:
  /// **'Choose system font'**
  String get sharedFontPick;

  /// No description provided for @sharedFontPickSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search and preview installed fonts'**
  String get sharedFontPickSubtitle;

  /// No description provided for @sharedFontSearch.
  ///
  /// In en, this message translates to:
  /// **'Search fonts'**
  String get sharedFontSearch;

  /// No description provided for @sharedFontReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to read system fonts. Please refresh and try again'**
  String get sharedFontReadFailed;

  /// No description provided for @sharedFontSelectedUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The selected font is currently unavailable and the system fallback is used. You can choose another'**
  String get sharedFontSelectedUnavailable;

  /// No description provided for @sharedFontNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching system fonts'**
  String get sharedFontNoMatch;

  /// No description provided for @sharedFontRefreshList.
  ///
  /// In en, this message translates to:
  /// **'Refresh font list'**
  String get sharedFontRefreshList;

  /// No description provided for @sharedFollowSetGroups.
  ///
  /// In en, this message translates to:
  /// **'Set groups'**
  String get sharedFollowSetGroups;

  /// No description provided for @sharedUnfollow.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get sharedUnfollow;

  /// No description provided for @sharedFollowActions.
  ///
  /// In en, this message translates to:
  /// **'Follow actions'**
  String get sharedFollowActions;

  /// No description provided for @sharedProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get sharedProcessing;

  /// No description provided for @sharedFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get sharedFollowing;

  /// No description provided for @sharedFollowRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh follow status'**
  String get sharedFollowRefreshStatus;

  /// No description provided for @sharedFollow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get sharedFollow;

  /// No description provided for @sharedRefreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get sharedRefreshStatus;

  /// No description provided for @sharedFollowLoadingStatus.
  ///
  /// In en, this message translates to:
  /// **'Loading follow status'**
  String get sharedFollowLoadingStatus;

  /// No description provided for @sharedFollowGroupsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load groups. Please try again'**
  String get sharedFollowGroupsLoadFailed;

  /// No description provided for @sharedFollowGroupsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No groups available to set'**
  String get sharedFollowGroupsEmpty;

  /// No description provided for @sharedSavingShort.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get sharedSavingShort;

  /// No description provided for @sharedSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get sharedSave;

  /// No description provided for @sharedCountHundredMillion.
  ///
  /// In en, this message translates to:
  /// **'{value}×100M'**
  String sharedCountHundredMillion(String value);

  /// No description provided for @sharedCountTenThousand.
  ///
  /// In en, this message translates to:
  /// **'{value}×10K'**
  String sharedCountTenThousand(String value);

  /// No description provided for @sharedCountBillion.
  ///
  /// In en, this message translates to:
  /// **'{value}B'**
  String sharedCountBillion(String value);

  /// No description provided for @sharedCountMillion.
  ///
  /// In en, this message translates to:
  /// **'{value}M'**
  String sharedCountMillion(String value);

  /// No description provided for @sharedCountThousand.
  ///
  /// In en, this message translates to:
  /// **'{value}K'**
  String sharedCountThousand(String value);

  /// No description provided for @sharedVideoCoverSemantics.
  ///
  /// In en, this message translates to:
  /// **'Views {views}, danmaku {danmaku}, duration {duration}'**
  String sharedVideoCoverSemantics(
    String views,
    String danmaku,
    String duration,
  );

  /// No description provided for @sharedWatchLaterStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to read the Watch Later status. Please try again later'**
  String get sharedWatchLaterStatusUnavailable;

  /// No description provided for @sharedNotInterested.
  ///
  /// In en, this message translates to:
  /// **'Not interested'**
  String get sharedNotInterested;

  /// No description provided for @sharedCancelWatchLater.
  ///
  /// In en, this message translates to:
  /// **'Remove from Watch Later'**
  String get sharedCancelWatchLater;

  /// No description provided for @sharedDeleteRecord.
  ///
  /// In en, this message translates to:
  /// **'Delete record'**
  String get sharedDeleteRecord;

  /// No description provided for @sharedRemoveFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get sharedRemoveFavorite;

  /// No description provided for @sharedWatchLaterAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to Watch Later'**
  String get sharedWatchLaterAdded;

  /// No description provided for @sharedAddWatchLater.
  ///
  /// In en, this message translates to:
  /// **'Add to Watch Later'**
  String get sharedAddWatchLater;

  /// No description provided for @sharedFeedbackNotInterested.
  ///
  /// In en, this message translates to:
  /// **'Not interested in this content'**
  String get sharedFeedbackNotInterested;

  /// No description provided for @sharedFeedbackFewerRecommendations.
  ///
  /// In en, this message translates to:
  /// **'You will see fewer recommendations like this'**
  String get sharedFeedbackFewerRecommendations;

  /// No description provided for @sharedUndoing.
  ///
  /// In en, this message translates to:
  /// **'Undoing'**
  String get sharedUndoing;

  /// No description provided for @sharedUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get sharedUndo;

  /// No description provided for @sharedWatchLaterRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from Watch Later'**
  String get sharedWatchLaterRemoved;

  /// No description provided for @sharedWatchLaterSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please sign in before using Watch Later'**
  String get sharedWatchLaterSignIn;

  /// No description provided for @sharedWatchLaterUncertain.
  ///
  /// In en, this message translates to:
  /// **'The result could not be confirmed right now. Refresh the Watch Later list to check, or try again'**
  String get sharedWatchLaterUncertain;

  /// No description provided for @sharedWatchLaterRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove. Please try again later'**
  String get sharedWatchLaterRemoveFailed;

  /// No description provided for @sharedWatchLaterAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add. Please try again later'**
  String get sharedWatchLaterAddFailed;

  /// No description provided for @translateContentTitle.
  ///
  /// In en, this message translates to:
  /// **'Translate video titles'**
  String get translateContentTitle;

  /// No description provided for @translateContentDescription.
  ///
  /// In en, this message translates to:
  /// **'Translates Chinese video titles into the app language as they appear on screen. The text is sent to the selected translation service, results are cached for this session, and failures keep the original title. Off by default.'**
  String get translateContentDescription;

  /// No description provided for @translateProviderTitle.
  ///
  /// In en, this message translates to:
  /// **'Translation service'**
  String get translateProviderTitle;

  /// No description provided for @translateProviderGoogleFree.
  ///
  /// In en, this message translates to:
  /// **'Google Translate (no key)'**
  String get translateProviderGoogleFree;

  /// No description provided for @translateProviderGoogleCloud.
  ///
  /// In en, this message translates to:
  /// **'Google Cloud Translation (API key)'**
  String get translateProviderGoogleCloud;

  /// No description provided for @translateProviderDeepl.
  ///
  /// In en, this message translates to:
  /// **'DeepL (API key)'**
  String get translateProviderDeepl;

  /// No description provided for @translateProviderHint.
  ///
  /// In en, this message translates to:
  /// **'The free Google option uses an unofficial endpoint and may be limited or stop working. Google Cloud and DeepL are more reliable but need your own API key, which is kept in the system secure storage.'**
  String get translateProviderHint;

  /// No description provided for @translateKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get translateKeyLabel;

  /// No description provided for @translateKeySave.
  ///
  /// In en, this message translates to:
  /// **'Save key'**
  String get translateKeySave;

  /// No description provided for @translateKeyRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove key'**
  String get translateKeyRemove;

  /// No description provided for @translateKeySaved.
  ///
  /// In en, this message translates to:
  /// **'API key saved'**
  String get translateKeySaved;

  /// No description provided for @translateKeyRemoved.
  ///
  /// In en, this message translates to:
  /// **'API key removed'**
  String get translateKeyRemoved;

  /// No description provided for @translateKeySaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the API key'**
  String get translateKeySaveFailed;

  /// No description provided for @translateKeyStored.
  ///
  /// In en, this message translates to:
  /// **'A key is saved. Enter a new one to replace it.'**
  String get translateKeyStored;

  /// No description provided for @translateKeyMissing.
  ///
  /// In en, this message translates to:
  /// **'Add an API key to use this service.'**
  String get translateKeyMissing;

  /// No description provided for @translateAction.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translateAction;

  /// No description provided for @translateShowOriginal.
  ///
  /// In en, this message translates to:
  /// **'Show original'**
  String get translateShowOriginal;

  /// No description provided for @translateLoading.
  ///
  /// In en, this message translates to:
  /// **'Translating…'**
  String get translateLoading;

  /// No description provided for @translateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t translate. Tap to retry'**
  String get translateFailed;

  /// No description provided for @translateMachineBadge.
  ///
  /// In en, this message translates to:
  /// **'Machine translated'**
  String get translateMachineBadge;

  /// No description provided for @translateConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Send text for translation?'**
  String get translateConsentTitle;

  /// No description provided for @translateConsentMessage.
  ///
  /// In en, this message translates to:
  /// **'The text you choose to translate is sent to {provider}. Nothing is sent until you tap Translate.'**
  String translateConsentMessage(String provider);

  /// No description provided for @translateConsentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translateConsentConfirm;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
