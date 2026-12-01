// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get accountLoginCancelled => 'Đã hủy đăng nhập';

  @override
  String get accountLoginTimedOut => 'Đăng nhập đã hết hạn. Vui lòng mở lại.';

  @override
  String get accountCaptchaUnavailable =>
      'Mã xác minh đăng nhập tạm thời không khả dụng. Hãy đăng nhập lại hoặc dùng mã QR.';

  @override
  String get accountCaptchaTypeUnavailable =>
      'Loại xác minh này tạm thời không khả dụng. Hãy dùng mã QR hoặc đăng nhập trên trang web chính thức.';

  @override
  String get accountWrongCredentials =>
      'Sai tài khoản hoặc mật khẩu. Vui lòng nhập lại.';

  @override
  String get accountNotFound =>
      'Tài khoản không tồn tại. Vui lòng kiểm tra lại thông tin đã nhập.';

  @override
  String get accountSmsCodeWrong => 'Mã SMS không đúng. Vui lòng nhập lại.';

  @override
  String accountLoginIncompleteCode(String code) {
    return 'Chưa hoàn tất đăng nhập. Hãy kiểm tra thông tin và thử lại ($code).';
  }

  @override
  String get accountInputFormatInvalid =>
      'Hãy kiểm tra định dạng tài khoản, mật khẩu hoặc mã xác minh';

  @override
  String get accountLoginIncompleteSecure =>
      'Chưa hoàn tất đăng nhập hoặc không thể lưu thông tin đăng nhập an toàn. Vui lòng thử lại.';

  @override
  String get accountGetSmsFirst => 'Hãy lấy mã SMS trước';

  @override
  String get accountCaptchaConfigExpired =>
      'Cấu hình mã xác minh đã hết hiệu lực. Hãy đăng nhập lại hoặc dùng mã QR.';

  @override
  String get accountRestartLogin => 'Vui lòng bắt đầu đăng nhập lại';

  @override
  String get accountRedoCaptcha => 'Vui lòng hoàn tất lại bước xác minh';

  @override
  String get accountSessionRestoredOffline =>
      'Đã khôi phục phiên cục bộ. Quyền sẽ được xác minh lại khi có mạng.';

  @override
  String get accountSessionVerifyUnavailable =>
      'Hiện không thể xác minh phiên cục bộ. Vui lòng thử lại sau.';

  @override
  String get accountSecureStorageUnavailable =>
      'Không đọc được bộ nhớ an toàn nên đang dùng chế độ khách. Thông tin đăng nhập chưa được ghi vào tệp thông thường.';

  @override
  String get accountQrExpired => 'Mã QR đã hết hạn. Vui lòng làm mới.';

  @override
  String get accountLoginIncompleteNoSave =>
      'Chưa hoàn tất đăng nhập. Vui lòng thử lại. Đăng nhập sẽ không được giữ nếu không thể lưu thông tin xác thực an toàn.';

  @override
  String get accountWebSessionInvalid =>
      'Không nhận được phiên đăng nhập web hợp lệ. Hãy thử lại hoặc dùng mã QR.';

  @override
  String get accountSignedOutCleanupFailed =>
      'Đã đăng xuất nhưng không thể dọn một số tài nguyên của phiên. Vui lòng thử lại.';

  @override
  String get accountSignedOutCredentialDeleteFailed =>
      'Phiên này đã đăng xuất nhưng không thể xóa thông tin xác thực của hệ thống. Hãy đăng xuất lại trước khi đóng ứng dụng.';

  @override
  String get accountPasswordSmsUnsupported =>
      'Môi trường hiện tại không hỗ trợ đăng nhập bằng mật khẩu và SMS';

  @override
  String get accountMyAccount => 'Tài khoản của tôi';

  @override
  String get accountSignIn => 'Đăng nhập';

  @override
  String get accountSignInBilibili => 'Đăng nhập Bilibili';

  @override
  String get accountClose => 'Đóng';

  @override
  String get accountSignedIn => 'Đã đăng nhập';

  @override
  String get accountProfilePage => 'Trang cá nhân';

  @override
  String get accountSignOut => 'Đăng xuất';

  @override
  String get accountQrScanned => 'Đã quét. Hãy xác nhận trên điện thoại.';

  @override
  String get accountQrScanPrompt =>
      'Quét bằng ứng dụng Bilibili trên điện thoại';

  @override
  String get accountSwitchLoginMethod => 'Đổi cách đăng nhập';

  @override
  String get accountWaitingWebLogin =>
      'Đang chờ hoàn tất đăng nhập trên trang web';

  @override
  String get accountQrIntro =>
      'Quét một lần để đăng nhập và nhận đề xuất Web và App của tài khoản.\nBạn cũng có thể tiếp tục xem với tư cách khách.';

  @override
  String get accountGetQrCode => 'Lấy mã QR đăng nhập';

  @override
  String get accountPasswordSmsLogin => 'Đăng nhập bằng mật khẩu / SMS';

  @override
  String get accountWebLogin => 'Đăng nhập trên web';

  @override
  String get accountLoginToSync =>
      'Đăng nhập để đồng bộ mục yêu thích, bảng tin và lịch sử xem';

  @override
  String get accountSignInAction => 'Đăng nhập';

  @override
  String accountLevel(String level) {
    return 'Cấp $level';
  }

  @override
  String accountMaxLevel(String experience) {
    return 'Cấp tối đa · $experience';
  }

  @override
  String accountExperience(String current, String next) {
    return 'EXP $current / $next';
  }

  @override
  String accountCoins(String count) {
    return 'Xu $count';
  }

  @override
  String get accountProfileLoadRetry => 'Không tải được hồ sơ. Nhấn để thử lại';

  @override
  String get accountFollowing => 'Đang theo dõi';

  @override
  String get accountFollowers => 'Người theo dõi';

  @override
  String get accountPersonalCenter => 'Trung tâm cá nhân';

  @override
  String get accountMyMessages => 'Tin nhắn của tôi';

  @override
  String get accountUnreadRetry => 'Không lấy được số tin chưa đọc. Thử lại';

  @override
  String get accountHistory => 'Lịch sử xem';

  @override
  String get accountDownloadManager => 'Quản lý tải xuống';

  @override
  String get accountLiveCenter => 'Trung tâm trực tiếp';

  @override
  String accountRetryProfileWithReason(String reason) {
    return '$reason. Thử tải lại hồ sơ tài khoản';
  }

  @override
  String get accountRetryProfile =>
      'Không tải được hồ sơ tài khoản. Thử tải lại hồ sơ tài khoản';

  @override
  String get accountCoinPrefix => 'Xu';

  @override
  String get accountBCoinPrefix => 'Xu B';

  @override
  String get accountCoinSuffix => '';

  @override
  String get accountNotSignedIn => 'Chưa đăng nhập';

  @override
  String get accountExperienceProgress => 'Tiến độ kinh nghiệm';

  @override
  String get accountExperienceProgressUnknown => 'Chưa rõ tiến độ kinh nghiệm';

  @override
  String get accountLoginToSyncWatching =>
      'Đăng nhập để đồng bộ nội dung đã xem';

  @override
  String get accountLoginCancelledReopen =>
      'Đã hủy đăng nhập. Hãy đóng và đăng nhập lại.';

  @override
  String get accountVerifyInfoIncomplete => 'Thông tin xác minh chưa đầy đủ';

  @override
  String get accountCaptchaLoadFailed =>
      'Không tải được bước xác minh. Hãy kiểm tra mạng và thử lại.';

  @override
  String get accountVerifyIncomplete =>
      'Chưa hoàn tất xác minh. Vui lòng thử lại sau.';

  @override
  String get accountVerifyBoundPhone => 'Xác minh số điện thoại liên kết';

  @override
  String get accountClosePasswordSmsLogin =>
      'Đóng đăng nhập bằng mật khẩu và SMS';

  @override
  String get accountPasswordLogin => 'Mật khẩu';

  @override
  String get accountSmsLogin => 'SMS';

  @override
  String get accountPhoneOrEmail => 'Số điện thoại / Email';

  @override
  String get accountPassword => 'Mật khẩu';

  @override
  String get accountCountryCode => 'Mã quốc gia / khu vực';

  @override
  String get accountPhone => 'Số điện thoại';

  @override
  String get accountSmsCode => 'Mã SMS';

  @override
  String accountResendIn(String seconds) {
    return 'Gửi lại sau ${seconds}s';
  }

  @override
  String get accountGetSmsCode => 'Lấy mã SMS';

  @override
  String get accountProcessing => 'Đang xử lý…';

  @override
  String get commentLoadFailed =>
      'Không tải được bình luận. Vui lòng thử lại sau.';

  @override
  String get commentLocateUnsupported =>
      'Khu bình luận này không hỗ trợ định vị bình luận';

  @override
  String get commentEmoteUnavailable =>
      'Dịch vụ biểu tượng cảm xúc tạm thời không khả dụng';

  @override
  String get commentNoEmotes => 'Chưa có biểu tượng cảm xúc';

  @override
  String get commentResultUncertain =>
      'Hiện chưa thể xác nhận kết quả. Hãy kiểm tra bình luận trước khi thao tác lại. Hệ thống không tự thử lại.';

  @override
  String get commentImageRootOnly =>
      'Chỉ bình luận gốc mới hỗ trợ hình ảnh. Hãy hủy trả lời để đăng.';

  @override
  String get commentImageUploadUnavailable =>
      'Hiện không thể tải ảnh bình luận lên';

  @override
  String get commentSubmittedRestricted =>
      'Đã gửi bình luận nhưng chưa công khai. Vui lòng xem lại sau.';

  @override
  String get commentReplySubmittedRestricted =>
      'Đã gửi câu trả lời nhưng chưa công khai. Vui lòng xem lại sau.';

  @override
  String get commentSent => 'Đã gửi bình luận';

  @override
  String get commentReplySent => 'Đã gửi câu trả lời';

  @override
  String get commentSubmittedRefresh =>
      'Đã gửi bình luận. Hãy làm mới để xác nhận trạng thái hiển thị.';

  @override
  String get commentReplySubmittedRefresh =>
      'Đã gửi câu trả lời. Hãy làm mới để xác nhận trạng thái hiển thị.';

  @override
  String get commentImageFileLabel => 'Ảnh bình luận';

  @override
  String get commentLocateTimeout =>
      'Định vị bình luận đã hết thời gian. Vui lòng thử lại sau.';

  @override
  String get commentVideoLinkTimeout =>
      'Phân giải liên kết video đã hết thời gian. Vui lòng thử lại sau.';

  @override
  String get commentVideoLinkFailed =>
      'Không phân giải được liên kết video. Hãy kiểm tra mạng và thử lại.';

  @override
  String get commentVideoLinkInvalid => 'Định dạng liên kết video không hợp lệ';

  @override
  String get commentShortLinkRedirectInvalid =>
      'Liên kết video rút gọn chuyển hướng bất thường';

  @override
  String get commentRequestCancelled => 'Đã hủy yêu cầu';

  @override
  String get commentShortLinkNoTarget =>
      'Liên kết video rút gọn thiếu địa chỉ đích';

  @override
  String get commentShortLinkUnreachable =>
      'Tạm thời không truy cập được liên kết video rút gọn';

  @override
  String get commentTimeJustNow => 'Vừa xong';

  @override
  String commentTimeMinutesAgo(int count) {
    return '$count phút trước';
  }

  @override
  String commentTimeHoursAgo(int count) {
    return '$count giờ trước';
  }

  @override
  String commentTimeYesterday(String time) {
    return 'Hôm qua $time';
  }

  @override
  String commentTimeDaysAgo(int count) {
    return '$count ngày trước';
  }

  @override
  String get profileBlockActionUnconfirmed =>
      'Thao tác chưa được xác nhận. Hãy làm mới trạng thái danh sách chặn rồi thử lại.';

  @override
  String get profileBlocklistLoadFailed =>
      'Hiện không tải được trạng thái danh sách chặn. Vui lòng thử lại.';

  @override
  String get profileUploaderFallback => 'Người đăng';

  @override
  String get profileFolderFallback => 'Thư mục yêu thích';

  @override
  String get profileQueueTimeout =>
      'Tải danh sách phát đã hết thời gian. Vui lòng thử lại.';

  @override
  String get profileNoPlayableUploads => 'Chưa có video công khai có thể phát';

  @override
  String get profileNoPlayableInFolder =>
      'Trang yêu thích hiện tại chưa có video có thể phát';

  @override
  String get profileVideoNotInFolder =>
      'Video này không còn trong trang yêu thích hiện tại. Hãy làm mới rồi thử lại.';

  @override
  String get profileQueueLoadFailed =>
      'Hiện không tải được danh sách phát. Vui lòng thử lại.';

  @override
  String get profileLoadFailed =>
      'Hiện không tải được hồ sơ người dùng. Vui lòng thử lại.';

  @override
  String get profileFollowGroupsLoadFailed =>
      'Hiện không tải được nhóm theo dõi. Vui lòng thử lại.';

  @override
  String get profileGroupCreateInvalid => 'Nhóm mới không trả về ID hợp lệ';

  @override
  String get profileActionUnconfirmed =>
      'Kết quả chưa được xác nhận. Hãy làm mới trước khi thao tác lại.';

  @override
  String get profileRefreshFollowingFirst =>
      'Hãy làm mới trạng thái quản lý theo dõi trước khi thao tác lại';

  @override
  String get profileDetailsLoadFailed =>
      'Hiện không tải được thông tin mở rộng';

  @override
  String get profileLiveRoomLoadFailed =>
      'Hiện không tải được thông tin phòng trực tiếp. Vui lòng thử lại.';

  @override
  String get profileNoNewContent =>
      'Nhiều trang liên tiếp không có nội dung mới. Hãy thử lại để tiếp tục tải.';

  @override
  String get profileContentLoadFailed =>
      'Hiện không tải được nội dung. Vui lòng thử lại.';

  @override
  String get profileReportSessionChanged =>
      'Trạng thái đăng nhập đã thay đổi. Hãy đóng và bắt đầu báo cáo lại.';

  @override
  String get profileReportCancelled => 'Đã hủy báo cáo. Hãy đóng cửa sổ này.';

  @override
  String get profileReportUnavailable =>
      'Hiện không thể báo cáo. Vui lòng thử lại sau.';

  @override
  String get profileReportUncertain =>
      'Kết quả báo cáo chưa được xác nhận. Vui lòng không gửi lại.';

  @override
  String get profileReportRejected =>
      'Báo cáo chưa được tiếp nhận. Vui lòng thử lại sau.';

  @override
  String get profileFollowGroupsOwnerOnly =>
      'Chỉ có thể xem nhóm theo dõi của chính bạn';

  @override
  String get profileDefaultGroup => 'Nhóm mặc định';

  @override
  String get profileContentNotFound =>
      'Người dùng hoặc nội dung trang cá nhân không tồn tại. Có thể đã bị xóa.';

  @override
  String get profileContentRestricted =>
      'Nội dung trang cá nhân này không hiển thị. Có thể là nội dung riêng tư hoặc bị hạn chế.';

  @override
  String get profileFolderEntryUnplayable => 'Mục yêu thích này không thể phát';

  @override
  String get profileAllFollowing => 'Tất cả đang theo dõi';

  @override
  String profileMessageTapRetry(String message) {
    return '$message. Nhấn để thử lại';
  }

  @override
  String get profileLibraryBangumi => 'Anime đang theo dõi';

  @override
  String get profileLibraryDrama => 'Phim bộ đang theo dõi';

  @override
  String get profileFolderLabel => 'Thư mục yêu thích';

  @override
  String get profileSeriesLabel => 'Series';

  @override
  String get profileCollectionLabel => 'Bộ sưu tập';

  @override
  String get profileVideoCountUnknown => 'Chưa rõ số video';

  @override
  String profileVideoCount(int count) {
    return '$count video';
  }

  @override
  String profilePlayTitle(String title) {
    return 'Phát $title';
  }

  @override
  String get profileViewOriginalPost => 'Xem bài đăng gốc';

  @override
  String profileManageUser(String name) {
    return 'Quản lý $name';
  }

  @override
  String get profileWatched => 'Đã xem xong';

  @override
  String get profileViewsLabel => 'Lượt xem';

  @override
  String get profileDanmakuLabel => 'Danmaku';

  @override
  String get profilePublishedUnknown => 'Chưa rõ thời gian đăng';

  @override
  String profilePublishedOn(String date) {
    return 'Đăng ngày $date';
  }

  @override
  String get profileDetailsTitle => 'Hồ sơ người dùng';

  @override
  String get profileNickname => 'Biệt danh';

  @override
  String get profileLevelLabel => 'Cấp độ';

  @override
  String get profileMember => 'Hội viên';

  @override
  String get profileVerification => 'Xác minh';

  @override
  String get profileGender => 'Giới tính';

  @override
  String get profileBirthday => 'Sinh nhật';

  @override
  String get profileLikes => 'Lượt thích';

  @override
  String get profileUploads => 'Video đã đăng';

  @override
  String get profileUnknown => 'Không rõ';

  @override
  String get profileBio => 'Giới thiệu';

  @override
  String get profileNoBio => 'Chưa có giới thiệu';

  @override
  String profileExtendedInfo(String message) {
    return 'Thông tin mở rộng: $message';
  }

  @override
  String get profileReportTitle => 'Báo cáo người đăng';

  @override
  String profileUidLabel(String uid) {
    return 'UID: $uid';
  }

  @override
  String get profileReportContentPrompt =>
      'Nội dung báo cáo (bắt buộc, chọn một hoặc nhiều)';

  @override
  String get profileReportAvatar => 'Ảnh đại diện vi phạm';

  @override
  String get profileReportNickname => 'Biệt danh vi phạm';

  @override
  String get profileReportSignature => 'Giới thiệu vi phạm';

  @override
  String get profileReportReasonPrompt => 'Lý do (tùy chọn, chọn một)';

  @override
  String get profileReasonSexual => 'Khiêu dâm, thô tục';

  @override
  String get profileReasonMisinformation => 'Thông tin sai lệch';

  @override
  String get profileReasonProhibited => 'Nội dung bị cấm';

  @override
  String get profileReasonPersonalAttack => 'Công kích cá nhân';

  @override
  String get profileReasonGamblingFraud => 'Cờ bạc, lừa đảo';

  @override
  String get profileReasonIllegalPromotion => 'Liên kết dẫn lưu trái phép';

  @override
  String get profileSubmitting => 'Đang gửi…';

  @override
  String get profileSubmitReport => 'Gửi báo cáo';

  @override
  String get profileNewGroup => 'Nhóm mới';

  @override
  String get profileRenameGroup => 'Đổi tên nhóm';

  @override
  String get profileGroupName => 'Tên nhóm';

  @override
  String get profileDeleteGroup => 'Xóa nhóm';

  @override
  String profileDeleteGroupMessage(String name) {
    return 'Xóa “$name”? Những người đã theo dõi trong nhóm vẫn được giữ lại.';
  }

  @override
  String get profileDelete => 'Xóa';

  @override
  String get profileAddToBlocklist => 'Thêm vào danh sách chặn';

  @override
  String get profileUserUid => 'UID người dùng';

  @override
  String get profileBackToFollowing => 'Quay lại Đang theo dõi';

  @override
  String get profileBlocklistManage => 'Quản lý danh sách chặn';

  @override
  String get profileSearchAllFollowing => 'Tìm trong tất cả đang theo dõi';

  @override
  String get profileSearchFollowing => 'Tìm trong đang theo dõi';

  @override
  String get profileClearSearch => 'Xóa tìm kiếm';

  @override
  String get profileFollowingSort => 'Sắp xếp đang theo dõi';

  @override
  String get profileRecentFollowed => 'Theo dõi gần đây';

  @override
  String get profileMostVisited => 'Truy cập nhiều nhất';

  @override
  String get profileFollowingManage => 'Quản lý theo dõi';

  @override
  String get profileGroupSort => 'Sắp xếp nhóm';

  @override
  String get profileAllFollowingSearchResults =>
      'Kết quả tìm kiếm trong tất cả đang theo dõi';

  @override
  String get profileRefreshFollowingState =>
      'Làm mới trạng thái quản lý theo dõi';

  @override
  String get profileFollowAndGroupSettings => 'Cài đặt theo dõi và nhóm';

  @override
  String get profileRemoveFromBlocklist => 'Gỡ khỏi danh sách chặn';

  @override
  String get profileDone => 'Xong';

  @override
  String get profileConfirmRemoveBlock =>
      'Gỡ người dùng này khỏi danh sách chặn?';

  @override
  String get profileConfirmAddBlock =>
      'Thêm người dùng này vào danh sách chặn?';

  @override
  String get profileConfirm => 'Xác nhận';

  @override
  String profileEnterField(String label) {
    return 'Vui lòng nhập $label';
  }

  @override
  String profileMaxChars(int count) {
    return 'Tối đa $count ký tự';
  }

  @override
  String get profileEnterValidUid => 'Vui lòng nhập UID hợp lệ';

  @override
  String get profileSave => 'Lưu';

  @override
  String get profileEnterLiveRoomLive => 'Vào phòng trực tiếp (đang phát)';

  @override
  String get profileEnterLiveRoomOffline =>
      'Vào phòng trực tiếp (hiện chưa phát)';

  @override
  String get profileNowLive => 'Đang trực tiếp';

  @override
  String get profileLiveRoom => 'Phòng trực tiếp';

  @override
  String get profileMyHome => 'Trang cá nhân của tôi';

  @override
  String get profileViewAvatar => 'Xem ảnh đại diện';

  @override
  String get profileVip => 'Hội viên cao cấp';

  @override
  String get profileBack => 'Quay lại';

  @override
  String get profileMoreActions => 'Thêm thao tác trang cá nhân';

  @override
  String get profileBlockStateLoading => 'Đang đọc trạng thái danh sách chặn…';

  @override
  String get profileRefreshBlockState => 'Làm mới trạng thái danh sách chặn';

  @override
  String get profileReport => 'Báo cáo';

  @override
  String get profileCopyUid => 'Sao chép UID';

  @override
  String get profileCopyLink => 'Sao chép liên kết trang cá nhân';

  @override
  String get profileOpenInBrowser => 'Mở trong trình duyệt';

  @override
  String get profileRefreshHome => 'Làm mới trang cá nhân';

  @override
  String get profileCollapseBio => 'Thu gọn giới thiệu';

  @override
  String get profileExpandBio => 'Mở rộng giới thiệu';

  @override
  String profileStatTooltip(String label, String count) {
    return '$label: $count';
  }

  @override
  String get profileLoadingQueue => 'Đang tải danh sách phát';

  @override
  String get profilePlayAll => 'Phát tất cả';

  @override
  String get profileSortLatest => 'Mới nhất';

  @override
  String get profileSortMostPlayed => 'Nhiều lượt phát nhất';

  @override
  String get profileSortMostFavorited => 'Nhiều lượt yêu thích nhất';

  @override
  String get profileSearchUploads => 'Tìm video đã đăng';

  @override
  String get profileCollapseSearch => 'Thu gọn tìm kiếm';

  @override
  String get profileExpandSearch => 'Mở rộng tìm kiếm';

  @override
  String get profileOrderDefault => 'Thứ tự mặc định';

  @override
  String get profileOrderReversed => 'Thứ tự đảo ngược';

  @override
  String get profileCopyFailed =>
      'Sao chép không thành công. Vui lòng thử lại.';

  @override
  String get profileOpenHomeLinkFailed =>
      'Không mở được liên kết trang cá nhân';

  @override
  String get profileReportSubmitted => 'Đã gửi báo cáo';

  @override
  String get profileBlockConfirmAdd =>
      'Thêm người dùng này vào danh sách chặn?';

  @override
  String get profileBlockConfirmRemove =>
      'Gỡ người dùng này khỏi danh sách chặn?';

  @override
  String get profileUidCopied => 'Đã sao chép UID';

  @override
  String get profileLinkCopied => 'Đã sao chép liên kết trang cá nhân';

  @override
  String get profileDirectMessage => 'Nhắn tin';

  @override
  String profileLiveRoomMessage(String message) {
    return 'Phòng trực tiếp: $message';
  }

  @override
  String get profileDetailsRetry =>
      'Không tải được thông tin mở rộng. Nhấn để thử lại';

  @override
  String get profileVideoNotInFolderQueue =>
      'Video này không có trong danh sách phát yêu thích hiện tại. Hãy làm mới rồi thử lại.';

  @override
  String get profileOpenLinkFailed =>
      'Không mở được liên kết. Vui lòng thử lại sau.';

  @override
  String get profileBackToFolders => 'Quay lại thư mục yêu thích';

  @override
  String get profileBackToCollections => 'Quay lại bộ sưu tập';

  @override
  String profileSortBy(String order) {
    return 'Thứ tự sắp xếp ($order)';
  }

  @override
  String profileSectionNotPublic(String section) {
    return 'Người dùng này chưa công khai danh sách $section';
  }

  @override
  String profileSectionEmpty(String section) {
    return '$section chưa có nội dung công khai';
  }

  @override
  String get profileBlocklistEmpty => 'Danh sách chặn trống';

  @override
  String get profileNoMatchingFollowing =>
      'Không tìm thấy người đang theo dõi phù hợp';

  @override
  String get profileNoMatchingFavorites =>
      'Không tìm thấy video yêu thích phù hợp';

  @override
  String get profileShownCap =>
      'Đang hiển thị 500 mục. Hãy dùng tìm kiếm hoặc sắp xếp để xem thêm.';

  @override
  String get profileShownAll => 'Đã hiển thị toàn bộ nội dung có thể xem';

  @override
  String get profileRefresh => 'Làm mới';

  @override
  String get commentTitle => 'Bình luận';

  @override
  String get videoCollectionSubscriptionLoadFailed =>
      'Không tải được trạng thái đăng ký. Vui lòng làm mới.';

  @override
  String get videoCollectionSubscriptionUncertain =>
      'Chưa xác nhận được kết quả đăng ký. Hãy làm mới trạng thái rồi thử lại.';

  @override
  String get videoCollectionSubscriptionFailed =>
      'Thao tác đăng ký bộ sưu tập không thành công. Vui lòng thử lại sau.';

  @override
  String get videoRequestCancelled => 'Đã hủy yêu cầu';

  @override
  String get videoQueueTimeoutFavorites =>
      'Tải video yêu thích đã hết thời gian. Vui lòng thử lại.';

  @override
  String get videoQueueTimeoutUploads =>
      'Tải video đã đăng đã hết thời gian. Vui lòng thử lại.';

  @override
  String get videoQueueNothingPlayable =>
      'Trang chứa video hiện tại không có nội dung có thể phát';

  @override
  String get videoQueueNoNewFavorites =>
      'Nhiều trang liên tiếp không có video yêu thích mới. Hãy thử lại để tiếp tục tải.';

  @override
  String get videoQueueNoNewUploads =>
      'Nhiều trang liên tiếp không có video đăng mới. Hãy thử lại để tiếp tục tải.';

  @override
  String get videoQueueLoadFailedFavorites =>
      'Hiện không tải được video yêu thích. Vui lòng thử lại.';

  @override
  String get videoQueueLoadFailedUploads =>
      'Hiện không tải được video đã đăng. Vui lòng thử lại.';

  @override
  String get videoQueueSourceInvalid => 'Nguồn danh sách phát không hợp lệ';

  @override
  String get videoLoginRequired => 'Vui lòng đăng nhập trước';

  @override
  String get videoActionSucceeded => 'Thao tác thành công';

  @override
  String get videoWatchLaterUncertain =>
      'Chưa xác nhận được kết quả thêm. Hãy làm mới và kiểm tra danh sách Xem sau, hoặc thử lại.';

  @override
  String get videoResultUncertain =>
      'Chưa xác nhận được kết quả và hệ thống không tự thử lại. Hãy kiểm tra trạng thái trước khi thao tác lại.';

  @override
  String get videoVipDanmakuRequired =>
      'Danmaku màu cần quyền hội viên cao cấp còn hiệu lực';

  @override
  String get videoActionFailed =>
      'Thao tác không thành công. Vui lòng thử lại sau.';

  @override
  String get videoFollowUncertain =>
      'Chưa xác nhận được kết quả theo dõi. Hãy làm mới trạng thái rồi thử lại.';

  @override
  String get videoGroupUncertain =>
      'Chưa xác nhận được kết quả nhóm. Hãy làm mới trạng thái rồi thử lại.';

  @override
  String get videoAuthorActionFailed =>
      'Không tải được thông tin người đăng hoặc không thực hiện được thao tác. Vui lòng thử lại.';

  @override
  String videoUploadsOf(String name) {
    return 'Video của $name';
  }

  @override
  String videoFollowersCount(String count) {
    return '$count người theo dõi';
  }

  @override
  String videoLikesCount(String count) {
    return '$count lượt thích';
  }

  @override
  String get videoExpandInfo => 'Mở rộng thông tin video';

  @override
  String get videoFeaturedLoading => 'Đang tải video nổi bật…';

  @override
  String get videoFeaturedEmpty => 'Chưa có video nổi bật';

  @override
  String get videoReload => 'Tải lại';

  @override
  String videoMessageRetry(String message) {
    return '$message · Thử lại';
  }

  @override
  String get videoDetailLoadFailed => 'Không tải được chi tiết video';

  @override
  String get videoPartNotFound => 'Không tìm thấy phần này của video';

  @override
  String get videoInfo => 'Thông tin video';

  @override
  String get videoAccessGranted =>
      'Tài khoản này có quyền xem. Nội dung phát tùy theo máy chủ trả về.';

  @override
  String get videoAccessCharging =>
      'Xem đầy đủ cần gói nạp năng lượng do người đăng chỉ định. Nếu đã đăng ký, hãy đăng nhập tài khoản tương ứng. Để đăng ký hoặc xem thử, hãy vào trang web chính thức.';

  @override
  String get videoAccessPurchase =>
      'Xem đầy đủ cần mua. Nếu đã mua, hãy đăng nhập tài khoản tương ứng. Để mua hoặc xem thử, hãy vào trang web chính thức.';

  @override
  String get videoGoToBilibili => 'Đến Bilibili';

  @override
  String get videoOpenOfficialFailed => 'Không mở được trang chính thức';

  @override
  String get videoCoinCheckFailed =>
      'Hiện không kiểm tra được trạng thái tặng xu. Vui lòng thử lại.';

  @override
  String get videoCoinRefreshed =>
      'Đã làm mới trạng thái tặng xu. Hãy kiểm tra trước khi tặng xu.';

  @override
  String get videoAlreadyCoined => 'Bạn đã tặng xu cho video này';

  @override
  String get videoCoinTitle => 'Tặng xu cho video';

  @override
  String get videoCoinPrompt => 'Chọn số xu muốn tặng lần này';

  @override
  String videoCoinCount(int count) {
    return '$count xu';
  }

  @override
  String get videoCoinCaptchaFailed =>
      'Không tải được xác minh bảo mật khi tặng xu. Vui lòng thử lại sau.';

  @override
  String get videoFoldersLoadFailed =>
      'Không tải được thư mục yêu thích. Vui lòng thử lại.';

  @override
  String get videoCopyLinkFailed => 'Không sao chép được liên kết video';

  @override
  String get videoLinkCopied => 'Đã sao chép liên kết video';

  @override
  String get videoMore => 'Thêm';

  @override
  String get videoStoryMode => 'Vuốt để xem';

  @override
  String get videoDownload => 'Tải video xuống';

  @override
  String get videoAddedWatchLater => 'Đã thêm vào Xem sau';

  @override
  String get videoLiked => 'Đã thích';

  @override
  String videoLikeWithCount(String count) {
    return 'Thích $count';
  }

  @override
  String get videoCoinCheckStatus => 'Kiểm tra trạng thái xu';

  @override
  String videoCoinedCount(int count) {
    return 'Đã tặng $count xu';
  }

  @override
  String videoCoinWithCount(String count) {
    return 'Xu $count';
  }

  @override
  String get videoCheck => 'Kiểm tra';

  @override
  String get videoFavorited => 'Đã yêu thích';

  @override
  String videoFavoriteWithCount(String count) {
    return 'Yêu thích $count';
  }

  @override
  String get videoShare => 'Chia sẻ';

  @override
  String get videoOfficialPage => 'Trang chính thức';

  @override
  String get videoOfficialShort => 'Trang web';

  @override
  String get videoLike => 'Thích';

  @override
  String get videoCoin => 'Tặng xu';

  @override
  String get videoFavorite => 'Yêu thích';

  @override
  String get videoFavoriteTo => 'Lưu vào';

  @override
  String get videoNoFavoriteFolders =>
      'Bạn chưa có thư mục yêu thích nào. Hãy tạo trước trên Bilibili.';

  @override
  String videoAuthorStats(String followers, String likes) {
    return '$followers người theo dõi · $likes lượt thích';
  }

  @override
  String get videoRefreshAuthor => 'Làm mới thông tin người đăng';

  @override
  String get videoBranchLoading => 'Đang tải các lựa chọn cốt truyện…';

  @override
  String get videoBranchLoadFailed => 'Không tải được các lựa chọn cốt truyện';

  @override
  String get videoRetry => 'Thử lại';

  @override
  String get videoRestart => 'Xem lại từ đầu';

  @override
  String videoPartsHeading(int count) {
    return 'Các phần video · $count P';
  }

  @override
  String get videoJumpTop => 'Lên đầu';

  @override
  String get videoJumpBottom => 'Xuống cuối';

  @override
  String get videoJumpCurrent => 'Đến mục hiện tại';

  @override
  String get videoPlayAscending => 'Phát theo thứ tự';

  @override
  String get videoPlayDescending => 'Phát ngược';

  @override
  String get videoOrderAscending => 'Thuận';

  @override
  String get videoOrderDescending => 'Ngược';

  @override
  String videoPlayCount(String count) {
    return '$count lượt xem';
  }

  @override
  String get videoSubProcessing => 'Đang xử lý';

  @override
  String get videoSubReading => 'Đang tải';

  @override
  String get videoSubRefreshStatus => 'Làm mới trạng thái';

  @override
  String get videoSubscribed => 'Đã đăng ký';

  @override
  String get videoSubscribeCollection => 'Đăng ký bộ sưu tập';

  @override
  String get videoRefreshSubscription =>
      'Làm mới trạng thái đăng ký bộ sưu tập';

  @override
  String get videoUnsubscribeCollection => 'Hủy đăng ký bộ sưu tập';

  @override
  String get videoLoginFirst => 'Hãy đăng nhập trước để tiếp tục';

  @override
  String get videoUnsubscribed => 'Đã hủy đăng ký';

  @override
  String get videoSubscribedCollection => 'Đã đăng ký bộ sưu tập';

  @override
  String get videoCollapseParts => 'Thu gọn các phần';

  @override
  String get videoExpandParts => 'Mở rộng các phần';

  @override
  String get videoPartsLoadFailed => 'Không tải được các phần';

  @override
  String get videoNoParts => 'Chưa có phần nào';

  @override
  String get videoNoCommentInfo => 'Chưa có thông tin bình luận';

  @override
  String get videoPlayerNotReady => 'Trình phát chưa sẵn sàng';

  @override
  String get videoDanmakuSent => 'Đã gửi danmaku';

  @override
  String get videoDanmakuHintSignedIn =>
      'Gửi một danmaku thân thiện để chia sẻ khoảnh khắc';

  @override
  String get videoDanmakuHintGuest => 'Đăng nhập để gửi danmaku';

  @override
  String get videoDanmakuVerifyTooltip =>
      'Kiểm tra kết quả danmaku trước để tiếp tục gửi';

  @override
  String get videoDanmakuVerified => 'Đã kiểm tra';

  @override
  String get videoSending => 'Đang gửi';

  @override
  String get videoSend => 'Gửi';

  @override
  String get videoStaffTitle => 'Nhóm sáng tạo';

  @override
  String videoStaffCount(int count) {
    return '$count người';
  }

  @override
  String get videoCollapseStaff => 'Thu gọn nhóm sáng tạo';

  @override
  String get videoExpandStaff => 'Mở rộng nhóm sáng tạo';

  @override
  String get videoTagsLoading => 'Đang tải thẻ…';

  @override
  String get videoTagsLoadFailed => 'Không tải được thẻ. Nhấn để thử lại';

  @override
  String get videoTags => 'Thẻ';

  @override
  String videoSearchTag(String tag) {
    return 'Tìm: $tag';
  }

  @override
  String get videoDetailLoading => 'Đang tải chi tiết video…';

  @override
  String get videoDetailUnavailable => 'Không có chi tiết video';

  @override
  String get videoNoPlayableParts => 'Video này không có phần nào có thể phát';

  @override
  String get videoCollectionAndRelated => 'Tuyển tập và đề xuất';

  @override
  String get videoRelated => 'Đề xuất liên quan';

  @override
  String get videoSynopsis => 'Mô tả';

  @override
  String get videoCollapseInfo => 'Thu gọn thông tin video';

  @override
  String get videoLoadingNext => 'Đang tải video tiếp theo…';

  @override
  String get videoCollapse => 'Thu gọn';

  @override
  String get videoExpand => 'Mở rộng';

  @override
  String get videoInteractive => 'Video tương tác';

  @override
  String get videoNoDescription => 'Người đăng chưa viết mô tả';

  @override
  String get videoRelatedLoadStopped =>
      'Không tải được video liên quan. Đã dừng phát liên tục.';

  @override
  String get videoClosePlaylistTitle => 'Đóng danh sách phát?';

  @override
  String get videoClosePlaylistMessage =>
      'Sau khi đóng, video hiện tại sẽ phát như video thông thường.';

  @override
  String get videoRemovedFromWatchLater => 'Đã xóa khỏi Xem sau';

  @override
  String get videoRemoveUncertain =>
      'Chưa xác nhận được kết quả xóa. Hãy làm mới và kiểm tra danh sách Xem sau.';

  @override
  String get videoRelatedLoading => 'Đang tải video liên quan…';

  @override
  String get videoRelatedLoadFailed => 'Không tải được video liên quan';

  @override
  String get videoNoRelated => 'Chưa có video liên quan';

  @override
  String videoItemCount(int count) {
    return '$count mục';
  }

  @override
  String get videoClosePlaylistTooltip => 'Đóng danh sách phát';

  @override
  String get videoLoadPrevious => 'Tải các video trước đó';

  @override
  String get videoLoadMoreUploads => 'Tải thêm video đã đăng';

  @override
  String get videoLoadMoreVideos => 'Tải thêm video';

  @override
  String get browseAdjustSplitWidth =>
      'Điều chỉnh độ rộng bài viết và bình luận';

  @override
  String get browseAll => 'Tất cả';

  @override
  String get browseAllFeed => 'Tất cả bảng tin';

  @override
  String get browseAllMyFavorites => 'Tất cả mục yêu thích của tôi';

  @override
  String get browseAllSite => 'Toàn trang';

  @override
  String get browseAppIdentityUnsupported =>
      'Môi trường hiện tại chưa hỗ trợ thiết lập danh tính đề xuất của ứng dụng.';

  @override
  String get browseAppLoginExpired =>
      'Thông tin đăng nhập ứng dụng đã hết hạn. Hãy đăng nhập lại từ menu tài khoản.';

  @override
  String get browseAppSourceUnsupported =>
      'Dịch vụ đề xuất hiện chưa hỗ trợ nguồn ứng dụng';

  @override
  String browseAreaName(String name) {
    return 'Phân khu $name';
  }

  @override
  String get browseArticle => 'Bài viết';

  @override
  String get browseArticleCollection => 'Tuyển tập';

  @override
  String get browseArticleCollectionInvalid =>
      'Liên kết tuyển tập không hợp lệ';

  @override
  String get browseArticleComments => 'Bình luận bài viết';

  @override
  String get browseArticleCommentsClosed => 'Bài viết này đã đóng bình luận';

  @override
  String get browseArticleCommentsUnsupported =>
      'Bài viết này chưa hỗ trợ bình luận. Hãy xem trên trang chính thức.';

  @override
  String browseArticleCount(String count) {
    return '$count bài viết';
  }

  @override
  String get browseArticleLinkCopied => 'Đã sao chép liên kết bài viết';

  @override
  String get browseArticleLinkInvalid => 'Liên kết bài viết không hợp lệ';

  @override
  String get browseArticleListNotFound =>
      'Tuyển tập không tồn tại hoặc đã bị xóa';

  @override
  String get browseArticleLoadFailed =>
      'Không tải được bài viết. Vui lòng thử lại sau.';

  @override
  String get browseArticleNotFound => 'Bài viết không tồn tại hoặc đã bị xóa';

  @override
  String get browseArticleSaveUncertain =>
      'Chưa xác nhận được kết quả yêu thích. Hãy làm mới để kiểm tra hoặc thử lại thủ công.';

  @override
  String get browseArticleServiceUnavailable =>
      'Dịch vụ bài viết hiện không khả dụng';

  @override
  String browseArticleWithId(String id) {
    return 'Bài viết $id';
  }

  @override
  String get browseAuthorsLoadFailedTap =>
      'Không tải được danh sách người đăng. Nhấn để thử lại.';

  @override
  String get browseAuthorsNoNew =>
      'Không có người đăng mới. Hãy thử lại để tiếp tục tải.';

  @override
  String get browseAuthorsPageStalled =>
      'Phân trang danh sách người đăng không tiến triển. Vui lòng thử lại.';

  @override
  String get browseBack => 'Quay lại';

  @override
  String get browseBackToChat => 'Quay lại trò chuyện';

  @override
  String get browseCannotEditFolder =>
      'Tài khoản này không thể sửa thư mục này';

  @override
  String get browseCannotOpenBrowser =>
      'Không mở được trình duyệt. Vui lòng thử lại sau.';

  @override
  String get browseCannotOpenLink =>
      'Không mở được liên kết. Vui lòng thử lại sau.';

  @override
  String get browseCannotOpenRecommendation =>
      'Không mở được đề xuất này. Vui lòng thử lại sau.';

  @override
  String get browseCannotOpenWebsite => 'Không mở được trang web chính thức';

  @override
  String get browseCategoriesLoadFailed => 'Không tải được danh sách phân khu';

  @override
  String get browseCategoryAnimals => 'Động vật';

  @override
  String get browseCategoryAnimation => 'Hoạt hình';

  @override
  String get browseCategoryArticle => 'Bài viết';

  @override
  String get browseCategoryArticleList => 'Tuyển tập';

  @override
  String get browseCategoryCinema => 'Phim';

  @override
  String get browseCategoryCourse => 'Khóa học';

  @override
  String get browseCategoryEntertainment => 'Giải trí';

  @override
  String get browseCategoryFashion => 'Thời trang';

  @override
  String get browseCategoryFilmTv => 'Phim ảnh';

  @override
  String get browseCategoryFood => 'Ẩm thực';

  @override
  String get browseCategoryGaming => 'Trò chơi';

  @override
  String get browseCategoryKichiku => 'Kichiku';

  @override
  String get browseCategoryKnowledge => 'Kiến thức';

  @override
  String get browseCategoryLifestyle => 'Đời sống';

  @override
  String get browseCategoryMusic => 'Âm nhạc';

  @override
  String get browseCategoryTech => 'Công nghệ';

  @override
  String get browseChat => 'Trò chuyện';

  @override
  String get browseClearHistory => 'Xóa lịch sử';

  @override
  String get browseClearHistoryBody =>
      'Thao tác này sẽ xóa toàn bộ lịch sử xem trên đám mây của tài khoản này ở mọi thiết bị, gồm video, phim, trực tiếp, bài viết và khóa học. Không thể hoàn tác.';

  @override
  String get browseClearHistoryTitle => 'Xóa toàn bộ lịch sử xem?';

  @override
  String get browseClearSearch => 'Xóa nội dung tìm kiếm';

  @override
  String get browseClearUncertain =>
      'Kết quả xóa chưa xác nhận. Hãy làm mới để kiểm tra.';

  @override
  String get browseCloudHistoryCleared => 'Đã xóa lịch sử xem trên đám mây';

  @override
  String get browseCollapse => 'Thu gọn';

  @override
  String get browseCollapseAreas => 'Thu gọn phân khu';

  @override
  String get browseCollapseLiveInfo => 'Thu gọn thông tin phát trực tiếp';

  @override
  String get browseCollapseRoomDetails => 'Thu gọn chi tiết phòng';

  @override
  String get browseCollapseSearch => 'Thu gọn tìm kiếm';

  @override
  String get browseCollection => 'Bộ sưu tập';

  @override
  String get browseCollectionEmpty => 'Tuyển tập này chưa có bài viết';

  @override
  String get browseCollectionLoadFailed => 'Không tải được tuyển tập';

  @override
  String browseCollectionWithId(String id) {
    return 'Tuyển tập $id';
  }

  @override
  String get browseComment => 'Bình luận';

  @override
  String get browseConfirmCancel => 'Xác nhận hủy';

  @override
  String get browseConfirmClear => 'Xác nhận xóa';

  @override
  String get browseConfirmDelete => 'Xác nhận xóa';

  @override
  String get browseContentLoadFailed =>
      'Không tải được nội dung. Vui lòng thử lại.';

  @override
  String get browseCopyFailed => 'Sao chép thất bại. Vui lòng thử lại.';

  @override
  String get browseCopyLink => 'Sao chép liên kết';

  @override
  String browseCreatedOn(String date) {
    return 'Tạo ngày $date';
  }

  @override
  String get browseCreatedUnknown => 'Không rõ thời gian tạo';

  @override
  String get browseDanmakuSendFailed =>
      'Gửi bình luận chạy thất bại. Vui lòng thử lại sau.';

  @override
  String get browseDanmakuSent => 'Đã gửi bình luận chạy';

  @override
  String get browseDeleteFolder => 'Xóa thư mục';

  @override
  String browseDeleteFolderConfirm(String title) {
    return 'Xóa thư mục “$title”? Các mục yêu thích bên trong cũng sẽ bị xóa. Không thể hoàn tác.';
  }

  @override
  String get browseDeleteFolderUnavailable => 'Hiện không thể xóa thư mục';

  @override
  String get browseDeleteRecord => 'Xóa bản ghi';

  @override
  String get browseDeleting => 'Đang xóa';

  @override
  String get browseDescriptionOptional => 'Mô tả (không bắt buộc)';

  @override
  String get browseDesktopSourceUnsupported =>
      'Dịch vụ đề xuất hiện chưa hỗ trợ nguồn máy tính';

  @override
  String get browseDynamicCursorStalled =>
      'Phân trang bảng tin không tiến triển. Vui lòng thử lại.';

  @override
  String get browseDynamicFilterUnavailable =>
      'Hiện không thể lọc bảng tin theo người đăng';

  @override
  String get browseEditFolderTitle => 'Sửa thư mục';

  @override
  String get browseEditInfo => 'Sửa thông tin';

  @override
  String get browseEmoticonHint =>
      'Chọn rồi nhấn Gửi. Biểu tượng bị khóa hiển thị theo quyền của tài khoản.';

  @override
  String get browseEmoticonsLoadFailed =>
      'Không tải được biểu tượng cảm xúc. Vui lòng thử lại.';

  @override
  String get browseExpand => 'Mở rộng';

  @override
  String get browseExpandAreas => 'Mở rộng phân khu';

  @override
  String get browseExpandLiveInfo => 'Mở rộng thông tin phát trực tiếp';

  @override
  String get browseExpandRoomDetails => 'Mở rộng chi tiết phòng';

  @override
  String get browseExpandSearch => 'Mở rộng tìm kiếm';

  @override
  String get browseFavorite => 'Yêu thích';

  @override
  String get browseFavoriteFilterUnavailable =>
      'Hiện không thể lọc nội dung yêu thích';

  @override
  String get browseFavoriteFolder => 'Thư mục';

  @override
  String get browseFavoriteMissingId =>
      'Mục yêu thích thiếu mã video. Vui lòng làm mới.';

  @override
  String get browseFavoriteSnapshotExpired =>
      'Bản chụp danh sách yêu thích đã hết hạn. Hãy làm mới rồi thử lại.';

  @override
  String get browseFavoritesLoadTimeout =>
      'Tải mục yêu thích bị quá thời gian. Vui lòng thử lại.';

  @override
  String get browseFavoritesNoPlayable =>
      'Trang yêu thích này chưa có video có thể phát';

  @override
  String get browseFavoritesVideoGone =>
      'Video này không còn ở trang yêu thích hiện tại. Hãy làm mới rồi thử lại.';

  @override
  String get browseFeaturedLoadFailed =>
      'Không tải được mục Nổi bật. Vui lòng thử lại.';

  @override
  String get browseFeaturedNoMatch => 'Lô này không có video phù hợp';

  @override
  String get browseFeaturedUnavailable =>
      'Dịch vụ Nổi bật thịnh hành hiện không khả dụng';

  @override
  String get browseFeedbackLimit =>
      'Đã đạt giới hạn thao tác phản hồi cho phiên duyệt này';

  @override
  String get browseFeedbackReasonRequired =>
      'Hãy chọn lý do phản hồi cho video này';

  @override
  String get browseFeedbackTooMany =>
      'Quá nhiều thao tác phản hồi. Vui lòng thử lại sau.';

  @override
  String get browseFeedbackUnavailable => 'Hiện không thể gửi phản hồi đề xuất';

  @override
  String get browseFeedbackUncertain =>
      'Chưa thể xác nhận kết quả phản hồi. Bạn có thể thử lại thủ công.';

  @override
  String get browseFeedbackUnsupported =>
      'Đề xuất này chưa hỗ trợ phản hồi. Hãy làm mới rồi thử lại.';

  @override
  String get browseFolderActionFailed =>
      'Thao tác thư mục thất bại. Vui lòng thử lại.';

  @override
  String get browseFolderDeleteFailed =>
      'Xóa thư mục thất bại. Vui lòng thử lại.';

  @override
  String get browseFolderDeleteUncertain =>
      'Chưa xác nhận được việc xóa thư mục. Hãy làm mới danh sách để kiểm tra.';

  @override
  String get browseFolderDeleted => 'Đã xóa thư mục';

  @override
  String get browseFolderName => 'Tên thư mục';

  @override
  String get browseFolderNameRequired => 'Vui lòng nhập tên thư mục yêu thích';

  @override
  String get browseFolderSaveUncertain =>
      'Chưa thể xác nhận kết quả lưu. Hãy đọc lại thông tin máy chủ trước.';

  @override
  String get browseFolderServerInfoLoaded =>
      'Đã đọc thông tin từ máy chủ. Hãy kiểm tra trước khi lưu.';

  @override
  String get browseFolderUpdated => 'Đã cập nhật thư mục';

  @override
  String get browseFollowAnime => 'Theo dõi anime';

  @override
  String get browseFollowDrama => 'Theo dõi phim bộ';

  @override
  String get browseHistoryActionUncertain =>
      'Chưa thể xác nhận kết quả. Hãy làm mới lịch sử để kiểm tra.';

  @override
  String get browseHistoryActions => 'Thao tác lịch sử';

  @override
  String get browseHistoryCursorStalled =>
      'Phân trang lịch sử không tiến triển. Hãy làm mới rồi thử lại.';

  @override
  String get browseHistoryEmptyAll => 'Chưa có lịch sử xem trên đám mây';

  @override
  String browseHistoryEmptyCategory(String category) {
    return 'Chưa có lịch sử xem $category';
  }

  @override
  String get browseHistoryLimitReached =>
      'Đã hiển thị 500 bản ghi. Hãy đổi từ khóa để tiếp tục tìm.';

  @override
  String get browseHistoryLoadFailed => 'Không tải được lịch sử';

  @override
  String get browseHistoryLoginRequired =>
      'Hãy đăng nhập để xem lịch sử xem trên đám mây';

  @override
  String get browseHistoryMissingId =>
      'Bản ghi này thiếu mã lịch sử. Hãy làm mới rồi thử lại.';

  @override
  String get browseHistoryNoNewRecords =>
      'Nhiều trang liên tiếp không có bản ghi mới. Hãy thử lại để tiếp tục tải.';

  @override
  String get browseHistoryNoResults =>
      'Không tìm thấy bản ghi phù hợp. Hãy thử từ khóa khác.';

  @override
  String get browseHistoryUnavailable => 'Thao tác lịch sử hiện không khả dụng';

  @override
  String get browseIncludedInCollection => 'Thuộc tuyển tập';

  @override
  String get browseInvalidCinemaUrl => 'Liên kết phim không hợp lệ';

  @override
  String get browseInvalidLiveUrl =>
      'Liên kết phòng phát trực tiếp không hợp lệ';

  @override
  String browseItemCount(String count) {
    return '$count mục';
  }

  @override
  String get browseLastSeenHere => 'Bạn đã xem đến đây';

  @override
  String get browseLegacyLoginCleanupFailed =>
      'Không xóa được thông tin đăng nhập cũ. Vui lòng đăng nhập lại.';

  @override
  String get browseLegacyLoginInvalid =>
      'Thông tin đăng nhập cũ không hợp lệ. Hãy đăng nhập lại từ menu tài khoản.';

  @override
  String get browseLike => 'Thích';

  @override
  String get browseLinkCopied => 'Đã sao chép liên kết';

  @override
  String get browseLiveAuthFailed =>
      'Xác thực bình luận chạy trực tiếp thất bại. Hãy làm mới hoặc đăng nhập lại.';

  @override
  String get browseLiveChatRefreshFailed =>
      'Hiện không cập nhật được tin nhắn cũ';

  @override
  String get browseLiveConnectInterrupted =>
      'Kết nối bình luận chạy trực tiếp tạm thời bị gián đoạn';

  @override
  String get browseLiveConnectTimeout =>
      'Kết nối bình luận chạy trực tiếp bị quá thời gian';

  @override
  String get browseLiveDanmakuConnectFailed =>
      'Hiện không kết nối được bình luận chạy trực tiếp. Vui lòng thử lại.';

  @override
  String get browseLiveDanmakuConnected =>
      'Đã kết nối bình luận chạy trực tiếp';

  @override
  String get browseLiveDanmakuConnecting =>
      'Đang kết nối bình luận chạy trực tiếp…';

  @override
  String get browseLiveDanmakuDisconnected =>
      'Đã ngắt kết nối bình luận chạy trực tiếp';

  @override
  String get browseLiveDanmakuPaused => 'Đã tạm dừng bình luận chạy trực tiếp';

  @override
  String get browseLiveDanmakuReconnecting =>
      'Đang kết nối lại bình luận chạy trực tiếp…';

  @override
  String get browseLiveEmoticons => 'Biểu tượng cảm xúc trực tiếp';

  @override
  String get browseLiveHistoryPolling => 'Tin nhắn cũ · làm mới định kỳ';

  @override
  String get browseLiveHistoryReportFailed =>
      'Không báo cáo được lịch sử xem trực tiếp';

  @override
  String get browseLiveLimited =>
      'Yêu cầu bình luận chạy trực tiếp bị giới hạn. Vui lòng thử lại sau.';

  @override
  String get browseLiveNow => 'Đang phát trực tiếp';

  @override
  String get browseLiveNowDot => '● Đang phát';

  @override
  String get browseLiveProtocolIncompatible =>
      'Dữ liệu bình luận chạy trực tiếp chưa tương thích. Vui lòng thử lại.';

  @override
  String get browseLiveRoomInvalid => 'Mã phòng trực tiếp không hợp lệ';

  @override
  String get browseLiveRoomLoadFailed =>
      'Hiện không tải được phòng trực tiếp. Vui lòng thử lại.';

  @override
  String get browseLiveSendRejected =>
      'Gửi bị từ chối. Hãy kiểm tra trạng thái cấm chat, độ dài tin nhắn hoặc quyền dùng biểu tượng.';

  @override
  String get browseLiveSendUncertain =>
      'Chưa thể xác nhận kết quả gửi. Hãy kiểm tra khung chat trước khi gửi lại.';

  @override
  String get browseLiveSuperChatRefreshFailed =>
      'Hiện không cập nhật được Super Chat';

  @override
  String get browseLoadMore => 'Tải thêm';

  @override
  String get browseLoadMoreAuthors => 'Tải thêm người đăng';

  @override
  String get browseLoadMoreFailed => 'Tải thêm thất bại';

  @override
  String get browseLoading => 'Đang tải';

  @override
  String get browseLoadingArticle => 'Đang tải bài viết…';

  @override
  String get browseLoadingCollection => 'Đang tải tuyển tập…';

  @override
  String get browseLoadingLiveRoom => 'Đang tải phòng trực tiếp…';

  @override
  String get browseLoadingRecentMessages => 'Đang tải tin nhắn gần đây…';

  @override
  String get browseLoadingSc => 'Đang tải SC…';

  @override
  String get browseLoginRequired => 'Vui lòng đăng nhập trước';

  @override
  String get browseLoginStateChanged =>
      'Trạng thái đăng nhập đã thay đổi. Hãy đóng rồi mở lại.';

  @override
  String get browseMoreActions => 'Thao tác khác';

  @override
  String get browseMoreContentLoadFailed => 'Không tải thêm được nội dung';

  @override
  String get browseMoreHistoryLoadFailed => 'Không tải thêm được lịch sử';

  @override
  String get browseNoChatMessages => 'Chưa có tin nhắn';

  @override
  String get browseNoFeedbackReasons => 'Đề xuất này chưa có lý do phản hồi';

  @override
  String get browseNoLiveEmoticons => 'Phòng này chưa có biểu tượng cảm xúc';

  @override
  String get browseNoMatchingFavorites =>
      'Không tìm thấy video yêu thích phù hợp';

  @override
  String get browseNoNewContentRetry =>
      'Nhiều trang liên tiếp không có nội dung mới. Hãy thử lại để tiếp tục tải.';

  @override
  String get browseNoNewVideosRetry =>
      'Nhiều trang liên tiếp không có video mới. Hãy thử lại để tiếp tục tải.';

  @override
  String get browseNoSc => 'Chưa có SC';

  @override
  String get browseNoUpdates => 'Chưa có cập nhật';

  @override
  String get browseNoVideosHere => 'Hiện chưa có video';

  @override
  String get browseNotInterested => 'Không quan tâm';

  @override
  String get browseNotLive => 'Chưa phát';

  @override
  String get browseNotLiveDot => '● Chưa phát';

  @override
  String get browseNotUnlockedYet => 'Chưa mở khóa';

  @override
  String get browseNothingHere => 'Hiện chưa có nội dung';

  @override
  String get browseOnlyDeleteOwnFolder =>
      'Bạn chỉ có thể xóa thư mục do mình tạo';

  @override
  String get browseOnlyEditOwnFolder =>
      'Bạn chỉ có thể sửa thư mục do mình tạo';

  @override
  String get browseOnlyOperateOwnFolder =>
      'Bạn chỉ có thể thao tác với thư mục do mình tạo';

  @override
  String get browseOpenExternal => 'Mở bên ngoài ↗';

  @override
  String get browseOpenInBrowser => 'Mở trong trình duyệt';

  @override
  String get browsePgcBusy =>
      'Yêu cầu chi tiết phim đang quá tải. Vui lòng thử lại sau.';

  @override
  String browsePgcCollapseInfo(String kind) {
    return 'Thu gọn thông tin $kind';
  }

  @override
  String get browsePgcCopyLink => 'Sao chép liên kết phát';

  @override
  String get browsePgcCourseBusy =>
      'Yêu cầu chi tiết khóa học đang quá tải. Vui lòng thử lại sau.';

  @override
  String get browsePgcCourseCatalog => 'Mục lục khóa học';

  @override
  String get browsePgcCourseHistoryFailed =>
      'Không đọc được lịch sử học. Bắt đầu từ bài học đầu tiên có thể phát.';

  @override
  String get browsePgcCourseLoadFailed =>
      'Hiện không tải được chi tiết khóa học. Vui lòng thử lại.';

  @override
  String browsePgcDanmakuCount(String count) {
    return '$count bình luận chạy';
  }

  @override
  String get browsePgcDanmakuHint =>
      'Gửi một bình luận chạy thân thiện để ghi dấu khoảnh khắc';

  @override
  String browsePgcDetailUnavailable(String kind) {
    return 'Hiện không tải được chi tiết $kind';
  }

  @override
  String get browsePgcDownloadEpisodes => 'Tải các tập';

  @override
  String get browsePgcEpisodes => 'Chọn tập';

  @override
  String browsePgcExpandInfo(String kind) {
    return 'Mở rộng thông tin $kind';
  }

  @override
  String browsePgcFollowCount(String count) {
    return '$count theo dõi';
  }

  @override
  String get browsePgcFollowFailed =>
      'Thao tác theo dõi thất bại. Vui lòng thử lại sau.';

  @override
  String get browsePgcFollowLogin => 'Hãy đăng nhập trước khi theo dõi anime';

  @override
  String get browsePgcFollowLoginDrama =>
      'Hãy đăng nhập trước khi theo dõi phim bộ';

  @override
  String get browsePgcFollowUncertain =>
      'Chưa thể xác nhận kết quả theo dõi. Hãy làm mới trạng thái trước khi thao tác lại.';

  @override
  String get browsePgcFollowedAnime => 'Đang theo dõi';

  @override
  String get browsePgcFollowedDrama => 'Đang theo dõi';

  @override
  String get browsePgcHistoryFailed =>
      'Không đọc được lịch sử xem. Bắt đầu từ tập đầu tiên.';

  @override
  String browsePgcInstructor(String name) {
    return 'Giảng viên · $name';
  }

  @override
  String get browsePgcKindCourse => 'khóa học';

  @override
  String get browsePgcKindFilm => 'phim';

  @override
  String get browsePgcLessonNotFound => 'Không tìm thấy bài học được chỉ định';

  @override
  String get browsePgcLessons => 'Bài học';

  @override
  String get browsePgcLoadFailed =>
      'Hiện không tải được chi tiết phim. Vui lòng thử lại.';

  @override
  String browsePgcLoadingDetail(String kind) {
    return 'Đang tải chi tiết $kind…';
  }

  @override
  String get browsePgcMissingCourseId => 'Thiếu mã khóa học hoặc bài học';

  @override
  String get browsePgcMissingSeasonId => 'Thiếu mã phim hoặc tác phẩm';

  @override
  String browsePgcMoreActions(String kind) {
    return 'Thao tác khác với $kind';
  }

  @override
  String get browsePgcNoEpisodes => 'Chưa có tập phim';

  @override
  String get browsePgcNoLessons => 'Chưa có bài học';

  @override
  String get browsePgcNoLessonsInCourse => 'Khóa học này chưa có bài học';

  @override
  String get browsePgcNoSelectableEpisodes =>
      'Tác phẩm này chưa có tập để chọn';

  @override
  String get browsePgcNoSynopsis => 'Chưa có giới thiệu';

  @override
  String browsePgcRating(String score) {
    return '$score điểm';
  }

  @override
  String browsePgcRefreshDetail(String kind) {
    return 'Làm mới chi tiết $kind';
  }

  @override
  String get browsePgcRefreshFollowAnime => 'Làm mới trạng thái theo dõi';

  @override
  String get browsePgcRefreshFollowDrama => 'Làm mới trạng thái theo dõi';

  @override
  String get browsePgcSendUncertain =>
      'Chưa thể xác nhận kết quả gửi. Hãy kiểm tra trước khi gửi lại. Hệ thống không tự thử lại.';

  @override
  String browsePgcSeriesTitle(String title) {
    return 'Series $title';
  }

  @override
  String get browsePgcSignInPurchased => 'Đăng nhập tài khoản đã mua';

  @override
  String get browsePgcSignInToFollowAnime => 'Đăng nhập để theo dõi';

  @override
  String get browsePgcSignInToFollowDrama => 'Đăng nhập để theo dõi';

  @override
  String get browsePgcSynopsis => 'Giới thiệu';

  @override
  String get browsePgcUnfollowAnime => 'Bỏ theo dõi';

  @override
  String get browsePgcUnfollowDrama => 'Bỏ theo dõi';

  @override
  String get browsePgcVerifyToResume =>
      'Hãy đối chiếu kết quả bình luận chạy trước để tiếp tục gửi';

  @override
  String get browsePgcVipColorDanmaku =>
      'Bình luận chạy màu cần quyền lợi hội viên còn hiệu lực';

  @override
  String get browsePlayAll => 'Phát tất cả';

  @override
  String browsePlays(String count) {
    return '$count lượt phát';
  }

  @override
  String get browsePopularLoadFailed => 'Không tải được nội dung thịnh hành';

  @override
  String browsePopularity(String value) {
    return 'Độ hot $value';
  }

  @override
  String get browsePrivate => 'Riêng tư';

  @override
  String get browsePrivateFolder => 'Thư mục riêng tư';

  @override
  String get browseProcessing => 'Đang xử lý';

  @override
  String get browsePublic => 'Công khai';

  @override
  String get browsePublicVisible => 'Công khai, mọi người đều thấy';

  @override
  String get browsePublishTimeRateLimited => 'Quá nhiều yêu cầu thời gian đăng';

  @override
  String get browseRankingUnavailable =>
      'Dịch vụ bảng xếp hạng hiện không khả dụng';

  @override
  String browseReadsCount(String count) {
    return '$count lượt đọc';
  }

  @override
  String get browseRecentUpdates => 'Cập nhật gần đây';

  @override
  String get browseRecommendationTypeUnsupported =>
      'Chưa hỗ trợ mở loại đề xuất này';

  @override
  String get browseReconnectDanmaku => 'Kết nối lại bình luận chạy';

  @override
  String get browseRecordDeleted => 'Đã xóa bản ghi xem';

  @override
  String get browseRefresh => 'Làm mới';

  @override
  String get browseRefreshAuthors => 'Làm mới danh sách người đăng';

  @override
  String get browseRefreshCloudHistory => 'Làm mới lịch sử xem trên đám mây';

  @override
  String get browseRefreshLikeState => 'Làm mới trạng thái thích';

  @override
  String get browseRefreshMessages => 'Làm mới tin nhắn';

  @override
  String get browseRefreshSc => 'Làm mới SC';

  @override
  String get browseRefreshStatus => 'Làm mới trạng thái';

  @override
  String get browseRefreshVideos => 'Làm mới video';

  @override
  String get browseReload => 'Đọc lại';

  @override
  String get browseRelogForFeedback =>
      'Hãy đăng nhập lại từ menu tài khoản trước khi phản hồi đề xuất của ứng dụng';

  @override
  String get browseRemoveLimit =>
      'Đã đạt giới hạn thao tác xóa cho phiên duyệt này';

  @override
  String get browseRemovedFromWatchLater => 'Đã xóa khỏi Xem sau';

  @override
  String get browseRequestCancelled => 'Yêu cầu đã bị hủy';

  @override
  String get browseRetry => 'Thử lại';

  @override
  String browseRoomId(String id) {
    return 'Phòng $id';
  }

  @override
  String get browseSave => 'Lưu';

  @override
  String get browseSaving => 'Đang lưu…';

  @override
  String browseScTotal(String count) {
    return 'Tổng $count SC';
  }

  @override
  String get browseSearchHistory => 'Tìm trong lịch sử xem';

  @override
  String browseSecondsLeft(String seconds) {
    return 'Còn $seconds giây';
  }

  @override
  String get browseSectionAnimeIndex => 'Danh mục anime';

  @override
  String get browseSectionDefaultFolder => 'Thư mục mặc định';

  @override
  String get browseSectionDocumentary => 'Phim tài liệu';

  @override
  String get browseSectionGuochuangIndex => 'Danh mục hoạt hình Trung Quốc';

  @override
  String get browseSectionImageText => 'Bài đăng';

  @override
  String get browseSectionLatestVideos => 'Video mới nhất';

  @override
  String get browseSectionMovies => 'Phim điện ảnh';

  @override
  String get browseSectionMyAnime => 'Anime theo dõi';

  @override
  String get browseSectionMyDrama => 'Phim bộ theo dõi';

  @override
  String get browseSectionMyFolders => 'Thư mục của tôi';

  @override
  String get browseSectionPopularAll => 'Thịnh hành';

  @override
  String get browseSectionPrecious => 'Phải xem';

  @override
  String get browseSectionSchedule => 'Lịch phát sóng';

  @override
  String get browseSectionSubscriptions => 'Bộ sưu tập và đăng ký';

  @override
  String get browseSectionTv => 'Phim truyền hình';

  @override
  String get browseSectionUnfinished => 'Chưa xem xong';

  @override
  String get browseSectionVariety => 'Tạp kỹ';

  @override
  String get browseSectionVideo => 'Video';

  @override
  String get browseSectionWeekly => 'Nên xem hằng tuần';

  @override
  String get browseSend => 'Gửi';

  @override
  String get browseSendFriendlyDanmaku => 'Gửi một bình luận chạy thân thiện';

  @override
  String get browseSending => 'Đang gửi';

  @override
  String get browseShare => 'Chia sẻ';

  @override
  String get browseShareToMessages => 'Chia sẻ qua tin nhắn';

  @override
  String browseShowingEntries(String count) {
    return 'Đã hiển thị $count mục. Làm mới để tải lại.';
  }

  @override
  String get browseSignInAccount => 'Đăng nhập tài khoản';

  @override
  String get browseSignInToGiveFeedback =>
      'Hãy đăng nhập trước khi phản hồi đề xuất';

  @override
  String get browseSignInToSendDanmaku => 'Đăng nhập để gửi bình luận chạy';

  @override
  String browseSignInToView(String name) {
    return 'Đăng nhập để xem $name';
  }

  @override
  String browseSplitRatio(String percent, String rest) {
    return 'Bài viết $percent% · Bình luận $rest%';
  }

  @override
  String get browseSplitSaveFailed =>
      'Không lưu được tỷ lệ chia cột. Vui lòng thử lại.';

  @override
  String get browseStreamerInvalid => 'Tài khoản streamer không hợp lệ';

  @override
  String get browseStreamerOffline => 'Streamer chưa phát trực tiếp';

  @override
  String browseSuperChatSemantics(String name, String price) {
    return '$name, Super Chat $price nhân dân tệ';
  }

  @override
  String get browseSwitchToAscending => 'Chuyển sang thứ tự tăng dần';

  @override
  String get browseSwitchToDescending => 'Chuyển sang thứ tự giảm dần';

  @override
  String get browseSwitchToGrid => 'Chuyển sang lưới';

  @override
  String get browseSwitchToList => 'Chuyển sang danh sách';

  @override
  String get browseUndoUncertain =>
      'Chưa thể xác nhận kết quả hoàn tác. Bạn có thể thử lại thủ công.';

  @override
  String get browseUnfavorite => 'Bỏ yêu thích';

  @override
  String browseUnfavoriteConfirm(String title) {
    return 'Gỡ “$title” khỏi thư mục này?';
  }

  @override
  String get browseUnfavoriteFailed =>
      'Bỏ yêu thích thất bại. Vui lòng thử lại.';

  @override
  String get browseUnfavoriteUnavailable => 'Hiện không thể bỏ yêu thích';

  @override
  String get browseUnfavoriteUncertain =>
      'Chưa xác nhận được việc bỏ yêu thích. Hãy làm mới danh sách để kiểm tra.';

  @override
  String get browseUnfavorited => 'Đã bỏ yêu thích';

  @override
  String get browseUnlike => 'Bỏ thích';

  @override
  String get browseUnsubscribe => 'Hủy đăng ký';

  @override
  String browseUnsubscribeConfirm(String title) {
    return 'Hủy đăng ký “$title”?';
  }

  @override
  String get browseUnsubscribeUnavailable => 'Hiện không thể hủy đăng ký';

  @override
  String get browseUnsubscribeUncertain =>
      'Chưa xác nhận được việc hủy đăng ký. Hãy làm mới danh sách để kiểm tra.';

  @override
  String get browseUnsubscribed => 'Đã hủy đăng ký';

  @override
  String get browseUnsubscribing => 'Đang hủy đăng ký';

  @override
  String get browseVerified => 'Đã đối chiếu';

  @override
  String get browseVideoLoadFailed =>
      'Không tải được video. Vui lòng thử lại sau.';

  @override
  String get browseVideoNotInFavoritesQueue =>
      'Video này không có trong danh sách phát của thư mục. Hãy làm mới rồi thử lại.';

  @override
  String get browseVideoNotInList =>
      'Video này không còn trong danh sách. Hãy làm mới rồi thử lại.';

  @override
  String get browseViewCollection => 'Xem tuyển tập';

  @override
  String browseViewImage(String index) {
    return 'Xem ảnh $index';
  }

  @override
  String browseViewSuperChats(String count) {
    return 'Xem Super Chat, tổng $count';
  }

  @override
  String get browseViewersNoData => 'Chưa có dữ liệu số người đang xem';

  @override
  String get browseViewersUnknown => 'Chưa rõ số người xem';

  @override
  String browseViewersWatching(String value) {
    return '$value người đang xem';
  }

  @override
  String browseViewersWatchingNow(String value) {
    return 'Hiện có $value người đang xem';
  }

  @override
  String get browseVisibleOnlyToMe => 'Chỉ mình bạn thấy';

  @override
  String get browseWatchLaterMissingId =>
      'Mục Xem sau thiếu mã video. Vui lòng làm mới.';

  @override
  String get browseWatchLaterRemoveUnavailable =>
      'Hiện không thể xóa khỏi Xem sau';

  @override
  String get browseWatchLaterRemoveUncertain =>
      'Chưa thể xác nhận kết quả xóa. Hãy làm mới danh sách Xem sau để kiểm tra.';

  @override
  String get browseWatchLaterUnrecognized =>
      'Không nhận dạng được video Xem sau';

  @override
  String browseWatchedAt(String time) {
    return 'Đã xem lúc $time';
  }

  @override
  String browseWatchedCount(String value) {
    return '$value người đã xem';
  }

  @override
  String get browseWatchedNoData => 'Chưa có dữ liệu số người đã xem';

  @override
  String browseWordCount(String count) {
    return '$count từ';
  }

  @override
  String get appName => 'BiliSail';

  @override
  String get playbackWindowTitle => 'BiliSail · Phát lại';

  @override
  String get actionCancel => 'Hủy';

  @override
  String get actionExit => 'Thoát';

  @override
  String get optionAutomatic => 'Tự động';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navFeatured => 'Nổi bật';

  @override
  String get navDynamic => 'Bảng tin';

  @override
  String get navLive => 'Trực tiếp';

  @override
  String get navMine => 'Của tôi';

  @override
  String get navMessages => 'Tin nhắn';

  @override
  String get navDownloads => 'Tải xuống';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get watchHistory => 'Lịch sử xem';

  @override
  String get channelRecommended => 'Đề xuất';

  @override
  String get channelPopular => 'Thịnh hành';

  @override
  String get channelDynamic => 'Bảng tin';

  @override
  String get channelVideoDynamic => 'Bảng tin video';

  @override
  String get channelLive => 'Trực tiếp';

  @override
  String get channelBangumi => 'Anime';

  @override
  String get channelGuochuang => 'Hoạt hình Trung Quốc';

  @override
  String get channelCinema => 'Rạp chiếu';

  @override
  String get channelCategories => 'Phân mục';

  @override
  String get channelRanking => 'Bảng xếp hạng';

  @override
  String get channelWatchLater => 'Xem sau';

  @override
  String get channelFavorites => 'Yêu thích của tôi';

  @override
  String get liveSectionRecommended => 'Trực tiếp đề xuất';

  @override
  String get liveSectionFollowing => 'Đang theo dõi';

  @override
  String get liveSectionHistory => 'Lịch sử xem';

  @override
  String get tabBrowse => 'Duyệt';

  @override
  String get tabSearch => 'Tìm kiếm';

  @override
  String tabSearchQuery(String query) {
    return 'Tìm kiếm: $query';
  }

  @override
  String get tabMessages => 'Tin nhắn của tôi';

  @override
  String get tabOffline => 'Phát ngoại tuyến';

  @override
  String tabCourse(String id) {
    return 'Khóa học · $id';
  }

  @override
  String tabPgc(String id) {
    return 'Phim & series · $id';
  }

  @override
  String tabLiveRoom(String id) {
    return 'Trực tiếp · $id';
  }

  @override
  String tabProfile(String id) {
    return 'Trang người dùng · $id';
  }

  @override
  String tabTopic(String id) {
    return 'Chủ đề · $id';
  }

  @override
  String tabArticle(String id) {
    return 'Bài viết · $id';
  }

  @override
  String tabArticleCollection(String id) {
    return 'Tuyển tập bài viết · $id';
  }

  @override
  String get tabDynamicDetail => 'Chi tiết bài đăng';

  @override
  String tabBrowsePrefixed(String title) {
    return 'Duyệt · $title';
  }

  @override
  String tabClose(String title) {
    return 'Đóng $title';
  }

  @override
  String get tabMute => 'Tắt tiếng thẻ';

  @override
  String get tabUnmute => 'Bật tiếng thẻ';

  @override
  String get tabNew => 'Thẻ mới';

  @override
  String tabLimitReached(int count) {
    return 'Bạn chỉ có thể mở tối đa $count thẻ. Hãy đóng bớt thẻ không dùng trước.';
  }

  @override
  String get exitTitle => 'Thoát BiliSail?';

  @override
  String get exitMessage => 'Bạn có chắc muốn thoát ứng dụng không?';

  @override
  String get playbackWindowFailed =>
      'Không thể mở cửa sổ phát riêng. Trang phát hiện tại vẫn được giữ lại. Hãy thử lại hoặc đổi chế độ điều hướng.';

  @override
  String get backToPlayback => 'Quay lại trình phát';

  @override
  String get backToPreviousVideo => 'Quay lại video trước';

  @override
  String get closePlayback => 'Đóng trình phát';

  @override
  String get goToPlayerPage => 'Tới trang phát';

  @override
  String get backToPreviousPage => 'Quay lại trang trước';

  @override
  String get goToHome => 'Về trang chủ';

  @override
  String get sidebarExpand => 'Mở rộng thanh bên';

  @override
  String get sidebarCollapse => 'Thu gọn thanh bên';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsResetDefaults => 'Khôi phục mặc định';

  @override
  String get settingsResetMessage =>
      'Tất cả cài đặt ứng dụng, bao gồm phím tắt, sẽ được khôi phục về giá trị mặc định của nền tảng này và lưu ngay. Tài khoản, lịch sử xem và nội dung đã tải không bị ảnh hưởng.';

  @override
  String get settingsResetConfirm => 'Khôi phục';

  @override
  String get settingsResetDone =>
      'Đã khôi phục cài đặt mặc định của nền tảng này';

  @override
  String get settingsResetFailed =>
      'Không thể khôi phục cài đặt mặc định. Vui lòng thử lại.';

  @override
  String get settingsSaveFailed => 'Không thể lưu cài đặt. Vui lòng thử lại.';

  @override
  String get settingsLoadFailed => 'Không thể tải cài đặt';

  @override
  String get settingsCategoryAppearance => 'Giao diện';

  @override
  String get settingsCategoryCache => 'Bộ nhớ đệm';

  @override
  String get settingsCategoryRecommendation => 'Đề xuất';

  @override
  String get settingsCategoryShortcuts => 'Phím tắt';

  @override
  String get settingsCategoryPlayback => 'Phát lại';

  @override
  String get settingsCategoryDanmaku => 'Bình luận chạy (Danmaku)';

  @override
  String get settingsCategorySubtitles => 'Phụ đề';

  @override
  String get settingsCategorySponsorBlock => 'Bỏ qua quảng cáo (SponsorBlock)';

  @override
  String get settingsCategoryAbout => 'Giới thiệu';

  @override
  String get languageTitle => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Theo hệ thống';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageHint =>
      'Theo hệ thống sẽ dùng ngôn ngữ của thiết bị. Nếu thiết bị dùng ngôn ngữ chưa được hỗ trợ, ứng dụng sẽ dùng tiếng Anh.';

  @override
  String get appearanceSection => 'Giao diện';

  @override
  String get orientationTitle => 'Hướng ứng dụng';

  @override
  String get orientationPortrait => 'Dọc';

  @override
  String get orientationLandscape => 'Ngang';

  @override
  String get orientationHint =>
      'Tự động giữ hướng dọc khi duyệt trên thiết bị di động màn hình hẹp và thích ứng theo hướng hệ thống hoặc kích thước cửa sổ trên thiết bị khác. Dọc hoặc ngang sẽ cố định hướng cho các trang thông thường. Phát toàn màn hình luôn theo hướng của video.';

  @override
  String get navModeTitle => 'Chế độ điều hướng trang';

  @override
  String get navModeSingle => 'Một thẻ';

  @override
  String get navModeDual => 'Hai thẻ';

  @override
  String get navModeMultiple => 'Nhiều thẻ';

  @override
  String get predictiveBackTitle => 'Hiệu ứng quay lại dự đoán';

  @override
  String get predictiveBackDescription =>
      'Xem trước trang trước đó khi vuốt để quay lại. Chỉ áp dụng cho bố cục thanh dưới; khi tắt vẫn có thể quay lại bình thường.';

  @override
  String get closeTabTitle => 'Đóng thẻ (chọn nhiều)';

  @override
  String get closeTabMiddleClick => 'Nhấp chuột giữa';

  @override
  String get closeTabRightClick => 'Nhấp chuột phải';

  @override
  String get closeTabDoubleClick => 'Nhấp đúp';

  @override
  String get closeTabHint =>
      'Nhấp vào thẻ phía trên bằng cách đã chọn để đóng thẻ đó. Thẻ được ghim không thể đóng.';

  @override
  String get navModeHint =>
      'Android và iOS mặc định dùng một thẻ; các nền tảng khác mặc định dùng hai thẻ. Một thẻ quay lại theo thứ tự đã truy cập và giữ trạng thái khi quay về trình phát. Trên Windows và macOS, hai thẻ dùng cửa sổ phát riêng; trên Android và iOS, ứng dụng chuyển giữa duyệt và phát ngay trong ứng dụng. Nhiều thẻ có thể giữ nhiều trang cùng lúc. Đổi chế độ vẫn giữ các trang đang mở. Trên macOS, hãy khởi động lại ứng dụng sau khi chuyển sang hai thẻ.';

  @override
  String get navBarModeTitle => 'Chế độ thanh điều hướng';

  @override
  String get navBarModeBottom => 'Thanh dưới';

  @override
  String get navBarModeSidebar => 'Thanh bên';

  @override
  String get navBarModeHint =>
      'Tự động chuyển giữa thanh dưới và thanh bên theo độ rộng cửa sổ. Bạn cũng có thể cố định một trong hai.';

  @override
  String get featuredEntryTitle => 'Hiện mục Nổi bật';

  @override
  String get featuredEntryDescription =>
      'Hiện mục Nổi bật trên thanh dưới và thanh bên.';

  @override
  String get sidebarStyleTitle => 'Kiểu thanh bên';

  @override
  String get sidebarStyleAuto => 'Theo độ rộng cửa sổ';

  @override
  String get sidebarStyleExpanded => 'Thanh bên đầy đủ';

  @override
  String get sidebarStyleCompact => 'Biểu tượng trên nhãn';

  @override
  String get sidebarStyleHint =>
      'Chế độ theo độ rộng cửa sổ sẽ mở rộng thanh bên tại các ngưỡng bên dưới. Dùng nút ở góc trên bên trái để thu gọn hoặc mở rộng. Trên màn hình di động nằm ngang, nút mở rộng chỉ hiện khi thanh bên đang thu gọn.';

  @override
  String get coverRatioHomeTitle => 'Tỷ lệ ảnh bìa thẻ ở Trang chủ';

  @override
  String get coverRatioHomeDescription =>
      'Áp dụng cho thẻ video và thẻ trực tiếp trong các thẻ của Trang chủ, mục Trực tiếp và kết quả tìm kiếm.';

  @override
  String get coverRatioDynamicTitle => 'Tỷ lệ ảnh bìa thẻ ở Bảng tin';

  @override
  String get coverRatioDynamicDescription =>
      'Áp dụng cho lưới thẻ video trong Bảng tin video.';

  @override
  String get coverRatioMineTitle => 'Tỷ lệ ảnh bìa thẻ ở mục Của tôi';

  @override
  String get coverRatioMineDescription =>
      'Áp dụng cho Xem sau, Yêu thích của tôi, Lịch sử xem và video trong thư mục yêu thích ở trang cá nhân và trang của người đăng.';

  @override
  String get playbackSidebarWidthTitle => 'Độ rộng thanh bên trang phát';

  @override
  String get playbackSidebarWidthUnit => ' px logic';

  @override
  String get splitLayoutHint =>
      'Dùng chung cho bố cục chia đôi của video, phim và series, trực tiếp và khóa học. Mặc định là 380. Khi cửa sổ hẹp, không gian sẽ được ưu tiên cho trình phát.';

  @override
  String get splitVideoTitle => 'Bố cục chia đôi trang video';

  @override
  String get splitPgcTitle => 'Bố cục chia đôi trang series';

  @override
  String get splitCourseTitle => 'Bố cục chia đôi trang khóa học';

  @override
  String get splitLiveTitle => 'Bố cục chia đôi trang trực tiếp';

  @override
  String get splitInfoRight => 'Thông tin bên phải';

  @override
  String get splitInfoBelow => 'Thông tin bên dưới';

  @override
  String get splitAutoHint =>
      'Trong bố cục chia đôi, chế độ Tự động sẽ đặt thông tin bên dưới hình ảnh khi có đủ khoảng trống phía trên và phía dưới.';

  @override
  String get defaultFeedTabTitle => 'Thẻ mặc định của Bảng tin';

  @override
  String get defaultFeedTabHint =>
      'Thẻ đã chọn sẽ mở khi bạn vào trang Bảng tin lần đầu. Các lần chuyển thủ công được giữ trong phiên này. Thay đổi sẽ có hiệu lực ở lần vào trang Bảng tin tiếp theo.';

  @override
  String get themeTitle => 'Chủ đề ứng dụng';

  @override
  String get themeSystem => 'Theo hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get interfaceScaleTitle => 'Tỷ lệ giao diện';

  @override
  String get interfaceScaleHint =>
      'Tự động theo tỷ lệ của máy tính hoặc hệ thống. Tỷ lệ thủ công dựa trên kích thước giao diện gốc của nền tảng.';

  @override
  String get fontTitle => 'Phông chữ giao diện';

  @override
  String get fontDouyinSans => 'Douyin Sans';

  @override
  String get fontSystemDefault => 'Mặc định hệ thống';

  @override
  String get fontPreview =>
      'Xem trước phông chữ: Bilibili BiliSail · Aa Ăn Ơi Ưu 0123456789';

  @override
  String get scrollAnimationTitle => 'Hiệu ứng cuộn';

  @override
  String get scrollAnimationSpring => 'Lò xo cổ điển';

  @override
  String get scrollAnimationChromium => 'Mượt kiểu Chromium';

  @override
  String get scrollAnimationMultiplatform => 'Mượt đa nền tảng';

  @override
  String get scrollAnimationHint =>
      'Dùng cho con lăn chuột trên máy tính. Vị trí cuộn hiện tại được giữ khi chuyển đổi.';

  @override
  String get chromiumCurveTitle => 'Kiểu hiệu ứng Chromium';

  @override
  String get multiplatformHint =>
      'smooth_scroll_multiplatform: thời lượng cơ bản 380 ms và quãng đường gấp 2 lần. Các hệ số bên dưới sẽ điều chỉnh dựa trên mức này.';

  @override
  String get scrollDistanceTitle => 'Hệ số quãng đường cuộn';

  @override
  String get scrollDurationTitle => 'Hệ số thời lượng hiệu ứng';

  @override
  String get scrollDurationHint =>
      'Hệ số mặc định là 1.30; 1.00 là thời lượng hiệu ứng gốc. Giá trị càng cao, chuyển động càng êm. Chỉ ảnh hưởng đến con lăn chuột.';

  @override
  String get scrollResetParameters => 'Khôi phục thông số cuộn mặc định';

  @override
  String get wheelDampingTitle => 'Hệ số giảm chấn con lăn';

  @override
  String get wheelDampingHint =>
      'Dùng cho hiệu ứng lò xo cổ điển và có hiệu lực khi bạn thả thanh trượt. Mặc định là 1.30. Nhỏ hơn 1 nảy hơn; lớn hơn 1 dừng êm hơn.';

  @override
  String get wheelDampingReset => 'Khôi phục hệ số giảm chấn mặc định';

  @override
  String get dynamicuiAccountChanged =>
      'Tài khoản đã thay đổi, vui lòng mở lại';

  @override
  String get dynamicuiActionFailedLater =>
      'Thao tác với bài đăng thất bại, vui lòng thử lại sau';

  @override
  String get dynamicuiActionFailedRetry =>
      'Thao tác với bài đăng thất bại, vui lòng thử lại';

  @override
  String get dynamicuiActionUncertain =>
      'Chưa thể xác nhận kết quả, vui lòng kiểm tra rồi mới thao tác lại. Hệ thống không tự động thử lại.';

  @override
  String get dynamicuiAddImage => 'Thêm ảnh';

  @override
  String get dynamicuiAddOption => 'Thêm lựa chọn';

  @override
  String get dynamicuiAddOptionImage => 'Thêm ảnh cho lựa chọn';

  @override
  String get dynamicuiAlreadyBlocked =>
      'Người đăng này đã nằm trong danh sách chặn';

  @override
  String get dynamicuiArticleLinkCopied => 'Đã sao chép liên kết bài viết';

  @override
  String get dynamicuiBack => 'Quay lại';

  @override
  String get dynamicuiBackToVerify => 'Quay lại để kiểm tra';

  @override
  String get dynamicuiBilibiliEmotes => 'Biểu tượng cảm xúc Bilibili';

  @override
  String dynamicuiBlockConfirm(String name) {
    return 'Chặn $name?';
  }

  @override
  String get dynamicuiBlockUploader => 'Chặn người đăng này';

  @override
  String get dynamicuiBlockUploaderTitle => 'Chặn người đăng';

  @override
  String get dynamicuiCannotEditAccount =>
      'Tài khoản hiện tại không thể chỉnh sửa bài đăng này';

  @override
  String get dynamicuiCannotOpenLink =>
      'Không thể mở liên kết, vui lòng thử lại sau';

  @override
  String get dynamicuiChangeOptionImage => 'Đổi ảnh lựa chọn';

  @override
  String get dynamicuiCheckPublicVisibility =>
      'Kiểm tra chế độ hiển thị công khai';

  @override
  String get dynamicuiChoiceCount => 'Số lượng được chọn';

  @override
  String get dynamicuiChooseDateTime => 'Chọn ngày và giờ';

  @override
  String get dynamicuiChooseTopic => 'Chọn chủ đề';

  @override
  String get dynamicuiClearDraft => 'Xóa bản nháp';

  @override
  String get dynamicuiClearSearch => 'Xóa nội dung tìm kiếm';

  @override
  String get dynamicuiClose => 'Đóng';

  @override
  String get dynamicuiCloseEdit => 'Đóng trình chỉnh sửa';

  @override
  String get dynamicuiCloseKeepDraft => 'Đóng và giữ bản nháp';

  @override
  String get dynamicuiClosePoll => 'Đóng bình chọn';

  @override
  String get dynamicuiCollapse => 'Thu gọn';

  @override
  String get dynamicuiCommentPermission => 'Quyền bình luận';

  @override
  String get dynamicuiCommentsClosed => 'Đã tắt bình luận';

  @override
  String get dynamicuiCommentsClosedPost => 'Bài đăng này đã tắt bình luận';

  @override
  String get dynamicuiCommentsUnsupported =>
      'Bài đăng này chưa hỗ trợ bình luận, vui lòng xem trên trang chính thức';

  @override
  String get dynamicuiComposerImageLimit =>
      'Tối đa 18 ảnh, mỗi ảnh không quá 10 MB';

  @override
  String get dynamicuiComposerPublishFailed =>
      'Đăng thất bại, bản nháp đã được giữ lại, vui lòng thử lại sau';

  @override
  String get dynamicuiComposerTimeInvalid =>
      'Hãy kiểm tra thời gian hẹn giờ đăng (từ 6 phút đến 7 ngày), hạn chót bình chọn hoặc thời gian đặt lịch; thời gian của nội dung đính kèm phải sau thời gian đăng.';

  @override
  String get dynamicuiComposerUncertain =>
      'Chưa thể xác nhận kết quả tạo bài đăng hoặc nội dung đính kèm. Hãy kiểm tra bài đăng, bình chọn và lịch phát trực tiếp của bạn, chỉ tiếp tục sau khi chắc chắn chưa có gì được tạo.';

  @override
  String get dynamicuiConfirm => 'Đồng ý';

  @override
  String get dynamicuiConfirmNotPublished => 'Xác nhận chưa đăng';

  @override
  String get dynamicuiConfirmNotSentRetry => 'Xác nhận chưa gửi và thử lại';

  @override
  String get dynamicuiConfirmPublishBody =>
      'Hãy kiểm tra bài đăng, bình chọn và lịch phát trực tiếp của bạn, chỉ tiếp tục sau khi chắc chắn chưa có gì được tạo để tránh đăng trùng.';

  @override
  String get dynamicuiConfirmPublishResult => 'Xác nhận kết quả đăng';

  @override
  String get dynamicuiCopied => 'Đã sao chép';

  @override
  String get dynamicuiCopyArticleLink => 'Sao chép liên kết bài viết';

  @override
  String get dynamicuiCopyFailed => 'Sao chép thất bại, vui lòng thử lại';

  @override
  String get dynamicuiCopyFailedLater =>
      'Sao chép thất bại, vui lòng thử lại sau';

  @override
  String get dynamicuiCopyPostLink => 'Sao chép liên kết bài đăng';

  @override
  String get dynamicuiCopyPostText => 'Sao chép nội dung bài đăng';

  @override
  String get dynamicuiCrop => 'Cắt';

  @override
  String get dynamicuiCropApply => 'Áp dụng cắt';

  @override
  String get dynamicuiCropCancel => 'Hủy cắt';

  @override
  String get dynamicuiCropFailed =>
      'Không thể cắt ảnh này, ảnh gốc đã được giữ lại';

  @override
  String get dynamicuiCropHint => 'Kéo để chọn vùng cần giữ lại';

  @override
  String get dynamicuiCropTooLarge =>
      'Ảnh sau khi cắt vượt quá 10 MB, vui lòng chọn vùng nhỏ hơn';

  @override
  String get dynamicuiDeleteConfirm =>
      'Xóa bài đăng này? Không thể khôi phục sau khi xóa.';

  @override
  String dynamicuiDeleteOption(int index) {
    return 'Xóa lựa chọn $index';
  }

  @override
  String get dynamicuiDeletePost => 'Xóa bài đăng';

  @override
  String get dynamicuiDescriptionOptional => 'Mô tả bổ sung (không bắt buộc)';

  @override
  String get dynamicuiDetailInvalidAddress => 'Địa chỉ bài đăng không hợp lệ';

  @override
  String get dynamicuiDetailLoadFailed =>
      'Không thể tải bài đăng, vui lòng thử lại sau';

  @override
  String get dynamicuiDetailLoading => 'Đang tải bài đăng…';

  @override
  String get dynamicuiEditPost => 'Chỉnh sửa bài đăng';

  @override
  String get dynamicuiEditSaved => 'Đã lưu thay đổi bài đăng';

  @override
  String get dynamicuiEditUnavailable =>
      'Dịch vụ chỉnh sửa tạm thời không khả dụng';

  @override
  String get dynamicuiEditUnsupported =>
      'Bài đăng này có nội dung chưa hỗ trợ chỉnh sửa, vui lòng dùng ứng dụng chính thức để chỉnh sửa';

  @override
  String get dynamicuiEmotesEmpty => 'Chưa có biểu tượng cảm xúc nào';

  @override
  String get dynamicuiEmotesLoadFailed =>
      'Không thể tải biểu tượng cảm xúc, vui lòng thử lại';

  @override
  String get dynamicuiExpandFull => 'Xem thêm';

  @override
  String get dynamicuiGuardLive => 'Phát trực tiếp dành cho Thuyền trưởng';

  @override
  String get dynamicuiHour => 'Giờ';

  @override
  String get dynamicuiIdentityMismatch => 'Mã bài đăng không khớp';

  @override
  String dynamicuiImageCountHint(int count) {
    return '$count/18 ảnh · Nhấn để xem trước hoặc cắt';
  }

  @override
  String get dynamicuiImagePoll => 'Bình chọn bằng ảnh';

  @override
  String get dynamicuiImagePreview => 'Xem trước ảnh';

  @override
  String get dynamicuiImagePreviewFailed => 'Không thể xem trước ảnh';

  @override
  String get dynamicuiImageReadFailed => 'Không thể đọc ảnh, vui lòng chọn lại';

  @override
  String get dynamicuiImageReadFailedShort => 'Không thể đọc ảnh';

  @override
  String get dynamicuiInsertEmoji => 'Chèn biểu tượng cảm xúc';

  @override
  String get dynamicuiInteractionSettings => 'Cài đặt tương tác';

  @override
  String get dynamicuiKeptLiveReservation =>
      'Đã giữ lại lịch phát trực tiếp ban đầu';

  @override
  String get dynamicuiKindArticle => 'Bài viết';

  @override
  String get dynamicuiKindCommon => 'Nội dung liên quan';

  @override
  String get dynamicuiKindCourse => 'Khóa học';

  @override
  String get dynamicuiKindGoods => 'Sản phẩm';

  @override
  String get dynamicuiKindLottery => 'Rút thăm trúng thưởng';

  @override
  String get dynamicuiKindMatch => 'Giải đấu';

  @override
  String get dynamicuiKindMedialist => 'Danh sách yêu thích';

  @override
  String get dynamicuiKindMusic => 'Âm nhạc';

  @override
  String get dynamicuiKindPgc => 'Phim & TV';

  @override
  String get dynamicuiKindReservation => 'Đặt lịch';

  @override
  String get dynamicuiKindSeason => 'Bộ sưu tập';

  @override
  String get dynamicuiKindUgc => 'Video liên quan';

  @override
  String get dynamicuiKindUnknown => 'Nội dung khác';

  @override
  String get dynamicuiLikePost => 'Thích bài đăng';

  @override
  String get dynamicuiLikeUncertainRefresh =>
      'Chưa xác nhận kết quả thích, làm mới trạng thái';

  @override
  String get dynamicuiLiveReservation => 'Đặt lịch phát trực tiếp';

  @override
  String dynamicuiLiveStartTime(String time) {
    return 'Giờ bắt đầu $time';
  }

  @override
  String get dynamicuiLoadFailedRetry => 'Tải thất bại, thử lại';

  @override
  String dynamicuiLocalTime(String time) {
    return 'Giờ địa phương $time';
  }

  @override
  String get dynamicuiLocksNotice =>
      'Kết quả của một số thao tác cần được kiểm tra nên hệ thống chặn gửi trùng. Hãy làm mới bài đăng và kiểm tra nội dung đã đăng trước.';

  @override
  String get dynamicuiLoginRequired => 'Vui lòng đăng nhập trước';

  @override
  String get dynamicuiLoginToBlock => 'Vui lòng đăng nhập trước khi chặn';

  @override
  String get dynamicuiLoginToPublish => 'Vui lòng đăng nhập trước khi đăng bài';

  @override
  String get dynamicuiLoginToReport => 'Vui lòng đăng nhập trước khi báo cáo';

  @override
  String get dynamicuiLoginToRepost => 'Đăng nhập để chia sẻ lại';

  @override
  String get dynamicuiManagementUnavailable =>
      'Dịch vụ quản lý bài đăng tạm thời không khả dụng';

  @override
  String get dynamicuiManagementUncertain =>
      'Chưa xác nhận kết quả thao tác, vui lòng kiểm tra rồi mới thao tác lại. Hệ thống không tự động thử lại.';

  @override
  String get dynamicuiManageTempBlocks => 'Quản lý chặn tạm thời';

  @override
  String get dynamicuiMentionUser => '@Người dùng';

  @override
  String get dynamicuiMinute => 'Phút';

  @override
  String get dynamicuiMorePostActions => 'Thêm thao tác với bài đăng';

  @override
  String get dynamicuiMoreRepostsHint =>
      'Xem thêm nội dung chia sẻ lại trong bài đăng gốc';

  @override
  String get dynamicuiMoveEarlier => 'Chuyển lên trước';

  @override
  String get dynamicuiMoveLater => 'Chuyển ra sau';

  @override
  String get dynamicuiNoTempBlockedUploaders =>
      'Không có người đăng nào bị chặn tạm thời';

  @override
  String dynamicuiOptionLabel(int index) {
    return 'Lựa chọn $index';
  }

  @override
  String get dynamicuiOriginalUnavailable => 'Bài đăng gốc không còn khả dụng';

  @override
  String get dynamicuiPinned => 'Đã ghim';

  @override
  String get dynamicuiPinPost => 'Ghim bài đăng';

  @override
  String get dynamicuiPinUpdated => 'Đã cập nhật cài đặt ghim';

  @override
  String get dynamicuiPoll => 'Bình chọn';

  @override
  String get dynamicuiPollAnonymous => 'Bình chọn ẩn danh';

  @override
  String dynamicuiPollAttachment(String title) {
    return 'Bình chọn: $title';
  }

  @override
  String dynamicuiPollChoiceLimit(int count) {
    return 'Chọn tối đa $count';
  }

  @override
  String get dynamicuiPollConfirmBody =>
      'Sau khi làm mới vẫn không tìm thấy bản ghi bình chọn. Hãy xác nhận lần bình chọn này không thành công rồi mới gỡ giới hạn thử lại.';

  @override
  String get dynamicuiPollConfirmNotVoted => 'Xác nhận chưa bình chọn';

  @override
  String get dynamicuiPollConfirmNotVotedChecked =>
      'Đã kiểm tra, xác nhận chưa bình chọn';

  @override
  String get dynamicuiPollConfirmTitle => 'Xác nhận kết quả bình chọn';

  @override
  String dynamicuiPollDeadline(String time) {
    return 'Hạn chót $time';
  }

  @override
  String get dynamicuiPollDetail => 'Chi tiết bình chọn';

  @override
  String get dynamicuiPollEnded => 'Đã kết thúc';

  @override
  String dynamicuiPollEndsAt(String time) {
    return 'Kết thúc $time';
  }

  @override
  String get dynamicuiPollFailed =>
      'Không thể tải hoặc gửi bình chọn, vui lòng thử lại sau';

  @override
  String get dynamicuiPollFolloweeVotes =>
      'Bình chọn của những người bạn theo dõi';

  @override
  String get dynamicuiPollInvalid =>
      'Vui lòng nhập tiêu đề và từ 2 đến 20 lựa chọn đầy đủ; hạn chót phải trong vòng 90 ngày tới';

  @override
  String get dynamicuiPollKeepChecking => 'Tiếp tục kiểm tra';

  @override
  String get dynamicuiPollLoginToVote => 'Đăng nhập để bình chọn';

  @override
  String dynamicuiPollMaxChoices(int count) {
    return 'Chọn tối đa $count';
  }

  @override
  String get dynamicuiPollMismatch => 'Thông tin bình chọn không khớp';

  @override
  String dynamicuiPollParticipants(int count) {
    return '$count người tham gia';
  }

  @override
  String get dynamicuiPollRefresh => 'Làm mới bình chọn';

  @override
  String get dynamicuiPollSave => 'Lưu bình chọn';

  @override
  String get dynamicuiPollShowRatio => 'Hiển thị tỷ lệ';

  @override
  String get dynamicuiPollSingleChoice => 'Chọn một';

  @override
  String get dynamicuiPollSuccess => 'Bình chọn thành công';

  @override
  String get dynamicuiPollTitleLabel => 'Tiêu đề bình chọn';

  @override
  String get dynamicuiPollUnavailable =>
      'Dịch vụ bình chọn tạm thời không khả dụng';

  @override
  String get dynamicuiPollUncertain =>
      'Chưa thể xác nhận kết quả bình chọn, vui lòng làm mới và kiểm tra rồi mới thao tác lại.';

  @override
  String get dynamicuiPollVoted => 'Đã bình chọn';

  @override
  String dynamicuiPollVotes(int count, String percent) {
    return '$count phiếu · $percent%';
  }

  @override
  String get dynamicuiPollVoting => 'Đang bình chọn…';

  @override
  String get dynamicuiPostActions => 'Thao tác với bài đăng';

  @override
  String get dynamicuiPostDeleted => 'Đã xóa bài đăng';

  @override
  String get dynamicuiPostImageSaved => 'Đã lưu ảnh bài đăng';

  @override
  String get dynamicuiPostImageSaveFailed =>
      'Không thể lưu ảnh bài đăng, vui lòng thử lại sau hoặc sao chép liên kết bài đăng';

  @override
  String get dynamicuiPostLinkCopied => 'Đã sao chép liên kết bài đăng';

  @override
  String get dynamicuiPostReasonAbuse => 'Công kích cá nhân';

  @override
  String get dynamicuiPostReasonFalseInfo => 'Thông tin sai sự thật';

  @override
  String get dynamicuiPostReasonFlameWar => 'Kích động xung đột';

  @override
  String get dynamicuiPostReasonIllegal => 'Nội dung vi phạm pháp luật';

  @override
  String get dynamicuiPostReasonIllegalLink =>
      'Liên kết ngoài vi phạm pháp luật';

  @override
  String get dynamicuiPostReasonOther => 'Khác (vui lòng ghi rõ)';

  @override
  String get dynamicuiPostReasonPoliticalRumor => 'Tin đồn chính trị';

  @override
  String get dynamicuiPostReasonSocialRumor => 'Tin đồn về sự kiện xã hội';

  @override
  String get dynamicuiPostReasonSpam => 'Spam hoặc quảng cáo';

  @override
  String get dynamicuiPostStateRefreshed => 'Đã làm mới trạng thái bài đăng';

  @override
  String get dynamicuiPostSubmitted => 'Đã gửi bài đăng';

  @override
  String get dynamicuiProcessing => 'Đang xử lý…';

  @override
  String get dynamicuiPublicNotVisible =>
      'Khách hiện chưa thể đọc bài đăng này. Kết quả này cũng có thể xảy ra khi bài chỉ hiển thị với bạn hoặc đang chờ kiểm duyệt nội dung.';

  @override
  String get dynamicuiPublicVisibility => 'Hiển thị công khai';

  @override
  String get dynamicuiPublicVisible => 'Khách có thể đọc bài đăng này.';

  @override
  String get dynamicuiPublish => 'Đăng';

  @override
  String get dynamicuiPublishing => 'Đang đăng…';

  @override
  String get dynamicuiPublishingShort => 'Đang đăng…';

  @override
  String get dynamicuiPublishPost => 'Đăng bài';

  @override
  String get dynamicuiReadFullArticle => 'Đọc toàn bộ bài viết';

  @override
  String get dynamicuiReadingBlocklist => 'Đang đọc trạng thái danh sách chặn…';

  @override
  String get dynamicuiReasonAds => 'Quảng cáo';

  @override
  String get dynamicuiReasonOther => 'Vấn đề khác';

  @override
  String get dynamicuiReasonPorn => 'Nội dung khiêu dâm';

  @override
  String get dynamicuiRefreshPostState => 'Làm mới trạng thái bài đăng';

  @override
  String get dynamicuiRefreshReservationState => 'Làm mới trạng thái đặt lịch';

  @override
  String get dynamicuiRefreshSettings => 'Làm mới cài đặt';

  @override
  String get dynamicuiRefreshStatus => 'Làm mới trạng thái';

  @override
  String dynamicuiRemoveAttachment(String title) {
    return 'Gỡ $title';
  }

  @override
  String dynamicuiRemoveExistingImage(int index) {
    return 'Gỡ ảnh hiện có $index';
  }

  @override
  String dynamicuiRemoveImage(int index) {
    return 'Gỡ ảnh $index';
  }

  @override
  String dynamicuiReorderImage(int index) {
    return 'Sắp xếp lại ảnh $index';
  }

  @override
  String get dynamicuiReplyAllow => 'Cho phép bình luận';

  @override
  String get dynamicuiReplyClose => 'Tắt bình luận';

  @override
  String get dynamicuiReplySelected => 'Bình luận chọn lọc';

  @override
  String get dynamicuiReport => 'Báo cáo';

  @override
  String get dynamicuiReportDetail => 'Chi tiết';

  @override
  String get dynamicuiReportDetailOptional => 'Chi tiết (không bắt buộc)';

  @override
  String get dynamicuiReportDetailRequired => 'Vui lòng nhập nội dung báo cáo';

  @override
  String get dynamicuiReported => 'Đã báo cáo';

  @override
  String get dynamicuiReportLocked =>
      'Báo cáo đã được gửi hoặc chưa xác nhận kết quả, vui lòng không báo cáo lại.';

  @override
  String get dynamicuiReportPost => 'Báo cáo bài đăng';

  @override
  String get dynamicuiReportReason => 'Lý do báo cáo';

  @override
  String get dynamicuiReportSubmitted => 'Đã gửi báo cáo';

  @override
  String get dynamicuiRepostAcknowledge =>
      'Tôi đã kiểm tra kết quả, cho phép chia sẻ lại';

  @override
  String get dynamicuiRepostArticle => 'Chia sẻ lại bài viết';

  @override
  String get dynamicuiReposted => 'Đã chia sẻ lại bài đăng';

  @override
  String get dynamicuiRepostForbidden =>
      'Bài đăng này không cho phép chia sẻ lại';

  @override
  String get dynamicuiReposting => 'Đang chia sẻ lại…';

  @override
  String get dynamicuiRepostPost => 'Chia sẻ lại';

  @override
  String get dynamicuiRepostReasonHint =>
      'Nói lý do bạn chia sẻ lại (không bắt buộc)';

  @override
  String get dynamicuiRequestCancelled => 'Yêu cầu đã bị hủy';

  @override
  String dynamicuiReservationAttachment(String title) {
    return 'Lịch phát trực tiếp: $title';
  }

  @override
  String get dynamicuiReservationFailed =>
      'Thao tác đặt lịch thất bại, vui lòng thử lại sau';

  @override
  String get dynamicuiReservationHint =>
      'Lịch sẽ được tạo khi bạn đăng bài. Hãy đảm bảo tài khoản có quyền phát trực tiếp tương ứng.';

  @override
  String get dynamicuiReservationInvalid =>
      'Vui lòng nhập tiêu đề và chọn giờ bắt đầu trong vòng 90 ngày tới';

  @override
  String get dynamicuiReservationSave => 'Lưu lịch';

  @override
  String get dynamicuiReservationStateUnknown =>
      'Chưa thể xác nhận trạng thái đặt lịch, vui lòng làm mới sau';

  @override
  String get dynamicuiReservationTitleLabel => 'Tiêu đề đặt lịch';

  @override
  String get dynamicuiReservationUncertain =>
      'Chưa thể xác nhận kết quả đặt lịch, vui lòng làm mới trạng thái rồi mới thao tác lại. Hệ thống không tự động thử lại.';

  @override
  String dynamicuiReservedCount(int count) {
    return '$count người đã đặt lịch';
  }

  @override
  String get dynamicuiRestoreVisible => 'Hiển thị lại';

  @override
  String get dynamicuiRetry => 'Thử lại';

  @override
  String get dynamicuiSaveChanges => 'Lưu thay đổi';

  @override
  String get dynamicuiSaveImage => 'Lưu ảnh';

  @override
  String get dynamicuiSavePost => 'Lưu bài đăng';

  @override
  String get dynamicuiSaving => 'Đang lưu…';

  @override
  String dynamicuiScheduledAt(String time) {
    return 'Hẹn giờ $time';
  }

  @override
  String get dynamicuiSchedulePublish => 'Hẹn giờ đăng';

  @override
  String get dynamicuiScheduleRange =>
      'Vui lòng chọn thời gian từ 6 phút đến 7 ngày kể từ bây giờ';

  @override
  String get dynamicuiSearchTopic => 'Tìm chủ đề';

  @override
  String get dynamicuiSearchUser => 'Tìm người dùng';

  @override
  String get dynamicuiSelectedComments => 'Bình luận chọn lọc';

  @override
  String get dynamicuiSentToMessage => 'Đã gửi vào tin nhắn';

  @override
  String get dynamicuiServiceUnavailable =>
      'Dịch vụ bài đăng tạm thời không khả dụng';

  @override
  String dynamicuiShareConfirmArticle(String name) {
    return 'Gửi bài viết này cho $name?';
  }

  @override
  String dynamicuiShareConfirmPost(String name) {
    return 'Gửi bài đăng này cho $name?';
  }

  @override
  String get dynamicuiSharePost => 'Chia sẻ bài đăng';

  @override
  String dynamicuiShareRetryArticle(String name) {
    return 'Lần gửi trước cho $name chưa xác nhận kết quả. Hãy kiểm tra cuộc trò chuyện đó, chỉ thử lại sau khi chắc chắn bài viết này chưa được gửi.';
  }

  @override
  String dynamicuiShareRetryPost(String name) {
    return 'Lần gửi trước cho $name chưa xác nhận kết quả. Hãy kiểm tra cuộc trò chuyện đó, chỉ thử lại sau khi chắc chắn bài đăng này chưa được gửi.';
  }

  @override
  String get dynamicuiShareToMessage => 'Chia sẻ vào tin nhắn';

  @override
  String get dynamicuiSignedOutDraftCleared =>
      'Tài khoản đã đăng xuất, bản nháp đã bị xóa, vui lòng đăng nhập lại.';

  @override
  String get dynamicuiSubmitReport => 'Gửi báo cáo';

  @override
  String get dynamicuiSubmitting => 'Đang gửi…';

  @override
  String get dynamicuiTempBlocksRestoreHint =>
      'Sẽ được khôi phục sau khi khởi động lại ứng dụng hoặc đổi tài khoản.';

  @override
  String get dynamicuiTempBlockUploader => 'Chặn tạm thời người đăng này';

  @override
  String get dynamicuiTemporaryBlockedUploaders =>
      'Người đăng bị chặn tạm thời';

  @override
  String get dynamicuiTextHint => 'Chia sẻ điều mới mẻ…';

  @override
  String get dynamicuiTitleHint => 'Tiêu đề (không bắt buộc, tối đa 20 ký tự)';

  @override
  String get dynamicuiTopic => 'Chủ đề';

  @override
  String get dynamicuiTopicActionFailed =>
      'Thao tác thất bại, vui lòng thử lại sau';

  @override
  String get dynamicuiTopicActions => 'Thao tác với chủ đề';

  @override
  String get dynamicuiTopicCreator => 'Người tạo chủ đề';

  @override
  String get dynamicuiTopicFavorite => 'Yêu thích';

  @override
  String get dynamicuiTopicFavoriteUncertain =>
      'Chưa xác nhận kết quả yêu thích, vui lòng làm mới chủ đề và kiểm tra.';

  @override
  String get dynamicuiTopicFoldedFailed =>
      'Không thể tải nội dung đã thu gọn, vui lòng thử lại';

  @override
  String get dynamicuiTopicIdentityMismatch => 'Mã chủ đề không khớp';

  @override
  String get dynamicuiTopicInvalidAddress => 'Địa chỉ chủ đề không hợp lệ';

  @override
  String get dynamicuiTopicJoin => 'Tham gia chủ đề';

  @override
  String get dynamicuiTopicLimitReached =>
      'Đã hiển thị 500 bài đăng, hãy làm mới để xem thêm';

  @override
  String get dynamicuiTopicLoadFailed =>
      'Không thể tải chủ đề, vui lòng thử lại';

  @override
  String get dynamicuiTopicLoadFailedShort => 'Không thể tải chủ đề';

  @override
  String get dynamicuiTopicLoadMore => 'Tải thêm bài đăng';

  @override
  String get dynamicuiTopicNoMore => 'Không còn bài đăng nào nữa';

  @override
  String get dynamicuiTopicNoNewPosts =>
      'Không có bài đăng mới, vui lòng làm mới hoặc thử lại';

  @override
  String get dynamicuiTopicNoPosts => 'Chủ đề này chưa có bài đăng nào';

  @override
  String get dynamicuiTopicNotFound => 'Không tìm thấy chủ đề';

  @override
  String get dynamicuiTopicPagingStalled =>
      'Phân trang chủ đề không tiến thêm, vui lòng thử lại';

  @override
  String get dynamicuiTopicReasonFlameWar => 'Chủ đề kích động xung đột';

  @override
  String get dynamicuiTopicReasonViolation => 'Chủ đề vi phạm quy định';

  @override
  String get dynamicuiTopicRefresh => 'Làm mới chủ đề';

  @override
  String get dynamicuiTopicReportTitle => 'Báo cáo chủ đề';

  @override
  String get dynamicuiTopicReportUncertain =>
      'Chưa xác nhận kết quả báo cáo, vui lòng không gửi lại.';

  @override
  String get dynamicuiTopicServiceUnavailable =>
      'Dịch vụ chủ đề tạm thời không khả dụng';

  @override
  String dynamicuiTopicStartedBy(String name) {
    return 'Khởi tạo bởi $name';
  }

  @override
  String dynamicuiTopicStats(String views, String discuss) {
    return '$views lượt xem · $discuss thảo luận';
  }

  @override
  String get dynamicuiTopicSubmitFailed =>
      'Gửi thất bại, vui lòng kiểm tra trạng thái đăng nhập rồi thử lại';

  @override
  String get dynamicuiTopicUnfavorite => 'Bỏ yêu thích';

  @override
  String get dynamicuiUnlikePost => 'Bỏ thích bài đăng';

  @override
  String get dynamicuiUnpin => 'Bỏ ghim';

  @override
  String dynamicuiUploadedPublishing(int uploaded, int total) {
    return 'Đã tải lên $uploaded/$total ảnh, đang đăng…';
  }

  @override
  String get dynamicuiUploaderBlocked => 'Người đăng này đang bị chặn tạm thời';

  @override
  String get dynamicuiUserNotFound => 'Không tìm thấy người dùng';

  @override
  String get dynamicuiVerifyPublishResult => 'Kiểm tra kết quả đăng';

  @override
  String dynamicuiVideoStats(String plays, String danmaku) {
    return '$plays lượt xem · $danmaku danmaku';
  }

  @override
  String get dynamicuiViewComments => 'Xem bình luận';

  @override
  String get dynamicuiViewPostDetail => 'Xem chi tiết bài đăng';

  @override
  String get dynamicuiViewPostImage => 'Xem ảnh bài đăng';

  @override
  String dynamicuiViewTopic(String name) {
    return 'Xem chủ đề $name';
  }

  @override
  String get dynamicuiVisibility => 'Phạm vi hiển thị';

  @override
  String get dynamicuiVisibilityUpdated => 'Đã cập nhật phạm vi hiển thị';

  @override
  String get dynamicuiVisibleEveryone => 'Mọi người đều thấy';

  @override
  String get dynamicuiVisibleOnlyMe => 'Chỉ mình tôi thấy';

  @override
  String get downloadErrIndexInitFailed =>
      'Không thể khởi tạo chỉ mục tải xuống';

  @override
  String get downloadErrFolderPickerUnavailable => 'Không thể chọn thư mục';

  @override
  String get downloadErrServiceNotInitialized =>
      'Dịch vụ tải xuống chưa sẵn sàng';

  @override
  String get downloadErrOfflineNotFound =>
      'Bản tải xuống ngoại tuyến không tồn tại';

  @override
  String get downloadErrPublicLocationUnavailable =>
      'Vị trí tải xuống công khai không khả dụng. Hãy cấp quyền lại hoặc kết nối thiết bị lưu trữ.';

  @override
  String get downloadErrFolderInfoInvalid => 'Thông tin thư mục không hợp lệ';

  @override
  String get downloadErrFolderUnreadable => 'Không thể đọc thư mục';

  @override
  String get downloadErrPickPublicLocationFirst =>
      'Hãy chọn vị trí lưu tải xuống công khai trước';

  @override
  String get downloadErrSaveCancelled => 'Đã hủy lưu';

  @override
  String get downloadErrBackgroundUnavailable =>
      'Dịch vụ tải xuống nền không khả dụng';

  @override
  String get downloadErrBackgroundNotAllowed =>
      'Hệ thống không cho phép tải xuống nền. Hãy quay lại ứng dụng và thử lại.';

  @override
  String get downloadErrBackgroundResponseInvalid =>
      'Phản hồi tải xuống nền không hợp lệ';

  @override
  String get downloadErrCancelled => 'Đã hủy tải xuống';

  @override
  String get downloadErrBackgroundTempUnavailable =>
      'Tệp tạm của tải xuống nền không khả dụng';

  @override
  String get downloadErrBackgroundRequestInvalid =>
      'Yêu cầu hoặc phản hồi tải xuống nền không hợp lệ';

  @override
  String get downloadMuxCancelled => 'Đã hủy ghép';

  @override
  String get downloadMuxTimeout => 'Ghép bị quá thời gian, vui lòng thử lại';

  @override
  String get downloadMuxUnavailable => 'Hiện không thể ghép âm thanh và video';

  @override
  String get downloadMuxInputInvalid =>
      'Định dạng âm thanh/video không được hỗ trợ hoặc tệp không đầy đủ';

  @override
  String get downloadMuxVerificationFailed =>
      'Kiểm tra tệp đã ghép thất bại, các luồng riêng được giữ lại';

  @override
  String get downloadMuxWriteFailed =>
      'Không thể ghi tệp đã ghép, hãy kiểm tra dung lượng còn lại';

  @override
  String get downloadMuxFailed =>
      'Ghép thất bại, các luồng riêng được giữ lại, bạn có thể thử lại';

  @override
  String get downloadErrNoMediaUrl =>
      'Không có địa chỉ tải xuống phương tiện khả dụng';

  @override
  String get downloadErrTimeLimit => 'Tải xuống vượt quá thời gian cho phép';

  @override
  String downloadErrMediaUrlExpired(String status) {
    return 'Địa chỉ phương tiện đã hết hạn (HTTP $status)';
  }

  @override
  String downloadErrMediaDownloadHttp(String status) {
    return 'Tải phương tiện thất bại (HTTP $status)';
  }

  @override
  String get downloadErrResumeRangeInvalid =>
      'Phạm vi tiếp tục tải không hợp lệ';

  @override
  String get downloadErrResponseLengthMissing =>
      'Phản hồi phương tiện thiếu độ dài hợp lệ';

  @override
  String get downloadErrResponseLengthMismatch =>
      'Độ dài phản hồi phương tiện không khớp';

  @override
  String get downloadErrResponseTooLong =>
      'Phản hồi phương tiện vượt quá độ dài đã khai báo';

  @override
  String get downloadErrResponseEndedEarly =>
      'Phản hồi phương tiện kết thúc sớm';

  @override
  String get downloadErrSegmentValidatorMissing =>
      'Phản hồi phân đoạn phương tiện thiếu mã xác thực để tiếp tục';

  @override
  String get downloadErrMediaTimeout => 'Tải phương tiện bị quá thời gian';

  @override
  String get downloadErrConnectionInterrupted =>
      'Kết nối phương tiện bị gián đoạn';

  @override
  String get downloadErrConnectionFailed => 'Kết nối phương tiện thất bại';

  @override
  String get downloadErrMediaDownloadFailed => 'Tải phương tiện thất bại';

  @override
  String get downloadErrExtrasTooLarge =>
      'Nội dung phụ ngoại tuyến vượt quá giới hạn dung lượng';

  @override
  String get downloadErrOfflineVideoUnreadable =>
      'Tệp video ngoại tuyến không tồn tại hoặc không thể đọc';

  @override
  String get downloadErrOfflineAudioUnreadable =>
      'Tệp âm thanh ngoại tuyến không tồn tại hoặc không thể đọc';

  @override
  String get downloadErrAppDirUnavailable =>
      'Thư mục tải xuống của ứng dụng không tồn tại hoặc không thể truy cập';

  @override
  String get downloadErrDirCreateFailed =>
      'Không thể truy cập hoặc tạo thư mục tải xuống';

  @override
  String get downloadErrDirUnavailable =>
      'Thư mục tải xuống không tồn tại hoặc không thể truy cập';

  @override
  String get downloadErrMediaLengthIncomplete =>
      'Độ dài tệp phương tiện không đầy đủ';

  @override
  String get downloadErrPreviewOnly =>
      'Tài khoản hiện tại chỉ phát được đoạn xem thử, không thể tải xuống tập đầy đủ';

  @override
  String get downloadErrNoAudioTrack =>
      'Hiện không có luồng âm thanh để tải xuống';

  @override
  String get downloadErrQualityUnavailable =>
      'Chất lượng hoặc bộ mã hóa video đã chọn hiện không khả dụng';

  @override
  String downloadWarnCoverInfoFailed(String reason) {
    return 'Không lấy được thông tin ảnh bìa: $reason';
  }

  @override
  String downloadWarnCoverSaveFailed(String reason) {
    return 'Không lưu được ảnh bìa: $reason';
  }

  @override
  String get downloadWarnSubtitleTracksCapped =>
      'Có hơn 16 luồng phụ đề, chỉ lưu 16 luồng đầu tiên';

  @override
  String downloadWarnSubtitleTooLarge(String label) {
    return 'Nội dung phụ đề vượt giới hạn lưu ngoại tuyến, đã bỏ qua \"$label\"';
  }

  @override
  String downloadWarnSubtitleSaveFailed(String label, String reason) {
    return 'Không lưu được phụ đề \"$label\": $reason';
  }

  @override
  String downloadWarnSubtitleListFailed(String reason) {
    return 'Không lấy được danh sách phụ đề: $reason';
  }

  @override
  String get downloadWarnDanmakuSegmentsCapped =>
      'Danmaku của video vượt quá 120 đoạn, chỉ lưu 120 đoạn đầu tiên';

  @override
  String downloadWarnDanmakuSegmentTooMany(int segment) {
    return 'Đoạn danmaku $segment có hơn 6000 mục, chỉ lưu 6000 mục đầu tiên';
  }

  @override
  String downloadWarnDanmakuLongSkipped(int segment) {
    return 'Đoạn danmaku $segment có mục quá dài, đã bỏ qua';
  }

  @override
  String get downloadWarnDanmakuCapacity =>
      'Danmaku vượt giới hạn dung lượng lưu ngoại tuyến, phần còn lại chưa được lưu';

  @override
  String get downloadWarnDanmakuCapped =>
      'Danmaku vượt quá 60000 mục, chỉ lưu 60000 mục đầu tiên';

  @override
  String downloadWarnDanmakuSegmentFailed(int segment, String reason) {
    return 'Không lấy được đoạn danmaku $segment: $reason';
  }

  @override
  String get downloadErrContentFormat => 'Lỗi mạng hoặc định dạng nội dung';

  @override
  String get downloadErrCoverUrlInvalid => 'Địa chỉ ảnh bìa không hợp lệ';

  @override
  String get downloadErrCoverResponseInvalid =>
      'Phản hồi ảnh bìa không hợp lệ hoặc vượt quá 4 MiB';

  @override
  String get downloadErrCoverTooLarge => 'Ảnh bìa vượt quá 4 MiB';

  @override
  String get downloadErrCoverTimeout => 'Đọc ảnh bìa bị quá thời gian';

  @override
  String get downloadErrCoverRedirects => 'Ảnh bìa chuyển hướng quá nhiều lần';

  @override
  String get downloadErrPublicOpenUnsupported =>
      'Nền tảng hiện tại không thể mở bản tải xuống công khai này';

  @override
  String get downloadErrOfflineFileUnreadable =>
      'Tệp ngoại tuyến không tồn tại hoặc không thể đọc';

  @override
  String get downloadErrOfflineDirUnavailable =>
      'Thư mục ngoại tuyến không khả dụng';

  @override
  String get downloadErrServiceClosed => 'Dịch vụ tải xuống đã đóng';

  @override
  String get downloadErrMergeUnavailableChooseSeparate =>
      'Hiện không thể ghép âm thanh và video, hãy chọn lưu riêng từng luồng';

  @override
  String get downloadErrQueueLimit => 'Hàng đợi tải xuống giữ tối đa 500 mục';

  @override
  String get downloadErrTrackUnavailable =>
      'Chất lượng hoặc luồng âm thanh/video đã chọn không khả dụng';

  @override
  String get downloadErrRefreshedTrackUnavailable =>
      'Các luồng đã chọn không khả dụng sau khi làm mới';

  @override
  String get downloadErrIndexWriteFailed => 'Không thể ghi chỉ mục tải xuống';

  @override
  String get downloadErrFileIoFailed =>
      'Không thể đọc hoặc ghi tệp ngoại tuyến';

  @override
  String get downloadErrGeneric => 'Tải xuống thất bại, vui lòng thử lại';

  @override
  String get downloadErrMediaFileUnreadable =>
      'Tệp phương tiện không tồn tại hoặc không thể đọc';

  @override
  String downloadWarnExtrasFailedWith(String reason) {
    return 'Tải nội dung phụ thất bại: $reason';
  }

  @override
  String get downloadWarnExtrasFailed => 'Tải nội dung phụ thất bại';

  @override
  String get downloadErrPublicDeleteUnsupported =>
      'Nền tảng hiện tại không thể xóa bản tải xuống công khai này';

  @override
  String get downloadErrIndexSwitchFailed =>
      'Không thể chuyển chỉ mục tải xuống';

  @override
  String get downloadErrAccountSwitched => 'Tài khoản đã thay đổi';

  @override
  String get downloadFolderAccessRequired =>
      'Cần quyền truy cập tệp để chọn và lưu tải xuống. Hãy cho phép truy cập rồi thử lại.';

  @override
  String get downloadFolderReadFailed =>
      'Không thể đọc thư mục, vui lòng thử lại';

  @override
  String get downloadFolderSaveFailed =>
      'Không thể lưu vào thư mục này, vui lòng thử lại';

  @override
  String get downloadFolderDialogTitle => 'Chọn thư mục tải xuống';

  @override
  String get downloadFolderParent => 'Lên một cấp';

  @override
  String get downloadFolderChooseLocation => 'Chọn vị trí lưu trữ';

  @override
  String get downloadFolderReauthorize => 'Cấp quyền lại';

  @override
  String get downloadFolderReload => 'Tải lại';

  @override
  String get downloadFolderNoStorage => 'Không có thiết bị lưu trữ khả dụng';

  @override
  String get downloadFolderEmpty => 'Thư mục này không có thư mục con';

  @override
  String get downloadFolderTruncated =>
      'Quá nhiều thư mục con, chỉ hiển thị 2000 mục đầu tiên.';

  @override
  String get downloadFolderAffectsNewOnly =>
      'Chỉ ảnh hưởng đến các tác vụ thêm sau này.';

  @override
  String get downloadFolderChooseThis => 'Chọn thư mục này';

  @override
  String get downloadDialogNoVideoTrack =>
      'Tập này không có luồng video để tải xuống';

  @override
  String get downloadDialogNoAudioTrack =>
      'Tập này không có luồng âm thanh để tải xuống';

  @override
  String get downloadDialogOptionsFailed =>
      'Không thể đọc tùy chọn tải xuống, vui lòng thử lại';

  @override
  String get downloadDialogAccountChanged =>
      'Tài khoản đã thay đổi, hãy mở lại cửa sổ tải xuống';

  @override
  String downloadDialogAdded(int count) {
    return 'Đã thêm $count tác vụ tải xuống';
  }

  @override
  String get downloadDialogAddFailed =>
      'Không thể thêm tác vụ, vui lòng thử lại';

  @override
  String get downloadDialogTitle => 'Tải video xuống';

  @override
  String downloadDialogSelectHint(int selected, int total) {
    return 'Chọn phần hoặc tập · đã chọn $selected / $total';
  }

  @override
  String get downloadDialogSelectAll => 'Chọn tất cả';

  @override
  String get downloadDialogClear => 'Xóa chọn';

  @override
  String downloadEpisodeNumber(String number) {
    return 'Tập $number';
  }

  @override
  String get downloadDialogNotDownloadable => 'Không thể tải xuống';

  @override
  String get downloadDialogLoadingOptions =>
      'Đang đọc chất lượng video và âm thanh khả dụng…';

  @override
  String get downloadDialogQuality => 'Chất lượng video';

  @override
  String get downloadDialogCodec => 'Bộ mã hóa video';

  @override
  String get downloadDialogAudioQuality => 'Chất lượng âm thanh';

  @override
  String get downloadDialogAudioFallbackHint =>
      'Nếu tập khác không có chất lượng âm thanh đã chọn, sẽ tự động chọn mức khả dụng';

  @override
  String get downloadDialogOutput => 'Định dạng lưu';

  @override
  String get downloadDialogMergeHint =>
      'Giữ nguyên chất lượng gốc, phụ đề và danmaku được lưu riêng';

  @override
  String get downloadDialogMergeUnavailableHint =>
      'Hiện không thể ghép, hãy lưu riêng từng luồng';

  @override
  String get downloadDialogSaveDanmaku => 'Lưu danmaku';

  @override
  String get downloadDialogSaveSubtitles => 'Lưu phụ đề';

  @override
  String get downloadDialogReloadOptions => 'Đọc lại tùy chọn tải xuống';

  @override
  String get downloadDialogAdding => 'Đang thêm…';

  @override
  String get downloadDialogStart => 'Bắt đầu tải xuống';

  @override
  String get downloadOutputSeparate => 'Luồng âm thanh/video riêng';

  @override
  String get downloadOutputMp4 => 'Ghép thành MP4';

  @override
  String get downloadOutputMkv => 'Ghép thành MKV';

  @override
  String get downloadCategoryAll => 'Tất cả';

  @override
  String get downloadCategoryVideo => 'Video';

  @override
  String get downloadCategoryBangumi => 'Anime';

  @override
  String get downloadCategoryGuochuang => 'Hoạt hình Trung Quốc';

  @override
  String get downloadCategoryCinema => 'Phim & Series';

  @override
  String get downloadGroupSeason => 'Mùa này';

  @override
  String get downloadGroupCollection => 'Bộ sưu tập video';

  @override
  String get downloadGroupVideo => 'Các phần video';

  @override
  String downloadCountEpisodes(int count) {
    return '$count tập';
  }

  @override
  String downloadCountCollection(int posts, int parts) {
    return '$posts video · $parts P';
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
  String get downloadQuality1080p60 => '1080P 60 khung hình/giây';

  @override
  String get downloadQuality720p60 => '720P 60 khung hình/giây';

  @override
  String downloadQualityFallback(int quality) {
    return 'Chất lượng $quality';
  }

  @override
  String get downloadNoticeFailed => 'Thao tác thất bại, vui lòng thử lại';

  @override
  String get downloadScreenRefresh => 'Làm mới tải xuống';

  @override
  String get downloadScreenSettings => 'Cài đặt tải xuống';

  @override
  String get downloadTabCompleted => 'Đã hoàn tất';

  @override
  String get downloadTabQueue => 'Hàng đợi';

  @override
  String get downloadSearchHint => 'Tìm theo tiêu đề hoặc tập';

  @override
  String get downloadPauseAll => 'Tạm dừng tất cả';

  @override
  String get downloadResumeAll => 'Tiếp tục tất cả';

  @override
  String get downloadEmptyNoMatch => 'Không có tác vụ tải xuống phù hợp';

  @override
  String get downloadEmptyNoCompleted => 'Chưa có bản tải xuống nào hoàn tất';

  @override
  String downloadEmptyNoCompletedCategory(String category) {
    return 'Chưa có bản tải xuống $category nào hoàn tất';
  }

  @override
  String get downloadEmptyNone => 'Chưa có tác vụ tải xuống';

  @override
  String downloadTransferred(String bytes) {
    return 'Đã truyền $bytes';
  }

  @override
  String get downloadStatusQueued => 'Đang chờ';

  @override
  String get downloadStatusResolving => 'Đang phân giải';

  @override
  String get downloadStatusDownloading => 'Đang tải xuống';

  @override
  String get downloadStatusVerifying => 'Đang lưu';

  @override
  String get downloadStatusMuxing => 'Đang ghép';

  @override
  String get downloadStatusPaused => 'Đã tạm dừng';

  @override
  String get downloadStatusFailed => 'Tải xuống thất bại';

  @override
  String get downloadStatusCompleted => 'Đã hoàn tất';

  @override
  String get downloadActionPlay => 'Phát';

  @override
  String get downloadActionPause => 'Tạm dừng';

  @override
  String get downloadActionRetry => 'Thử lại';

  @override
  String get downloadActionResume => 'Tiếp tục';

  @override
  String get downloadActionOpenFolder => 'Mở thư mục';

  @override
  String get downloadActionDeleteTask => 'Xóa tác vụ';

  @override
  String downloadWarningPrefix(String warning) {
    return 'Lưu ý: $warning';
  }

  @override
  String get downloadDeleteTitle => 'Xóa tác vụ tải xuống';

  @override
  String get downloadDeleteFilesToo => 'Đồng thời xóa các tệp đã tải';

  @override
  String get downloadSettingsAbsolutePath =>
      'Vui lòng nhập đường dẫn tuyệt đối';

  @override
  String get downloadSettingsSaveFailed => 'Lưu thất bại, vui lòng thử lại';

  @override
  String get downloadSettingsConcurrency => 'Số tác vụ tải xuống đồng thời';

  @override
  String get downloadSettingsPublicLocation =>
      'Vị trí tải xuống công khai (thay đổi chỉ ảnh hưởng tác vụ mới)';

  @override
  String get downloadSettingsDefaultLocationHint =>
      'Mặc định lưu trong thư mục ngoại tuyến của thư mục tài liệu ứng dụng. Thay đổi thư mục chỉ ảnh hưởng đến các tác vụ thêm sau này.';

  @override
  String get downloadSettingsCustomDirectory => 'Thư mục tải xuống tùy chỉnh';

  @override
  String get downloadSettingsCustomDirectoryHint =>
      'Để trống để dùng thư mục mặc định';

  @override
  String get downloadSettingsSaving => 'Đang lưu…';

  @override
  String get downloadSettingsSave => 'Lưu';

  @override
  String get downloadLocalLabel => 'Cục bộ';

  @override
  String get downloadSummaryCollapse => 'Thu gọn mô tả';

  @override
  String get downloadSummaryExpand => 'Mở rộng mô tả';

  @override
  String downloadOfflineExtrasWarning(String warning) {
    return 'Lưu ý về nội dung phụ ngoại tuyến: $warning';
  }

  @override
  String get downloadUnsectioned => 'Chưa phân loại';

  @override
  String get downloadBackToDownloads => 'Quay lại Tải xuống';

  @override
  String get downloadAllDownloads => 'Tất cả tải xuống';

  @override
  String downloadGroupDownloaded(String count) {
    return 'Đã tải $count';
  }

  @override
  String downloadGroupDownloadedWithTitle(String title, String count) {
    return '$title · Đã tải $count';
  }

  @override
  String get downloadNowPlaying => 'Đang phát';

  @override
  String downloadLocalVersionsTooltip(int count) {
    return '$count phiên bản cục bộ';
  }

  @override
  String downloadVersionsCount(int count) {
    return '$count phiên bản';
  }

  @override
  String get downloadLocalFileUnavailable => 'Tệp cục bộ không khả dụng';

  @override
  String get downloadOpeningLocal => 'Đang mở tệp cục bộ…';

  @override
  String get downloadOfflineUnavailable =>
      'Bản tải xuống ngoại tuyến này không còn khả dụng, có thể đã bị xóa hoặc đã đổi tài khoản';

  @override
  String get downloadInfoCollapse => 'Thu gọn thông tin ngoại tuyến';

  @override
  String get downloadInfoExpand => 'Mở rộng thông tin ngoại tuyến';

  @override
  String get inboxErrWriteUncertainRetry =>
      'Kết quả thao tác chưa được xác nhận. Hãy làm mới để kiểm tra trước khi quyết định thử lại.';

  @override
  String get inboxErrWriteIncomplete =>
      'Thao tác chưa hoàn tất. Hãy làm mới để kiểm tra rồi thao tác lại.';

  @override
  String get inboxErrCenterLoadFailed =>
      'Không thể tải tính năng tin nhắn, vui lòng thử lại';

  @override
  String get inboxSettingsSaved => 'Đã lưu cài đặt';

  @override
  String inboxWordInvalid(int length, int limit) {
    return 'Hãy nhập từ khóa chặn không trùng lặp, tối đa $length ký tự và $limit từ';
  }

  @override
  String get inboxWordAdded => 'Đã thêm từ khóa chặn';

  @override
  String get inboxWordRemoved => 'Đã xóa từ khóa chặn';

  @override
  String get inboxBlacklistRemoved => 'Đã bỏ khỏi danh sách chặn';

  @override
  String get inboxContentPushSaved => 'Đã lưu cài đặt đẩy nội dung';

  @override
  String get inboxBlacklistAdded => 'Đã thêm vào danh sách chặn';

  @override
  String get inboxReportSubmitted => 'Đã gửi báo cáo';

  @override
  String inboxMarkReadAll(int count) {
    return 'Đã đánh dấu đã đọc $count cuộc trò chuyện riêng đã tải';
  }

  @override
  String inboxMarkReadPartialUncertain(int acknowledged, int requested) {
    return 'Đã xác nhận $acknowledged/$requested cuộc trò chuyện đã đọc và dừng các thao tác tiếp theo. Kết quả thao tác cuối chưa được xác nhận, hãy làm mới để kiểm tra.';
  }

  @override
  String inboxMarkReadPartial(int acknowledged, int requested) {
    return 'Đã xác nhận $acknowledged/$requested cuộc trò chuyện đã đọc và dừng các thao tác tiếp theo. Hãy làm mới để kiểm tra rồi thao tác lại.';
  }

  @override
  String inboxClearAll(int count) {
    return 'Đã xóa $count cuộc trò chuyện đã được xác nhận';
  }

  @override
  String inboxClearPartialUncertain(int removed, int requested) {
    return 'Đã xác nhận xóa $removed/$requested cuộc trò chuyện và dừng các thao tác tiếp theo. Kết quả thao tác cuối chưa được xác nhận, hãy làm mới để kiểm tra.';
  }

  @override
  String inboxClearPartial(int removed, int requested) {
    return 'Đã xác nhận xóa $removed/$requested cuộc trò chuyện và dừng các thao tác tiếp theo. Hãy làm mới để kiểm tra rồi thao tác lại.';
  }

  @override
  String get inboxErrLoadFailed => 'Không thể tải tin nhắn, vui lòng thử lại';

  @override
  String get inboxErrWriteIncompleteRetry =>
      'Thao tác chưa hoàn tất. Hãy làm mới để kiểm tra rồi thử lại.';

  @override
  String inboxUserFallback(String id) {
    return 'Người dùng $id';
  }

  @override
  String get inboxEmotesEmpty => 'Không có biểu tượng cảm xúc khả dụng';

  @override
  String get inboxMessageLengthInvalid => 'Hãy nhập tin nhắn từ 1–1000 ký tự';

  @override
  String get inboxConversationRemoved => 'Đã xóa cuộc trò chuyện';

  @override
  String get inboxConversationPinned => 'Đã ghim cuộc trò chuyện';

  @override
  String get inboxConversationUnpinned => 'Đã bỏ ghim';

  @override
  String get inboxMuteOn => 'Đã bật không làm phiền';

  @override
  String get inboxMuteOff => 'Đã tắt không làm phiền';

  @override
  String get inboxSent => 'Đã gửi';

  @override
  String get inboxMarkedRead => 'Đã đánh dấu đã đọc';

  @override
  String get inboxErrLoginToManage => 'Đăng nhập để quản lý tin nhắn';

  @override
  String get inboxErrChatSettingsUnsupported =>
      'Cuộc trò chuyện này chưa hỗ trợ cài đặt trò chuyện';

  @override
  String get inboxErrLoginToView => 'Đăng nhập để xem tin nhắn của tôi';

  @override
  String get inboxErrMessageInaccessible =>
      'Không thể truy cập tin nhắn này hoặc tài khoản tạm thời không thể thực hiện thao tác này';

  @override
  String get inboxErrSendUnsupported =>
      'Cuộc trò chuyện này chưa hỗ trợ gửi tin nhắn';

  @override
  String get inboxErrManageUnsupported =>
      'Cuộc trò chuyện này chưa hỗ trợ quản lý';

  @override
  String get inboxComposerImageReadFailed =>
      'Không thể đọc ảnh, vui lòng chọn lại';

  @override
  String get inboxComposerTooLong => 'Tin nhắn riêng tối đa 1000 ký tự';

  @override
  String get inboxEmotesTitle => 'Biểu tượng cảm xúc tin nhắn';

  @override
  String get inboxPickImageTooltip => 'Chọn ảnh để gửi';

  @override
  String get inboxImageSendSeparately => 'Ảnh sẽ được gửi riêng';

  @override
  String get inboxImageRemove => 'Xóa ảnh';

  @override
  String get inboxImageSend => 'Gửi ảnh';

  @override
  String get inboxComposerHint => 'Nhập tin nhắn riêng';

  @override
  String get inboxSending => 'Đang gửi';

  @override
  String get inboxSend => 'Gửi';

  @override
  String get inboxImageNoPreview => 'Không thể xem trước';

  @override
  String get inboxEmotesDialogEmpty =>
      'Không có biểu tượng cảm xúc tin nhắn khả dụng';

  @override
  String get inboxVoiceMessage => 'Tin nhắn thoại';

  @override
  String inboxVoiceSeconds(int seconds) {
    return 'Thoại $seconds giây';
  }

  @override
  String get inboxViewPrivateImage => 'Xem ảnh tin nhắn riêng';

  @override
  String get inboxViewMessageImage => 'Xem ảnh tin nhắn';

  @override
  String get inboxViewDetails => 'Xem chi tiết';

  @override
  String get inboxViewSharedContent => 'Xem nội dung được chia sẻ';

  @override
  String get inboxViewContent => 'Xem nội dung';

  @override
  String get inboxImageLoadFailed => 'Tạm thời không thể tải ảnh';

  @override
  String inboxReplyTo(String author) {
    return 'Trả lời @$author';
  }

  @override
  String get inboxReplyClose => 'Đóng trả lời';

  @override
  String get inboxReplyViewOriginal => 'Xem video hoặc nội dung gốc';

  @override
  String get inboxSectionPrivate => 'Tin nhắn riêng';

  @override
  String get inboxSectionReplies => 'Trả lời tôi';

  @override
  String get inboxSectionMentions => '@Tôi';

  @override
  String get inboxSectionLikes => 'Lượt thích nhận được';

  @override
  String get inboxSectionSystem => 'Thông báo hệ thống';

  @override
  String get inboxSettingNotification => 'Thông báo tin nhắn';

  @override
  String get inboxSettingReceiveUnfollowed =>
      'Nhận tin nhắn từ người chưa theo dõi';

  @override
  String get inboxSettingFoldUnfollowed =>
      'Thu gọn tin nhắn từ người chưa theo dõi';

  @override
  String get inboxSettingReply => 'Thông báo trả lời tôi';

  @override
  String get inboxSettingMention => 'Thông báo @tôi';

  @override
  String get inboxSettingLike => 'Thông báo lượt thích';

  @override
  String get inboxSettingSmartIntercept => 'Chặn tin nhắn riêng thông minh';

  @override
  String get inboxOptionOn => 'Bật';

  @override
  String get inboxOptionOff => 'Tắt';

  @override
  String get inboxOptionEveryone => 'Mọi người';

  @override
  String get inboxOptionFollowing => 'Người tôi theo dõi';

  @override
  String get inboxOptionNone => 'Không nhận';

  @override
  String get inboxPeopleFans => 'Người theo dõi mới';

  @override
  String get inboxReadAllTooltip => 'Đánh dấu đã đọc các tin nhắn riêng đã tải';

  @override
  String get inboxReadAllNone =>
      'Không có cuộc trò chuyện chưa đọc cần xác nhận trong các tin nhắn riêng đã tải';

  @override
  String get inboxReadAllConfirmTitle =>
      'Đánh dấu đã đọc các tin nhắn riêng đã tải?';

  @override
  String inboxReadAllConfirmBody(int count) {
    return 'Sẽ xác nhận tin nhắn cuối cùng đã biết của $count cuộc trò chuyện đã tải. Tin nhắn mới chưa tải và các loại tin nhắn khác không nằm trong phạm vi này.';
  }

  @override
  String get inboxMoreTooltip => 'Thao tác tin nhắn khác';

  @override
  String get inboxMenuSettings => 'Cài đặt tin nhắn';

  @override
  String get inboxMenuContacts => 'Danh bạ';

  @override
  String get inboxMenuUpAssistant => 'Trợ lý người đăng';

  @override
  String get inboxMenuFanGroups => 'Trợ lý nhóm người hâm mộ';

  @override
  String get inboxMenuReload => 'Tải lại tin nhắn';

  @override
  String get inboxMenuClear => 'Xóa các cuộc trò chuyện riêng đã tải';

  @override
  String get inboxClearNone =>
      'Hãy tải các cuộc trò chuyện cần xóa trong danh sách tin nhắn riêng trước';

  @override
  String get inboxClearConfirmTitle => 'Xóa các cuộc trò chuyện riêng đã tải?';

  @override
  String inboxClearConfirmBody(int count) {
    return 'Sẽ xóa $count cuộc trò chuyện một-một đã tải, không thu hồi tin nhắn đã gửi. Các cuộc trò chuyện chưa tải không bị ảnh hưởng.';
  }

  @override
  String get inboxChatSettingsTitle => 'Cài đặt trò chuyện';

  @override
  String get inboxClose => 'Đóng';

  @override
  String get inboxBlacklist => 'Danh sách chặn';

  @override
  String get inboxBlockedWords => 'Từ khóa chặn';

  @override
  String get inboxBlockedWordsTitle => 'Từ khóa chặn tin nhắn riêng';

  @override
  String get inboxBlockedWordAdd => 'Thêm từ khóa chặn';

  @override
  String get inboxAdd => 'Thêm';

  @override
  String get inboxBlockedWordDelete => 'Xóa từ khóa chặn';

  @override
  String get inboxPeopleEmpty => 'Chưa có bản ghi';

  @override
  String get inboxUnblockConfirmTitle => 'Bỏ khỏi danh sách chặn?';

  @override
  String get inboxUnblockConfirmBody =>
      'Người dùng này sẽ có thể liên hệ với bạn theo cài đặt tin nhắn của bạn.';

  @override
  String get inboxUnblock => 'Bỏ chặn';

  @override
  String get inboxSendMessage => 'Nhắn tin';

  @override
  String get inboxLoadMore => 'Tải thêm';

  @override
  String get inboxAssistantsEmpty =>
      'Tài khoản hiện tại không có cuộc trò chuyện khả dụng';

  @override
  String get inboxReload => 'Tải lại';

  @override
  String get inboxChatPin => 'Ghim cuộc trò chuyện';

  @override
  String get inboxChatMute => 'Không làm phiền';

  @override
  String get inboxChatContentPush => 'Nhận nội dung đẩy';

  @override
  String get inboxChatBlock => 'Thêm vào danh sách chặn';

  @override
  String get inboxBlockConfirmTitle => 'Thêm vào danh sách chặn?';

  @override
  String get inboxBlockConfirmBody =>
      'Sẽ hủy theo dõi và đăng ký bộ sưu tập, đồng thời hạn chế người dùng này tương tác với bạn hoặc xem trang cá nhân của bạn.';

  @override
  String get inboxChatMarkRead => 'Đánh dấu đã đọc';

  @override
  String get inboxChatReload => 'Tải lại cuộc trò chuyện';

  @override
  String get inboxChatReport => 'Báo cáo cuộc trò chuyện';

  @override
  String get inboxChatRemove => 'Xóa cuộc trò chuyện này';

  @override
  String get inboxChatRemoveSubtitle =>
      'Xóa khỏi danh sách, không thu hồi tin nhắn đã gửi';

  @override
  String get inboxChatRemoveConfirmTitle => 'Xóa cuộc trò chuyện này?';

  @override
  String get inboxChatRemoveConfirmBody =>
      'Thao tác này không thu hồi tin nhắn đã gửi.';

  @override
  String get inboxReportReasonPorn => 'Khiêu dâm, thô tục';

  @override
  String get inboxReportReasonPolitical => 'Nhạy cảm chính trị';

  @override
  String get inboxReportReasonIllegal => 'Vi phạm pháp luật, có hại';

  @override
  String get inboxReportReasonSpam => 'Quảng cáo, quấy rối';

  @override
  String get inboxReportReasonAbuse => 'Công kích cá nhân';

  @override
  String get inboxReportReasonFraud => 'Lừa đảo';

  @override
  String get inboxReportReasonOther => 'Khác';

  @override
  String get inboxReportDetails => 'Mô tả bổ sung';

  @override
  String get inboxReportOtherRequired => 'Hãy bổ sung mô tả khi chọn Khác';

  @override
  String get inboxReportSubmit => 'Gửi báo cáo';

  @override
  String get inboxRetry => 'Thử lại';

  @override
  String get inboxConfirm => 'Xác nhận';

  @override
  String get inboxMyMessages => 'Tin nhắn của tôi';

  @override
  String get inboxLogin => 'Đăng nhập';

  @override
  String get inboxSelectConversation =>
      'Chọn một cuộc trò chuyện để xem tin nhắn';

  @override
  String get inboxTabReplies => 'Trả lời';

  @override
  String get inboxTabMentions => 'Của tôi';

  @override
  String get inboxTabMentionsShort => '@Tôi';

  @override
  String get inboxBackToHome => 'Quay lại trang chủ tin nhắn';

  @override
  String get inboxEmpty => 'Chưa có tin nhắn';

  @override
  String get inboxNoMatches =>
      'Không có kết quả phù hợp trong các cuộc trò chuyện đã tải';

  @override
  String get inboxSearchClose => 'Đóng tìm kiếm cuộc trò chuyện';

  @override
  String get inboxSearch => 'Tìm cuộc trò chuyện';

  @override
  String get inboxUnread => 'Chưa đọc';

  @override
  String get inboxSearchHint => 'Tìm trong các cuộc trò chuyện đã tải';

  @override
  String get inboxConvPin => 'Ghim cuộc trò chuyện';

  @override
  String get inboxConvUnpin => 'Bỏ ghim';

  @override
  String get inboxConvMute => 'Không làm phiền';

  @override
  String get inboxConvUnmute => 'Tắt không làm phiền';

  @override
  String get inboxConvRemove => 'Xóa cuộc trò chuyện';

  @override
  String get inboxConvRemoveTitle => 'Xóa cuộc trò chuyện?';

  @override
  String inboxConvRemoveBody(String title) {
    return 'Sẽ xóa “$title” khỏi danh sách cuộc trò chuyện, không thu hồi tin nhắn đã gửi.';
  }

  @override
  String get inboxConvRemoveConfirm => 'Xóa';

  @override
  String get inboxConvPinnedTooltip => 'Đã ghim';

  @override
  String get inboxConvMutedTooltip => 'Không làm phiền';

  @override
  String get inboxConvManage => 'Quản lý cuộc trò chuyện';

  @override
  String get inboxNotificationReply => 'Trả lời';

  @override
  String get inboxViewOriginal => 'Xem nội dung gốc';

  @override
  String get inboxEndSystem =>
      'Đang hiển thị 20 thông báo hệ thống gần nhất, hãy mở trang tin nhắn chính thức để xem thêm';

  @override
  String get inboxEndLoaded500 => 'Đã tải 500 tin nhắn';

  @override
  String get inboxEndNoMore => 'Không còn tin nhắn nào';

  @override
  String get inboxBackToList => 'Quay lại danh sách cuộc trò chuyện';

  @override
  String get inboxViewOnly => 'Cuộc trò chuyện này chỉ hỗ trợ xem';

  @override
  String get inboxThreadEmpty => 'Chưa có tin nhắn trong cuộc trò chuyện';

  @override
  String get inboxMe => 'Tôi';

  @override
  String get inboxLoadEarlier => 'Tải tin nhắn cũ hơn';

  @override
  String get inboxEndNoEarlier => 'Không còn tin nhắn cũ hơn';

  @override
  String get searchHistoryTitle => 'Lịch sử tìm kiếm';

  @override
  String get searchHistoryClear => 'Xóa';

  @override
  String get searchHistoryRecord => 'Lưu lịch sử tìm kiếm';

  @override
  String get searchHistoryDisabledNote =>
      'Đã tắt lịch sử. Các tìm kiếm mới sẽ không được lưu.';

  @override
  String get searchHistorySettingFailed =>
      'Không thể lưu cài đặt lịch sử tìm kiếm. Vui lòng thử lại.';

  @override
  String get searchHistoryAccessFailed =>
      'Không thể đọc hoặc ghi lịch sử tìm kiếm. Vui lòng thử lại sau.';

  @override
  String get searchHistoryEmpty => 'Chưa có lịch sử tìm kiếm';

  @override
  String searchHistoryDelete(String query) {
    return 'Xóa mục lịch sử: $query';
  }

  @override
  String get searchCollapse => 'Thu gọn';

  @override
  String get searchExpandMore => 'Xem thêm';

  @override
  String get searchTrendingTitle => 'Xu hướng';

  @override
  String get searchTrendingFailed => 'Không thể tải xu hướng tìm kiếm';

  @override
  String get searchTrendingEmpty => 'Chưa có xu hướng tìm kiếm';

  @override
  String get searchRetry => 'Thử lại';

  @override
  String get searchSuggestionsTitle => 'Gợi ý tìm kiếm';

  @override
  String get searchSuggestionsFailed => 'Không thể tải gợi ý tìm kiếm';

  @override
  String get searchSuggestionsEmpty =>
      'Không có gợi ý. Bạn có thể tìm kiếm trực tiếp.';

  @override
  String get searchHint => 'Tìm video, người đăng, anime';

  @override
  String get searchClearInput => 'Xóa nội dung nhập';

  @override
  String get searchAction => 'Tìm kiếm';

  @override
  String get searchSortTitle => 'Sắp xếp theo';

  @override
  String get searchSortClose => 'Đóng sắp xếp';

  @override
  String get searchFilterButton => 'Bộ lọc';

  @override
  String searchFilterRemove(String label) {
    return 'Gỡ bộ lọc: $label';
  }

  @override
  String get searchDatePickHelp => 'Chọn ngày đăng';

  @override
  String get searchDateConfirm => 'OK';

  @override
  String get searchFilterTitle => 'Bộ lọc tìm kiếm';

  @override
  String get searchFilterClose => 'Đóng bộ lọc';

  @override
  String get searchFilterGroupSort => 'Sắp xếp';

  @override
  String get searchFilterGroupDuration => 'Thời lượng';

  @override
  String get searchFilterGroupPublished => 'Thời gian đăng';

  @override
  String get searchFilterGroupVideoZone => 'Danh mục';

  @override
  String get searchFilterGroupArticleZone => 'Chuyên mục bài viết';

  @override
  String get searchFilterGroupUserType => 'Loại người dùng';

  @override
  String get searchFilterReset => 'Đặt lại';

  @override
  String get searchFilterApply => 'Áp dụng bộ lọc';

  @override
  String searchSeeMore(String category) {
    return 'Xem thêm $category ›';
  }

  @override
  String get searchEnterProfile => 'Vào trang cá nhân ›';

  @override
  String searchUserStats(String fans, String videos) {
    return 'Người theo dõi: $fans  ·  Video: $videos';
  }

  @override
  String get searchSeeAllUploads => 'Xem tất cả video của họ ›';

  @override
  String searchScore(String score) {
    return '$score điểm';
  }

  @override
  String searchArticleStats(String views, String likes, String replies) {
    return '$views lượt đọc · $likes lượt thích · $replies bình luận';
  }

  @override
  String get searchReadArticle => 'Đọc bài viết';

  @override
  String get searchRefreshTooltip => 'Làm mới kết quả tìm kiếm';

  @override
  String get searchPromptEmpty => 'Nhập từ khóa để bắt đầu tìm kiếm';

  @override
  String get searchFailed => 'Tìm kiếm thất bại. Vui lòng thử lại.';

  @override
  String get searchNoResultsAll =>
      'Không tìm thấy nội dung liên quan. Hãy thử từ khóa hoặc bộ lọc khác.';

  @override
  String searchNoResultsCategory(String category) {
    return 'Không tìm thấy $category liên quan. Hãy thử từ khóa hoặc bộ lọc khác.';
  }

  @override
  String get searchNextPageFailed => 'Không thể tải trang tiếp theo';

  @override
  String get searchLoadMore => 'Tải thêm';

  @override
  String get searchEndReached => 'Bạn đã xem hết';

  @override
  String get searchCategoryAll => 'Tất cả';

  @override
  String get searchCategoryVideo => 'Video';

  @override
  String get searchCategoryAnime => 'Anime';

  @override
  String get searchCategoryFilm => 'Phim ảnh';

  @override
  String get searchCategoryLive => 'Trực tiếp';

  @override
  String get searchCategoryArticle => 'Bài viết';

  @override
  String get searchCategoryUser => 'Người dùng';

  @override
  String get searchOrderRelevance => 'Liên quan nhất';

  @override
  String get searchOrderViews => 'Nhiều lượt xem nhất';

  @override
  String get searchOrderLatest => 'Mới nhất';

  @override
  String get searchOrderDanmaku => 'Nhiều Danmaku nhất';

  @override
  String get searchOrderFavorites => 'Nhiều yêu thích nhất';

  @override
  String get searchOrderReads => 'Nhiều lượt đọc nhất';

  @override
  String get searchOrderLikes => 'Nhiều lượt thích nhất';

  @override
  String get searchOrderComments => 'Nhiều bình luận nhất';

  @override
  String get searchOrderFansDescending => 'Người theo dõi: cao đến thấp';

  @override
  String get searchOrderFansAscending => 'Người theo dõi: thấp đến cao';

  @override
  String get searchOrderLevelDescending => 'Cấp độ: cao đến thấp';

  @override
  String get searchOrderLevelAscending => 'Cấp độ: thấp đến cao';

  @override
  String get searchDurationAny => 'Mọi thời lượng';

  @override
  String get searchDurationUnderTen => 'Dưới 10 phút';

  @override
  String get searchDurationTenToThirty => '10–30 phút';

  @override
  String get searchDurationThirtyToSixty => '30–60 phút';

  @override
  String get searchDurationOverSixty => 'Trên 60 phút';

  @override
  String get searchUserTypeAny => 'Tất cả người dùng';

  @override
  String get searchUserTypeUploader => 'Người đăng';

  @override
  String get searchUserTypeOrdinary => 'Người dùng thường';

  @override
  String get searchUserTypeVerified => 'Người dùng đã xác minh';

  @override
  String get searchZoneAny => 'Tất cả danh mục';

  @override
  String get searchZoneAnimation => 'Hoạt hình';

  @override
  String get searchZoneAnime => 'Anime';

  @override
  String get searchZoneChineseAnimation => 'Hoạt hình Trung Quốc';

  @override
  String get searchZoneMusic => 'Âm nhạc';

  @override
  String get searchZoneDance => 'Khiêu vũ';

  @override
  String get searchZoneGaming => 'Trò chơi';

  @override
  String get searchZoneKnowledge => 'Kiến thức';

  @override
  String get searchZoneTechnology => 'Công nghệ';

  @override
  String get searchZoneSports => 'Thể thao';

  @override
  String get searchZoneCars => 'Xe hơi';

  @override
  String get searchZoneLife => 'Đời sống';

  @override
  String get searchZoneFood => 'Ẩm thực';

  @override
  String get searchZoneAnimals => 'Động vật';

  @override
  String get searchZoneRemix => 'Remix';

  @override
  String get searchZoneFashion => 'Thời trang';

  @override
  String get searchZoneNews => 'Tin tức';

  @override
  String get searchZoneEntertainment => 'Giải trí';

  @override
  String get searchZoneFilmAndTv => 'Phim ảnh';

  @override
  String get searchZoneDocumentary => 'Phim tài liệu';

  @override
  String get searchZoneMovies => 'Phim điện ảnh';

  @override
  String get searchZoneTelevision => 'Phim truyền hình';

  @override
  String get searchZoneInterests => 'Sở thích';

  @override
  String get searchZoneLightNovels => 'Light novel';

  @override
  String get searchZoneNotes => 'Ghi chú';

  @override
  String get searchPeriodAny => 'Mọi lúc';

  @override
  String get searchPeriodDay => '24 giờ qua';

  @override
  String get searchPeriodWeek => 'Tuần qua';

  @override
  String get searchPeriodHalfYear => '6 tháng qua';

  @override
  String get searchPeriodCustomRange => 'Tùy chọn ngày';

  @override
  String get imageViewerSessionChanged =>
      'Phiên tài khoản đã thay đổi. Vui lòng tải lại ảnh.';

  @override
  String get imageViewerOriginalUnknown =>
      'Kích thước ảnh gốc không xác định hoặc vượt giới hạn tự động tải. Vui lòng xem thủ công.';

  @override
  String get imageViewerLoadCancelled => 'Đã hủy tải ảnh';

  @override
  String get imageViewerOriginalTooLarge =>
      'Ảnh gốc vượt giới hạn tải an toàn (32 MiB / khoảng 67,11 megapixel). Vui lòng xem trên trang chính thức.';

  @override
  String get imageViewerPreviewTooLarge =>
      'Ảnh xem trước vượt giới hạn tải an toàn (32 MiB / khoảng 67,11 megapixel). Vui lòng xem trên trang chính thức.';

  @override
  String get imageViewerOriginalTimeout =>
      'Tải ảnh gốc quá thời gian. Vui lòng thử lại.';

  @override
  String get imageViewerPreviewTimeout =>
      'Tải ảnh xem trước quá thời gian. Vui lòng thử lại.';

  @override
  String get imageViewerOriginalDownloadFailed =>
      'Không thể tải ảnh gốc. Vui lòng thử lại.';

  @override
  String get imageViewerPreviewDownloadFailed =>
      'Không thể tải ảnh xem trước. Vui lòng thử lại.';

  @override
  String get imageViewerOriginalUnreadable =>
      'Không thể đọc ảnh gốc. Vui lòng thử lại.';

  @override
  String get imageViewerPreviewUnreadable =>
      'Không thể đọc ảnh xem trước. Vui lòng thử lại.';

  @override
  String imageViewerSaved(String path) {
    return 'Đã lưu vào $path';
  }

  @override
  String get imageViewerCopied => 'Đã sao chép ảnh vào bộ nhớ tạm';

  @override
  String get imageViewerSaveTimeout =>
      'Lưu quá thời gian. Hãy kiểm tra thư mục ảnh của hệ thống trước.';

  @override
  String get imageViewerCopyTimeout =>
      'Sao chép quá thời gian. Hãy thử dán để xác nhận kết quả.';

  @override
  String get imageViewerSaveFailed =>
      'Không thể lưu ảnh. Hãy kiểm tra quyền thư mục và dung lượng trống rồi thử lại.';

  @override
  String get imageViewerCopyFailed =>
      'Không thể sao chép ảnh. Vui lòng thử lại.';

  @override
  String get miscPageNotFound => 'Không tìm thấy trang này';

  @override
  String get miscSidebarSaveFailed =>
      'Không thể lưu cài đặt thanh bên. Vui lòng thử lại.';

  @override
  String get miscOpenLinkFailed =>
      'Không thể mở liên kết. Vui lòng thử lại sau.';

  @override
  String get miscFeaturedUnavailable => 'Dịch vụ Nổi bật hiện không khả dụng';

  @override
  String get miscVideoAddressInvalid => 'Địa chỉ video không hợp lệ';

  @override
  String get miscHistoryLoginPrompt => 'Đăng nhập để xem lịch sử xem';

  @override
  String get miscSignInAction => 'Đăng nhập';

  @override
  String get miscOfflineServiceMissing => 'Chưa cấu hình phát ngoại tuyến';

  @override
  String get miscCourseAddressInvalid => 'Địa chỉ khóa học không hợp lệ';

  @override
  String get miscCinemaAddressInvalid => 'Địa chỉ phim không hợp lệ';

  @override
  String get miscCoursePlaybackMissing => 'Chưa cấu hình phát khóa học';

  @override
  String get miscCinemaPlaybackMissing => 'Chưa cấu hình phát phim';

  @override
  String get miscLivePlaybackMissing => 'Chưa cấu hình phát trực tiếp';

  @override
  String get miscUserAddressInvalid => 'Địa chỉ người dùng không hợp lệ';

  @override
  String get miscLiveRoomTitle => 'Phòng trực tiếp';

  @override
  String get miscDynamicImagesLabel => 'Ảnh bảng tin';

  @override
  String get miscImagesLabel => 'Hình ảnh';

  @override
  String get miscWatchLaterIncomplete =>
      'Danh sách Xem sau chưa đầy đủ. Vui lòng làm mới.';

  @override
  String get miscErrConnectionTimeout =>
      'Hết thời gian kết nối. Vui lòng thử lại sau.';

  @override
  String get miscErrNetworkUnreachable =>
      'Không thể kết nối Bilibili. Hãy kiểm tra mạng rồi thử lại.';

  @override
  String get miscErrContentNotFound => 'Nội dung được yêu cầu không tồn tại';

  @override
  String get miscErrServiceUnavailable =>
      'Dịch vụ tạm thời không khả dụng. Vui lòng thử lại sau.';

  @override
  String get miscErrUnsupportedStatus =>
      'Dịch vụ trả về trạng thái chưa được hỗ trợ. Vui lòng thử lại sau.';

  @override
  String get miscErrLoginRequired =>
      'Cần đăng nhập hoặc phiên đăng nhập đã hết hạn';

  @override
  String get miscErrChargingExclusive =>
      'Đây là video dành riêng cho gói nạp điện và tài khoản hiện tại chưa có đầy đủ nội dung phát. Hãy đăng nhập tài khoản đã đăng ký gói tương ứng, hoặc đăng ký trên trang web chính thức của Bilibili rồi thử lại. Để xem thử, vui lòng truy cập trang web chính thức.';

  @override
  String get miscErrPaidVideo =>
      'Đây là video trả phí và tài khoản hiện tại chưa có đầy đủ nội dung phát. Hãy đăng nhập tài khoản đã mua, hoặc mua trên trang web chính thức của Bilibili rồi thử lại. Để xem thử, vui lòng truy cập trang web chính thức.';

  @override
  String get miscErrNoWatchPermission =>
      'Tài khoản hiện tại không có quyền xem hoặc nội dung bị giới hạn theo khu vực';

  @override
  String get miscErrCoinVerification =>
      'Không thể hoàn tất xác minh bảo mật khi tặng xu. Vui lòng thử lại sau.';

  @override
  String get miscErrVerificationRequired =>
      'Yêu cầu cần xác minh bảo mật. Hãy hoàn tất xác minh trên trang web chính thức của Bilibili rồi thử lại.';

  @override
  String miscErrRateLimitedRetry(int seconds) {
    return 'Yêu cầu bị giới hạn tần suất hoặc kiểm soát rủi ro. Hãy chờ $seconds giây rồi thử lại. Nếu vẫn lặp lại, hãy kiểm tra trạng thái đăng nhập và xác minh trên trang web chính thức của Bilibili.';
  }

  @override
  String get miscErrRateLimited =>
      'Yêu cầu bị giới hạn tần suất hoặc kiểm soát rủi ro. Vui lòng thử lại sau. Nếu vẫn lặp lại, hãy kiểm tra trạng thái đăng nhập và xác minh trên trang web chính thức của Bilibili.';

  @override
  String get miscErrVideoNotFound => 'Video không tồn tại hoặc đã bị xóa';

  @override
  String get miscErrUnsupportedData =>
      'Dịch vụ trả về dữ liệu chưa được hỗ trợ. Vui lòng thử lại sau.';

  @override
  String get miscErrCoinBanned => 'Tài khoản đã bị khóa nên không thể tặng xu';

  @override
  String get miscErrCoinInsufficient => 'Không đủ xu';

  @override
  String get miscErrCoinVideoMissing =>
      'Video không tồn tại nên không thể tặng xu';

  @override
  String get miscErrCoinSelf =>
      'Bạn không thể tặng xu cho video của chính mình';

  @override
  String get miscErrCoinLimitInvalid =>
      'Số xu đã chọn không phù hợp với giới hạn của video này';

  @override
  String get miscErrCoinTooFast => 'Tặng xu quá nhanh. Vui lòng thử lại sau.';

  @override
  String get miscErrCoinMaxed => 'Video này đã đạt giới hạn xu';

  @override
  String miscErrCoinFailedCode(int code) {
    return 'Tặng xu thất bại (mã lỗi Bilibili $code)';
  }

  @override
  String get miscErrCoinUnavailable =>
      'Hiện chưa thể tặng xu. Vui lòng thử lại sau.';

  @override
  String get miscErrContentUnavailable =>
      'Nội dung này hiện không khả dụng. Vui lòng thử lại sau.';

  @override
  String get miscWindowMinimize => 'Thu nhỏ';

  @override
  String get miscWindowRestore => 'Khôi phục';

  @override
  String get miscWindowMaximize => 'Phóng to';

  @override
  String get miscWindowClose => 'Đóng cửa sổ';

  @override
  String get miscWindowPin => 'Ghim lên trên';

  @override
  String get miscWindowUnpin => 'Bỏ ghim';

  @override
  String get miscWindowMiniPlayer => 'Trình phát mini';

  @override
  String get miscMediaChannelName => 'Phát video';

  @override
  String get miscMediaChannelDescription =>
      'Trạng thái phát và điều khiển phương tiện';

  @override
  String get miscMediaRewind10 => 'Tua lùi 10 giây';

  @override
  String get miscMediaForward10 => 'Tua tới 10 giây';

  @override
  String get miscMediaPlaybackFailed => 'Phát video thất bại';

  @override
  String get miscDownloadDirMissing => 'Thư mục tải xuống không còn tồn tại';

  @override
  String get miscDownloadDirOpenFailed => 'Không thể mở thư mục tải xuống';

  @override
  String get miscDownloadDirAccessFailed =>
      'Không thể truy cập thư mục tải xuống';

  @override
  String miscPickerTooMany(int limit) {
    return 'Lần này bạn chỉ có thể thêm tối đa $limit ảnh. Vui lòng chọn lại.';
  }

  @override
  String get miscPickerTooBig => 'Mỗi ảnh không được vượt quá 10 MB';

  @override
  String get miscPickerEmptyOrTooBig => 'Ảnh trống hoặc vượt quá 10 MB';

  @override
  String get miscPickerBadFormat => 'Vui lòng chọn ảnh JPG, PNG hoặc GIF';

  @override
  String get miscPickerDimensionsTooLarge =>
      'Kích thước ảnh quá lớn. Hãy thu nhỏ rồi thêm lại.';

  @override
  String get miscPickerWindowUnknown =>
      'Không xác định được cửa sổ chọn ảnh. Vui lòng mở lại trang.';

  @override
  String get miscPickerReadFailed => 'Không thể đọc các ảnh đã chọn';

  @override
  String get miscLogNameInvalid => 'Tên tệp nhật ký không hợp lệ';

  @override
  String get miscLogLocationMissing => 'Chưa có vị trí lưu nhật ký';

  @override
  String get miscCaptchaExpired =>
      'Xác minh đã hết thời gian. Vui lòng đóng và thử lại.';

  @override
  String get miscCaptchaLoadTimeout =>
      'Tải mã xác minh quá thời gian. Vui lòng đóng và thử lại.';

  @override
  String get miscCaptchaLoadFailed =>
      'Không thể tải xác minh người dùng. Vui lòng đóng và thử lại.';

  @override
  String get miscCaptchaTitle => 'Xác minh bảo mật';

  @override
  String get miscCaptchaClose => 'Đóng xác minh bảo mật';

  @override
  String get miscWebLoginTimeout =>
      'Trang đăng nhập đã hết thời gian. Vui lòng đóng và thử lại.';

  @override
  String get miscWebLoginWebViewIncomplete =>
      'WebView của hệ thống không đọc được đầy đủ phiên. Hãy cập nhật rồi thử lại, hoặc đăng nhập bằng mã QR.';

  @override
  String get miscWebLoginWindowFailedWindows =>
      'Không thể tạo cửa sổ đăng nhập web. Hãy cài đặt hoặc cập nhật Microsoft Edge WebView2 Runtime, hoặc đăng nhập bằng mã QR.';

  @override
  String get miscWebLoginOpenFailed =>
      'Không thể mở đăng nhập web. Hãy thử lại hoặc đăng nhập bằng mã QR.';

  @override
  String get miscWebLoginSessionFailed =>
      'Không thể đọc phiên đăng nhập web. Hãy thử lại hoặc đăng nhập bằng mã QR.';

  @override
  String get miscWebLoginPageFailed =>
      'Không tải được trang đăng nhập. Hãy kiểm tra mạng rồi thử lại.';

  @override
  String get miscWebLoginTitle => 'Đăng nhập trên trang web Bilibili';

  @override
  String get miscWebLoginClose => 'Đóng đăng nhập web';

  @override
  String get miscWebLoginReopen => 'Mở lại trang đăng nhập';

  @override
  String get miscMouseBackButton => 'Nút bên chuột (Quay lại)';

  @override
  String get miscMouseForwardButton => 'Nút bên chuột (Tiến)';

  @override
  String get playbackYes => 'Có';

  @override
  String get playbackNo => 'Không';

  @override
  String get playbackPlay => 'Phát';

  @override
  String get playbackPause => 'Tạm dừng';

  @override
  String get playbackLive => 'Trực tiếp';

  @override
  String get playbackListenVideo => 'Nghe video';

  @override
  String get playbackAudioVideo => 'Âm thanh & video';

  @override
  String get playbackPlayMode => 'Chế độ phát';

  @override
  String get playbackInfoCopied => 'Đã sao chép thông tin phát';

  @override
  String get playbackInfoCopyFailed => 'Sao chép thất bại, vui lòng thử lại';

  @override
  String get playbackInfoNoSession => 'Hiện không có phiên phát';

  @override
  String get playbackInfoWaiting => 'Đang chờ thông tin phát…';

  @override
  String get playbackInfoSummaryLoaded =>
      'Làm mới khoảng mỗi giây · Thông số không có sẽ hiển thị —';

  @override
  String get playbackInfoSummaryEmpty => 'Chưa tải phương tiện nào';

  @override
  String get playbackInfoNotes =>
      'Tốc độ khung hình là giá trị ước tính của trình phát; tốc độ bộ nhớ đệm không phải tổng tốc độ mạng. Độ lệch âm hình là đồng hồ âm thanh trừ đồng hồ video, giá trị dương nghĩa là âm thanh đi trước. Số khung hình bị bỏ được đặt lại khi nguồn phương tiện được tạo lại.';

  @override
  String get playbackInfoTitle => 'Thông tin phát thời gian thực';

  @override
  String get playbackInfoCopyAll => 'Sao chép tất cả';

  @override
  String playbackInfoCopyRow(String label, String value) {
    return '$label: $value';
  }

  @override
  String get playbackInfoSectionPlayback => 'Trạng thái phát';

  @override
  String get playbackInfoBackend => 'Backend phát';

  @override
  String get playbackInfoStatus => 'Trạng thái';

  @override
  String get playbackInfoIntent => 'Ý định phát';

  @override
  String get playbackInfoMediaType => 'Loại phương tiện';

  @override
  String get playbackInfoCurrentQuality => 'Chất lượng hiện tại';

  @override
  String get playbackInfoPosition => 'Vị trí phát';

  @override
  String get playbackInfoDuration => 'Thời lượng';

  @override
  String get playbackInfoRate => 'Tốc độ phát';

  @override
  String get playbackInfoVolume => 'Âm lượng trình phát';

  @override
  String get playbackInfoBufferSeek => 'Đệm / Tua';

  @override
  String get playbackInfoSectionVideo => 'Video và đầu ra';

  @override
  String get playbackInfoVideoCodec => 'Codec video';

  @override
  String get playbackInfoHwDecoder => 'Bộ giải mã phần cứng đang dùng';

  @override
  String get playbackInfoSoftwareDecode => 'Giải mã phần mềm';

  @override
  String get playbackInfoDecodedSize => 'Kích thước giải mã';

  @override
  String get playbackInfoDisplaySize => 'Kích thước hiển thị';

  @override
  String get playbackInfoOutputSize => 'Kích thước đầu ra';

  @override
  String get playbackInfoSourceFps => 'Tốc độ khung hình nguồn';

  @override
  String get playbackInfoFilterFps => 'Tốc độ khung hình sau bộ lọc (ước tính)';

  @override
  String get playbackInfoVideoBitrateLive => 'Bitrate video (thực tế)';

  @override
  String get playbackInfoVideoBitrateNominal => 'Bitrate video (danh định)';

  @override
  String get playbackInfoPixelFormat => 'Định dạng điểm ảnh';

  @override
  String get playbackInfoHwPixelFormat =>
      'Định dạng điểm ảnh giải mã phần cứng';

  @override
  String get playbackInfoColorMatrix => 'Ma trận màu';

  @override
  String get playbackInfoColorLevels => 'Dải màu';

  @override
  String get playbackInfoColorPrimaries => 'Màu cơ bản';

  @override
  String get playbackInfoTransfer => 'Hàm truyền';

  @override
  String get playbackInfoVideoOutput => 'Đầu ra video';

  @override
  String get playbackInfoVideoDecodedOutput => 'Video đã giải mã / đã xuất';

  @override
  String get playbackInfoSectionAudio => 'Âm thanh';

  @override
  String get playbackInfoAudioCodec => 'Codec âm thanh';

  @override
  String get playbackInfoAudioBitrateLive => 'Bitrate âm thanh (thực tế)';

  @override
  String get playbackInfoAudioBitrateNominal => 'Bitrate âm thanh (danh định)';

  @override
  String get playbackInfoSampleRate => 'Tần số lấy mẫu';

  @override
  String get playbackInfoChannels => 'Số kênh';

  @override
  String get playbackInfoEqGain => 'Độ khuếch đại cân bằng';

  @override
  String get playbackInfoRequestedAudioOutput => 'Đầu ra âm thanh được yêu cầu';

  @override
  String get playbackInfoAudioOutput => 'Đầu ra âm thanh';

  @override
  String get playbackInfoOpenSlRequested => 'Chế độ OpenSL ES được yêu cầu';

  @override
  String get playbackInfoOpenSlActual => 'Chế độ OpenSL ES thực tế';

  @override
  String get playbackInfoNotApplicable => 'Không áp dụng';

  @override
  String get playbackInfoAudioProcessor => 'Bộ xử lý âm thanh';

  @override
  String get playbackInfoAudioDecoder => 'Bộ giải mã âm thanh';

  @override
  String get playbackInfoTrackFormat => 'Định dạng rãnh âm thanh';

  @override
  String get playbackInfoAudioOutputFormat => 'Định dạng đầu ra âm thanh';

  @override
  String get playbackInfoAudioTransport => 'Truyền âm thanh';

  @override
  String get playbackInfoAppleJoc => 'JOC do hệ thống Apple kết xuất';

  @override
  String get playbackInfoPassthrough => 'Chuyển tiếp luồng nén';

  @override
  String get playbackInfoAudioDecoded => 'Âm thanh đã giải mã';

  @override
  String get playbackInfoSectionCache => 'Bộ nhớ đệm và đồng bộ';

  @override
  String get playbackInfoBufferedTo => 'Đã đệm đến';

  @override
  String get playbackInfoBufferAhead => 'Đệm phía trước (từ vị trí phát)';

  @override
  String get playbackInfoCacheDuration => 'Thời lượng bộ nhớ đệm gốc';

  @override
  String get playbackInfoCacheSize => 'Dung lượng đệm phía trước';

  @override
  String get playbackInfoCacheSpeed => 'Tốc độ đọc bộ nhớ đệm';

  @override
  String get playbackInfoAvSync => 'Lệch âm hình (A−V)';

  @override
  String get playbackInfoAudioClock => 'Đồng hồ âm thanh';

  @override
  String get playbackInfoVideoClock => 'Đồng hồ video';

  @override
  String get playbackInfoFrameDrops => 'Khung hình bị bỏ khi xuất (tổng)';

  @override
  String get playbackInfoDecoderDrops => 'Khung hình bị bỏ khi giải mã (tổng)';

  @override
  String get playbackPhaseIdle => 'Nhàn rỗi';

  @override
  String get playbackPhaseOpening => 'Đang tải';

  @override
  String get playbackPhaseReady => 'Sẵn sàng';

  @override
  String get playbackPhasePlaying => 'Đang phát';

  @override
  String get playbackPhasePaused => 'Đã tạm dừng';

  @override
  String get playbackPhaseBuffering => 'Đang đệm';

  @override
  String get playbackPhaseEnded => 'Đã kết thúc';

  @override
  String get playbackPhaseFailed => 'Phát thất bại';

  @override
  String get playbackPhaseClosed => 'Đã đóng';

  @override
  String get playbackClose => 'Đóng';

  @override
  String get playbackOff => 'Tắt';

  @override
  String get playbackRestoreAuto => 'Khôi phục tự động';

  @override
  String get playbackQualityTitle => 'Chất lượng';

  @override
  String get playbackQualityDolbyVision => 'Dolby Vision';

  @override
  String playbackLabelAiTranslated(String label) {
    return '$label · Dịch AI';
  }

  @override
  String get playbackAudioLossless => 'Hi-Res / FLAC không nén';

  @override
  String get playbackAudioDolby => 'Âm thanh Dolby';

  @override
  String playbackAudioDefaultSuffix(String label) {
    return '$label (Mặc định)';
  }

  @override
  String get playbackModePause => 'Dừng khi phát xong';

  @override
  String get playbackModeContinuous => 'Phát liên tục';

  @override
  String get playbackModeListLoop => 'Lặp danh sách';

  @override
  String get playbackModeSingleLoop => 'Lặp một tập';

  @override
  String get playbackNormStandard => 'Tiêu chuẩn';

  @override
  String get playbackNormHighDynamic => 'Động cao';

  @override
  String get playbackLiveStreamAuto => 'Tự động (theo thứ tự API)';

  @override
  String get playbackLiveQualityNetwork => 'Theo mạng (mặc định)';

  @override
  String get playbackLiveQualitySmooth => 'Mượt';

  @override
  String get playbackLiveQualityHd => 'HD';

  @override
  String get playbackLiveQualityUhd => 'Siêu nét';

  @override
  String get playbackLiveQualityBluRay => 'Blu-ray';

  @override
  String get playbackLiveQualityOriginal => 'Gốc';

  @override
  String get playbackLiveQualityDolby => 'Dolby';

  @override
  String get playbackLiveLineMain => 'Đường chính';

  @override
  String playbackLiveLineBackup(int line) {
    return 'Đường dự phòng $line';
  }

  @override
  String get playbackSponsorAd => 'Quảng cáo tài trợ';

  @override
  String get playbackSponsorIntro => 'Đoạn mở đầu';

  @override
  String get playbackSponsorOutro => 'Đoạn kết';

  @override
  String get playbackSponsorSelfPromo => 'Tự quảng bá';

  @override
  String get playbackSponsorInteraction => 'Nhắc tương tác';

  @override
  String get playbackSponsorPreview => 'Xem trước';

  @override
  String get playbackFontInterface => 'Theo phông giao diện';

  @override
  String get playbackFontSystem => 'Mặc định hệ thống';

  @override
  String get playbackFontDouyin => 'Douyin Sans';

  @override
  String get playbackFontInstalled => 'Phông đã cài đặt';

  @override
  String get playbackSettingsSaveFailed =>
      'Không thể lưu cài đặt, vui lòng thử lại';

  @override
  String get playbackSettingsTitle => 'Cài đặt trình phát';

  @override
  String get playbackSettingsTabPlayback => 'Phát';

  @override
  String get playbackSettingsTabDanmaku => 'Danmaku';

  @override
  String get playbackSettingsTabSubtitle => 'Phụ đề';

  @override
  String get playbackSettingsTabSponsor => 'SponsorBlock';

  @override
  String get playbackSettingsAutoPlay => 'Tự động phát';

  @override
  String get playbackSettingsSkipOfficial =>
      'Tự động bỏ qua đoạn mở đầu / kết thúc chính thức';

  @override
  String get playbackSettingsSkipOfficialHint =>
      'Áp dụng cho anime, hoạt hình Trung Quốc và phim bộ. Khi SponsorBlock tự động bỏ qua đoạn mở đầu / kết thúc, khoảng chính thức được ưu tiên; nếu thiếu sẽ dùng dữ liệu cộng đồng.';

  @override
  String get playbackSettingsFeaturedLoop => 'Trang Nổi bật luôn lặp một tập.';

  @override
  String get playbackSettingsPinchShrink =>
      'Chụm hai ngón để thu nhỏ video (0,75–2 lần)';

  @override
  String get playbackSettingsFullscreenSwipe =>
      'Vuốt ở giữa để chuyển toàn màn hình';

  @override
  String get playbackSettingsGestureReverse => 'Đảo ngược cử chỉ toàn màn hình';

  @override
  String get playbackSettingsSwipeControls =>
      'Vuốt để chỉnh độ sáng và âm lượng (trái là độ sáng, phải là âm lượng)';

  @override
  String get playbackSettingsCollapsedProgress =>
      'Hiện thanh tiến trình phía dưới khi ẩn điều khiển';

  @override
  String get playbackSettingsResume =>
      'Ghi nhớ tiến trình phát (ưu tiên cục bộ, bổ sung từ đám mây)';

  @override
  String get playbackSettingsHighEnergy =>
      'Thanh tiến trình cao trào (ẩn khi có chương)';

  @override
  String get playbackSettingsDefaultQuality => 'Chất lượng video mặc định';

  @override
  String get playbackSettingsDefaultLiveQuality =>
      'Chất lượng trực tiếp mặc định';

  @override
  String get playbackSettingsLiveQualityHint =>
      'Áp dụng cho phòng trực tiếp mới mở; chế độ tự động để máy chủ chọn chất lượng, giới hạn quyền và nguồn phát vẫn áp dụng. Lựa chọn thủ công ở phòng hiện tại không thay đổi.';

  @override
  String get playbackSettingsLiveStream => 'Ưu tiên luồng trực tiếp';

  @override
  String get playbackSettingsAudioQuality => 'Chất lượng âm thanh ưu tiên';

  @override
  String get playbackSettingsDefaultRate => 'Tốc độ phát mặc định';

  @override
  String get playbackSettingsNormalization => 'Cân bằng âm lượng';

  @override
  String get playbackSettingsNormalizationHint =>
      'Áp dụng cho video thường và phim, có hiệu lực ngay khi chuyển. Tiêu chuẩn phù hợp xem hằng ngày; Động cao có âm lượng thấp hơn, phù hợp môi trường yên tĩnh; không có dữ liệu độ lớn hợp lệ thì giữ âm thanh gốc.';

  @override
  String get playbackSettingsDefaultVolume => 'Âm lượng mặc định';

  @override
  String get playbackSettingsDefaultsHint =>
      'Chất lượng mặc định, tự động phát và phát tiếp áp dụng cho nội dung theo yêu cầu mới mở. Vào phòng trực tiếp mới sẽ tự động phát. Tốc độ và âm lượng chỉnh ở trang phát được kế thừa cho các lần phát sau trong phiên chạy này, khởi động lại sẽ dùng giá trị mặc định. Nếu chưa chỉnh ở trang phát, thay đổi giá trị mặc định cũng áp dụng cho lần phát hiện tại.';

  @override
  String get playbackSettingsSubtitlesDefault => 'Bật phụ đề theo mặc định';

  @override
  String get playbackSettingsSubtitleFont => 'Phông phụ đề';

  @override
  String get playbackSettingsSubtitleSize => 'Cỡ chữ phụ đề';

  @override
  String get playbackSettingsBackgroundOpacity => 'Độ trong suốt nền';

  @override
  String get playbackSettingsBottomPadding => 'Khoảng cách phía dưới';

  @override
  String get playbackSettingsSubtitleHint =>
      'Tự động chọn phụ đề đầu tiên nếu có; có thể đổi ngôn ngữ hoặc tắt trên thanh điều khiển.';

  @override
  String get playbackSettingsSkipMode => 'Cách bỏ qua';

  @override
  String get playbackSettingsSkipManual => 'Nhắc và bỏ qua thủ công';

  @override
  String get playbackSettingsSkipAuto => 'Tự động bỏ qua';

  @override
  String get playbackSettingsSkipButtonPadding =>
      'Khoảng cách nút bỏ qua phía dưới';

  @override
  String get playbackSettingsSponsorHint =>
      'Khi bật, sẽ truy vấn bsbsb.top để lấy các đoạn cộng đồng của BV / CID hiện tại. Không gửi Cookie tài khoản, không báo cáo số lần bỏ qua và không gửi đoạn nào. Khi tua lại thủ công đoạn đã bỏ qua, sẽ không tự động bỏ qua lặp lại.';

  @override
  String get playbackApply => 'Áp dụng';

  @override
  String get playbackSaving => 'Đang lưu…';

  @override
  String get playbackRetry => 'Thử lại';

  @override
  String get playbackBack => 'Quay lại';

  @override
  String get playbackReload => 'Tải lại';

  @override
  String get playbackReloadLive => 'Tải lại luồng trực tiếp';

  @override
  String get playbackSpeed => 'Tốc độ phát';

  @override
  String get playbackVolume => 'Âm lượng';

  @override
  String playbackVolumePercent(int value) {
    return 'Âm lượng $value%';
  }

  @override
  String playbackBrightnessPercent(int value) {
    return 'Độ sáng $value%';
  }

  @override
  String get playbackBrightnessFailed => 'Không thể điều chỉnh độ sáng';

  @override
  String get playbackVolumeFailed => 'Không thể điều chỉnh âm lượng';

  @override
  String playbackSeconds(int seconds) {
    return '$seconds giây';
  }

  @override
  String playbackMinutes(int minutes) {
    return '$minutes phút';
  }

  @override
  String get playbackCustom => 'Tùy chỉnh';

  @override
  String get playbackFullscreen => 'Toàn màn hình';

  @override
  String get playbackExitFullscreen => 'Thoát toàn màn hình';

  @override
  String get playbackFullscreenPlayer => 'Trình phát toàn màn hình';

  @override
  String get playbackVideoPlayer => 'Trình phát video';

  @override
  String get playbackReturnExpandInfo =>
      'Quay lại trang phát và mở rộng thông tin';

  @override
  String get playbackReturnVideo => 'Quay lại video';

  @override
  String get playbackGoHome => 'Về trang chủ';

  @override
  String get playbackOpenDetails => 'Mở chi tiết video';

  @override
  String get playbackHideOverlays => 'Ẩn thông tin video và nút tương tác';

  @override
  String get playbackShowOverlays => 'Hiện thông tin video và nút tương tác';

  @override
  String get playbackLiveNow => 'Đang trực tiếp';

  @override
  String get playbackPlayerTitle => 'Trình phát';

  @override
  String get playbackRestorePicture => 'Đặt lại hình ảnh';

  @override
  String playbackRateHolding(String rate) {
    return 'Giữ tốc độ ${rate}x';
  }

  @override
  String playbackRateFixed(String rate) {
    return 'Khóa tốc độ ${rate}x';
  }

  @override
  String playbackRateCurrent(String rate) {
    return 'Tốc độ phát ${rate}x';
  }

  @override
  String get playbackErrorOptions => 'Tùy chọn khi lỗi phát';

  @override
  String playbackSkipSponsor(String label) {
    return 'Bỏ qua $label';
  }

  @override
  String get playbackSponsorMarked => 'đoạn được đánh dấu';

  @override
  String get playbackSubtitleLoading => 'Đang tải phụ đề…';

  @override
  String get playbackSubtitles => 'Phụ đề';

  @override
  String get playbackSubtitlesOff => 'Tắt phụ đề';

  @override
  String get playbackNoSubtitle => 'Không có phụ đề';

  @override
  String get playbackNoSubtitleAvailable => 'Không có phụ đề khả dụng';

  @override
  String get playbackSubtitleOffHint =>
      'Phụ đề đang tắt, có thể bật trong tùy chọn Nghe video';

  @override
  String playbackJumpTo(String time, String text) {
    return 'Chuyển đến $time, $text';
  }

  @override
  String get playbackDanmakuOff => 'Tắt Danmaku';

  @override
  String get playbackDanmakuOn => 'Bật Danmaku';

  @override
  String get playbackSendDanmaku => 'Gửi Danmaku';

  @override
  String get playbackCloseSendWindow => 'Đóng cửa sổ gửi';

  @override
  String get playbackCollapseDanmakuInput => 'Thu gọn ô nhập Danmaku';

  @override
  String get playbackAudioQuality => 'Chất lượng âm thanh';

  @override
  String get playbackVideoQuality => 'Chất lượng video';

  @override
  String get playbackVoiceTranslation => 'Dịch giọng nói';

  @override
  String get playbackVoiceOriginal => 'Âm thanh gốc';

  @override
  String get playbackMoreOptions => 'Thêm tùy chọn phát';

  @override
  String get playbackCloseMoreOptions => 'Đóng thêm tùy chọn phát';

  @override
  String playbackMoreQuality(String label) {
    return 'Chất lượng $label';
  }

  @override
  String get playbackMoreQualityAuto => 'Chất lượng Tự động';

  @override
  String playbackMoreAudioQuality(String label) {
    return 'Âm thanh $label';
  }

  @override
  String playbackMoreLiveLine(String label) {
    return 'Đường truyền trực tiếp $label';
  }

  @override
  String playbackMoreVoice(String label) {
    return 'Giọng nói $label';
  }

  @override
  String get playbackLiveLines => 'Đường truyền trực tiếp';

  @override
  String get playbackSleepTimer => 'Hẹn giờ tắt';

  @override
  String get playbackPreviousPart => 'Phần trước';

  @override
  String get playbackPreviousEpisode => 'Tập trước';

  @override
  String get playbackNextEpisode => 'Tập tiếp theo';

  @override
  String get playbackConfigPlayback => 'Cấu hình phát';

  @override
  String get playbackConfigDanmaku => 'Cấu hình Danmaku';

  @override
  String get playbackConfigSubtitle => 'Kiểu phụ đề';

  @override
  String get playbackBackward10 => 'Lùi 10 giây';

  @override
  String get playbackForward10 => 'Tiến 10 giây';

  @override
  String get playbackListenOptions => 'Tùy chọn Nghe video';

  @override
  String get playbackAudioSwitching => 'Đang chuyển âm thanh…';

  @override
  String get playbackAudioBuffering => 'Đang đệm âm thanh…';

  @override
  String get playbackAudioListening => 'Đang nghe · chỉ tải âm thanh';

  @override
  String get playbackAudioPaused => 'Đã tạm dừng · chỉ tải âm thanh';

  @override
  String playbackViewersWatching(String viewers) {
    return '$viewers người đang xem';
  }

  @override
  String get playbackPin => 'Ghim lên trên';

  @override
  String get playbackUnpin => 'Bỏ ghim';

  @override
  String get playbackMiniPlayer => 'Cửa sổ nhỏ';

  @override
  String get playbackRestorePlayer => 'Khôi phục trang phát';

  @override
  String get playbackCloseMini => 'Đóng cửa sổ nhỏ';

  @override
  String get playbackResizeMini => 'Đổi kích thước cửa sổ nhỏ';

  @override
  String get playbackExitListenFirst =>
      'Hãy thoát chế độ Nghe video trước khi mở cửa sổ nhỏ';

  @override
  String get playbackPipDenied =>
      'Hệ thống không cho phép vào chế độ hình trong hình, hãy kiểm tra quyền cửa sổ nhỏ của ứng dụng';

  @override
  String playbackMiniOpenFailed(String error) {
    return 'Không thể mở cửa sổ nhỏ: $error';
  }

  @override
  String playbackMiniRestoreFailed(String error) {
    return 'Khôi phục cửa sổ thất bại: $error';
  }

  @override
  String get playbackChapters => 'Chương video';

  @override
  String get playbackPreviewLoading => 'Đang tải bản xem trước…';

  @override
  String get playbackRecovering => 'Đang khôi phục phát…';

  @override
  String get playbackPreparing => 'Đang chuẩn bị âm thanh và video…';

  @override
  String get playbackBuffering => 'Đang đệm…';

  @override
  String get playbackLiveQualityAndLine =>
      'Chất lượng và đường truyền trực tiếp';

  @override
  String get playbackLiveStreamAndLine => 'Luồng và đường truyền trực tiếp';

  @override
  String get playbackLiveContentChanged =>
      'Nội dung phát đã thay đổi, vui lòng đóng và chọn lại';

  @override
  String get playbackLivePreferenceSaveFailed =>
      'Lưu tùy chọn thất bại, vui lòng thử lại';

  @override
  String playbackLiveCurrent(String quality, String stream) {
    return 'Hiện tại $quality · $stream';
  }

  @override
  String get playbackLiveStream => 'Luồng trực tiếp';

  @override
  String get playbackLiveStreamHint =>
      'H.264 có độ tương thích tốt hơn; HEVC / AV1 có thể tiết kiệm băng thông, hiệu quả giải mã thực tế phụ thuộc vào thiết bị.';

  @override
  String get playbackLiveCdn => 'Đường truyền CDN';

  @override
  String get playbackLiveRemember => 'Ghi nhớ tùy chọn luồng trực tiếp';

  @override
  String get playbackLiveRememberHint =>
      'Phòng mới ưu tiên dùng tổ hợp đã chọn; nếu thiếu sẽ tự động chuyển sang tổ hợp khác';

  @override
  String playbackLiveSaved(String label) {
    return 'Đã lưu: $label';
  }

  @override
  String get playbackLiveRememberNote =>
      'Chỉ lưu giao thức, định dạng và bộ mã hóa. Chất lượng theo cài đặt mặc định riêng, đường truyền CDN do từng phòng cung cấp theo thời gian thực.';

  @override
  String playbackSleepTimerTooltipActive(String time) {
    return 'Hẹn giờ tắt: tạm dừng sau $time';
  }

  @override
  String playbackSleepTimerPausesAfter(String time) {
    return 'Tạm dừng sau $time';
  }

  @override
  String get playbackSleepTimerEndedTooltip =>
      'Hẹn giờ đã kết thúc, đã tạm dừng phát';

  @override
  String get playbackSleepTimerEndedPaused =>
      'Hẹn giờ đã kết thúc, đã tạm dừng phát.';

  @override
  String get playbackSleepTimerActiveHint =>
      'Đã bật hẹn giờ, cài lại sẽ tính giờ từ bây giờ.';

  @override
  String get playbackSleepTimerIdleHint => 'Tạm dừng phát khi hết giờ.';

  @override
  String get playbackSleepTimerInvalid => 'Nhập từ 1–1440 phút';

  @override
  String get playbackSleepTimerDuration => 'Thời lượng (phút)';

  @override
  String get playbackSleepTimerNote =>
      'Bộ hẹn giờ dùng chung cho lần phát này, tiếp tục đếm khi phát liên tục, tạm dừng và đệm, được giữ lại khi chuyển video hoặc Nghe video. Sẽ hủy khi đóng tất cả trang phát hoặc thoát ứng dụng.';

  @override
  String get playbackSleepTimerCancel => 'Hủy hẹn giờ';

  @override
  String get playbackSleepTimerStart => 'Bắt đầu tính giờ';

  @override
  String get playbackCast => 'Truyền màn hình';

  @override
  String get playbackCastUnsupported =>
      'Nội dung hiện tại chưa hỗ trợ truyền màn hình';

  @override
  String get playbackCastResearch => 'Tìm lại';

  @override
  String get playbackCastHint =>
      'Hãy kết nối TV và thiết bị này vào cùng một mạng nội bộ, rồi bật tính năng truyền DLNA trên TV.';

  @override
  String get playbackCastTvDanmaku => 'Danmaku trên TV (thử nghiệm)';

  @override
  String get playbackCastTvDanmakuHint =>
      'TV tự lấy video, Danmaku và quản lý phát liên tục; sau khi chuyển đổi cần truyền lại.';

  @override
  String get playbackCastReconnect => 'Truyền lại theo cài đặt hiện tại';

  @override
  String get playbackCastPaused => 'Đã tạm dừng truyền';

  @override
  String get playbackCastCasting => 'Đang truyền màn hình';

  @override
  String get playbackCastResume => 'Tiếp tục';

  @override
  String get playbackCastStop => 'Dừng truyền';

  @override
  String get playbackCastSearching => 'Đang tìm thiết bị…';

  @override
  String get playbackCastAvailable => 'Thiết bị khả dụng';

  @override
  String get playbackCastLooking => 'Đang tìm TV hoặc trình phát gần đó';

  @override
  String get playbackCastNoDevice =>
      'Không tìm thấy thiết bị, hãy kiểm tra công tắc truyền màn hình của TV rồi tìm lại';

  @override
  String get playbackCastFooter =>
      'Mặc định dùng chế độ phát tương thích. Sau khi kết nối, thiết bị này sẽ tạm dừng; đóng bảng này TV vẫn tiếp tục phát và có thể điều khiển bằng điều khiển từ xa của TV.';

  @override
  String get playbackCastContentChanged =>
      'Nội dung phát hoặc tài khoản đã thay đổi, vui lòng đóng và mở lại phần truyền màn hình';

  @override
  String get playbackCastSearchFailed =>
      'Tìm thiết bị thất bại, vui lòng kiểm tra mạng rồi thử lại';

  @override
  String get playbackCastDanmakuUnconfirmed =>
      'Đã bắt đầu truyền, nhưng chưa xác nhận cài đặt Danmaku trên TV, hãy dùng điều khiển từ xa của TV để điều chỉnh';

  @override
  String get playbackCastControlFailed =>
      'Thao tác truyền thất bại, hãy kiểm tra trạng thái phát trên TV rồi thử lại';

  @override
  String get playbackHoldUnpinned => 'Đã mở khóa tốc độ';

  @override
  String get playbackHoldSwipeUnpin => 'Vuốt lên để mở khóa';

  @override
  String get playbackHoldRestored => 'Đã khôi phục 1.0x';

  @override
  String get playbackHoldSwipeRestore => 'Vuốt lên để khôi phục 1.0x';

  @override
  String get playbackHoldPinned => 'Đã khóa tốc độ';

  @override
  String get playbackHoldSwipePin => 'Vuốt lên để khóa tốc độ';

  @override
  String get playbackInfoSourceOffline => 'Ngoại tuyến cục bộ';

  @override
  String get playbackInfoSourceDash => 'DASH tách riêng âm thanh và video';

  @override
  String get playbackInfoSourceProgressive => 'Phương tiện tải liên tục';

  @override
  String get playbackInfoSourceHls => 'Trực tiếp HLS';

  @override
  String get playbackInfoSourceFlv => 'Trực tiếp FLV';

  @override
  String get playbackCloudReportFailed =>
      'Báo cáo tiến trình lên đám mây thất bại, tiến trình cục bộ vẫn được lưu';

  @override
  String get playbackErrLocalPlayback =>
      'Phát video cục bộ thất bại, tệp có thể không giải mã được hoặc không truy cập được';

  @override
  String get playbackErrLiveInterrupted =>
      'Kết nối trực tiếp liên tục bị ngắt, hãy tải lại hoặc đổi đường truyền.';

  @override
  String get playbackErrLiveStatusUnknown =>
      'Không thể xác nhận trạng thái trực tiếp, vui lòng tải lại.';

  @override
  String get playbackErrMediaInterrupted =>
      'Việc tải âm thanh và video bị gián đoạn, hãy tải lại hoặc đổi đường truyền.';

  @override
  String get playbackErrOfflineDolbyVision =>
      'Thiết bị này không thể hiển thị đúng định dạng Dolby Vision của video ngoại tuyến này';

  @override
  String get playbackErrVideoFormat =>
      'Thiết bị này không thể hiển thị đúng định dạng video này và không có luồng tương thích';

  @override
  String get playbackErrLocalCannotPlay =>
      'Không thể phát video cục bộ, tệp có thể không giải mã được hoặc không truy cập được';

  @override
  String get playbackErrLocalCannotOpen =>
      'Không thể mở video cục bộ, hãy kiểm tra tệp tồn tại và định dạng được hỗ trợ';

  @override
  String get playbackErrPrepareFailed =>
      'Chuẩn bị phát thất bại, vui lòng kiểm tra mạng rồi thử lại';

  @override
  String get playbackMsgAudioFallback =>
      'Chất lượng âm thanh đã chọn hiện không khả dụng, đã dùng rãnh âm thanh khả dụng';

  @override
  String get playbackMsgLiveStreamFallback =>
      'Phòng hiện tại không cung cấp luồng trực tiếp ưu tiên, đã dùng tổ hợp khả dụng';

  @override
  String playbackMsgQualityFallback(String quality) {
    return 'Chất lượng này hiện không khả dụng, đã chuyển sang $quality';
  }

  @override
  String playbackMsgLineFallback(String line) {
    return 'Đường truyền trực tiếp đã chọn không khả dụng, đã chuyển sang $line';
  }

  @override
  String get playbackMsgCompatibleStream =>
      'Thiết bị này không thể hiển thị đúng định dạng video đã chọn, đã dùng luồng video tương thích';

  @override
  String get playbackMsgLocalProgressFailed =>
      'Lưu tiến trình cục bộ thất bại, vẫn có thể tiếp tục phát';

  @override
  String get playbackMsgCloudReadFailed =>
      'Đọc tiến trình từ đám mây thất bại, lần này phát từ đầu';

  @override
  String get playbackMsgCloudSeekFailed =>
      'Định vị phát tiếp từ đám mây thất bại, tiếp tục phát hiện tại';

  @override
  String get playbackMsgNoSponsorSegments =>
      'Video hiện tại không có đoạn nào để bỏ qua';

  @override
  String get playbackMsgSponsorUnavailable =>
      'SponsorBlock tạm thời không khả dụng, không ảnh hưởng đến việc phát video';

  @override
  String playbackMsgSkipped(String label) {
    return 'Đã bỏ qua $label';
  }

  @override
  String get playbackMsgSkipFailed =>
      'Bỏ qua thất bại, bạn có thể tự điều chỉnh tiến trình';

  @override
  String get playbackMsgDanmakuUnavailable =>
      'Danmaku tạm thời không khả dụng, không ảnh hưởng đến việc phát video';

  @override
  String get playbackMsgThumbnailUnavailable =>
      'Ảnh thu nhỏ tạm thời không khả dụng';

  @override
  String get playbackMsgSubtitleEmpty =>
      'Phụ đề này không có nội dung để hiển thị';

  @override
  String get playbackMsgSubtitleFailed =>
      'Tải phụ đề thất bại, hãy chọn lại để thử lại';

  @override
  String get playbackFailRequestCancelled => 'Yêu cầu đã bị hủy';

  @override
  String get playbackFailLoginRequired => 'Vui lòng đăng nhập trước';

  @override
  String get playbackFailPreloadCancelled => 'Đã hủy tải trước';

  @override
  String get playbackFailAdjacentMediaExpired =>
      'Địa chỉ phương tiện liền kề đã hết hiệu lực';

  @override
  String get playbackFailVoiceUnavailable =>
      'Giọng nói đã chọn hiện không khả dụng, hãy chuyển về âm thanh gốc';

  @override
  String get playbackFailOfflineNotConfigured =>
      'Dịch vụ phát ngoại tuyến chưa được cấu hình';

  @override
  String get playbackFailNotLive => 'Người phát hiện chưa trực tiếp';

  @override
  String get playbackFailNoLiveStream =>
      'Không tìm thấy luồng trực tiếp khả dụng';

  @override
  String get playbackFailNoCastLiveStream =>
      'Không tìm thấy luồng trực tiếp H.264 có thể truyền';

  @override
  String get playbackFailCastMissingId =>
      'Nội dung hiện tại thiếu mã định danh video cần để truyền màn hình';

  @override
  String get playbackFailCastNoFullMedia =>
      'Nội dung hiện tại không có địa chỉ âm thanh và video đầy đủ để truyền, hãy thử video khác';

  @override
  String get playbackFailCastNoBiliInfo =>
      'Nội dung hiện tại thiếu thông tin truyền màn hình Bilibili hợp lệ';

  @override
  String get playbackFailNoPreviewTrack =>
      'Không tìm thấy rãnh video xem trước khả dụng';

  @override
  String get playbackFailNoMediaTracks =>
      'Không tìm thấy rãnh video và âm thanh khả dụng';

  @override
  String get playbackFailSourceNoVoice =>
      'Nguồn phát hiện tại không hỗ trợ chọn giọng nói';

  @override
  String get playbackFailSourceSwitched => 'Đã chuyển nguồn phát';

  @override
  String get playbackFailOfflineIncomplete =>
      'Âm thanh và video ngoại tuyến không đầy đủ, vui lòng tải xuống lại';

  @override
  String get playbackFailOfflineIndexInvalid =>
      'Chỉ mục tệp ngoại tuyến không hợp lệ';

  @override
  String get playbackFailOfflineMergedIndexInvalid =>
      'Chỉ mục tệp ngoại tuyến đã gộp không hợp lệ';

  @override
  String get playbackFailOfflineSubtitleIndexInvalid =>
      'Chỉ mục phụ đề ngoại tuyến không hợp lệ';

  @override
  String get playbackFailOfflineFileCorrupt =>
      'Tệp phụ đề hoặc Danmaku ngoại tuyến bị hỏng';

  @override
  String get playbackFailOfflineReadFailed =>
      'Không thể đọc phụ đề hoặc Danmaku ngoại tuyến';

  @override
  String get playbackFailDlnaSearch =>
      'Không thể tìm thiết bị truyền màn hình, hãy kiểm tra quyền mạng nội bộ và kết nối mạng';

  @override
  String get playbackFailDlnaInterfaces =>
      'Không thể đọc giao diện mạng nội bộ, hãy kiểm tra kết nối mạng';

  @override
  String get playbackFailDlnaNoTvDanmaku =>
      'Thiết bị truyền không hỗ trợ chế độ Danmaku trên TV';

  @override
  String get playbackFailDlnaNoMediaUri =>
      'Không tìm thấy địa chỉ phương tiện có thể truyền';

  @override
  String get playbackFailDlnaNoDanmakuControl =>
      'Thiết bị truyền không hỗ trợ điều khiển Danmaku';

  @override
  String get playbackFailDlnaConnect =>
      'Không thể kết nối thiết bị truyền, hãy tìm lại rồi thử lại';

  @override
  String get playbackFailDlnaProtocol =>
      'Giao thức của thiết bị truyền không được hỗ trợ';

  @override
  String get playbackFailDlnaRejected =>
      'Thiết bị không chấp nhận thao tác truyền, hãy kiểm tra trạng thái phát trên TV rồi thử lại';

  @override
  String get playbackFailDlnaUnrecognized =>
      'Thiết bị truyền trả về dữ liệu không nhận dạng được';

  @override
  String get playbackFailDlnaBadAddress =>
      'Địa chỉ thiết bị truyền không hợp lệ';

  @override
  String get playbackFailDlnaTooLarge => 'Phản hồi của thiết bị truyền quá lớn';

  @override
  String get playbackFailDlnaRefused =>
      'Thiết bị truyền từ chối thao tác, hãy kiểm tra trạng thái thiết bị rồi thử lại';

  @override
  String get playbackFailDlnaTimeout =>
      'Thiết bị truyền phản hồi quá thời gian, hãy kiểm tra trạng thái phát trên TV rồi thử lại';

  @override
  String get playbackFailDlnaUnreachable =>
      'Không thể kết nối thiết bị truyền, hãy xác nhận thiết bị cùng mạng nội bộ với máy này';

  @override
  String get playbackFailDlnaCancelled => 'Đã hủy thao tác truyền';

  @override
  String get playbackFailCloudReport =>
      'Báo cáo tiến trình lên đám mây thất bại';

  @override
  String get playbackFailPreviewClosing =>
      'Bản xem trước video vẫn đang đóng, vui lòng thử lại sau';

  @override
  String get playbackFailPreviewRelease =>
      'Không thể giải phóng bản xem trước video, hãy khởi động lại ứng dụng rồi thử lại';

  @override
  String get playbackFailDolbyAfterSwitch =>
      'Âm thanh Dolby được mở sau khi chuyển';

  @override
  String get playbackFailNoSeparateAudio =>
      'Nội dung hiện tại không có rãnh âm thanh riêng, hãy quay lại phát video';

  @override
  String get playbackFailNoVideoUrl => 'Không lấy được địa chỉ phát video';

  @override
  String get playbackFailNoAudioTrack =>
      'Không lấy được rãnh âm thanh theo yêu cầu';

  @override
  String get playbackFailContentServiceMissing =>
      'Dịch vụ phát nội dung chưa được cấu hình';

  @override
  String get playbackFailMissingContent => 'Thiếu nội dung phát';

  @override
  String get playbackFailOpenTimeout => 'Hết thời gian mở phương tiện';

  @override
  String get settingsActionSave => 'Lưu';

  @override
  String get settingsActionClose => 'Đóng';

  @override
  String get settingsActionDone => 'Xong';

  @override
  String get settingsActionRestoreDefault => 'Khôi phục mặc định';

  @override
  String get settingsSaving => 'Đang lưu…';

  @override
  String get settingsAppIconTitle => 'Biểu tượng ứng dụng';

  @override
  String get settingsAppIconSwitchFailed =>
      'Không thể đổi biểu tượng ứng dụng. Vui lòng thử lại.';

  @override
  String get settingsAppIconBiliSail => 'BiliSail';

  @override
  String get settingsAppIconBilibili => 'TV nhỏ màu hồng';

  @override
  String get settingsAppIconLauncherHint =>
      'Đổi biểu tượng trên màn hình chính. Hệ thống có thể hiển thị thông báo và màn hình chính có thể mất một lúc để làm mới.';

  @override
  String get settingsAppIconWindowsHint =>
      'Đổi biểu tượng cửa sổ. Bản cài EXE/MSI cũng cập nhật biểu tượng trên thanh tác vụ đang chạy và các mục Start hiện có. Với MSIX, biểu tượng thanh tác vụ do hệ thống quyết định; Start và biểu tượng đã ghim giữ nguyên. Các lối tắt khác không đổi.';

  @override
  String get settingsAppIconWindowHint =>
      'Đổi biểu tượng cửa sổ đang chạy; biểu tượng thanh tác vụ do hệ thống quyết định. Trình cài đặt, lối tắt hiện có và biểu tượng đã ghim giữ nguyên.';

  @override
  String get settingsAppIconDockHint =>
      'Đổi biểu tượng Dock đang chạy và được áp dụng lại sau khi khởi động lại. Biểu tượng Finder và Launchpad giữ nguyên.';

  @override
  String get settingsAppIconRestoreFailed =>
      'Lần trước không khôi phục được biểu tượng. Vui lòng chọn lại biểu tượng.';

  @override
  String get settingsLogExportedTitle => 'Đã xuất nhật ký';

  @override
  String settingsLogExportedPath(String path) {
    return 'Đã lưu tệp nén tại:\n$path';
  }

  @override
  String get settingsLogLocationCopied => 'Đã sao chép vị trí';

  @override
  String get settingsLogCopyLocation => 'Sao chép vị trí';

  @override
  String get settingsLogExporting => 'Đang xuất…';

  @override
  String get settingsLogExport => 'Xuất nhật ký';

  @override
  String get settingsLogExportFailedRetry =>
      'Không thể xuất nhật ký. Vui lòng thử lại sau.';

  @override
  String get settingsLogExportFailedLocation =>
      'Không thể xuất nhật ký. Hãy kiểm tra vị trí lưu hoặc quyền lưu trữ rồi thử lại.';

  @override
  String get settingsLogExportFailedSpace =>
      'Không thể xuất nhật ký. Hãy kiểm tra dung lượng lưu trữ và quyền thư mục rồi thử lại.';

  @override
  String get settingsCdnTileTitle => 'CDN video';

  @override
  String settingsCdnTileCurrent(String name) {
    return 'Hiện tại: $name · Chạm để chọn và đo tốc độ';
  }

  @override
  String get settingsCdnDialogTitle => 'Tuyến CDN và đo tốc độ';

  @override
  String get settingsCdnDialogHint =>
      'Đo tốc độ tự động bắt đầu và tốn một ít dữ liệu. Mỗi địa chỉ đọc tối đa 1 MiB và kết quả chỉ mang tính tham khảo. Lựa chọn có hiệu lực ở lần tải nguồn phát tiếp theo.';

  @override
  String settingsCdnTestingProgress(int completed, int total) {
    return 'Đang đo $completed/$total';
  }

  @override
  String get settingsCdnWaiting => 'Đang chờ đo';

  @override
  String get settingsCdnStopTest => 'Dừng đo';

  @override
  String get settingsCdnRetest => 'Đo lại';

  @override
  String get settingsCdnStopped => 'Đã dừng';

  @override
  String get settingsCdnTestStopped => 'Đã dừng đo tốc độ';

  @override
  String get settingsCdnFetchingSample => 'Đang lấy video đo thử…';

  @override
  String get settingsCdnUnsupportedRoute => 'Video này không hỗ trợ tuyến này';

  @override
  String get settingsCdnTesting => 'Đang đo…';

  @override
  String get settingsCdnDone => 'Đã đo xong';

  @override
  String get settingsCdnAccountChanged =>
      'Tài khoản đã thay đổi. Vui lòng đo lại.';

  @override
  String get settingsCdnFailed => 'Đo tốc độ thất bại. Vui lòng thử lại.';

  @override
  String get settingsCdnNotTested => 'Chưa đo';

  @override
  String get settingsCdnSampleFailed =>
      'Không thể lấy video đo thử. Vui lòng thử lại.';

  @override
  String get settingsCdnCancelled => 'Đã hủy đo tốc độ';

  @override
  String get settingsCdnUnsupportedUrl => 'Không hỗ trợ địa chỉ đo này';

  @override
  String settingsCdnHttpUnavailable(int status) {
    return 'Không khả dụng (HTTP $status)';
  }

  @override
  String get settingsCdnNoVideoDataRoute =>
      'Tuyến này không trả về dữ liệu video';

  @override
  String get settingsCdnInvalidSegment =>
      'Phản hồi đoạn đo tốc độ không hợp lệ';

  @override
  String get settingsCdnNoVideoData => 'Không nhận được dữ liệu video';

  @override
  String get settingsCdnRedirectFailed => 'Chuyển hướng đo tốc độ thất bại';

  @override
  String get settingsCdnTimeout => 'Hết thời gian kết nối';

  @override
  String get settingsCdnConnectFailed => 'Kết nối thất bại';

  @override
  String get settingsCdnAutomatic => 'Tự động (mặc định)';

  @override
  String get settingsCdnPreferRegular => 'Ưu tiên CDN thông thường';

  @override
  String get settingsCdnPreferTencent => 'Ưu tiên Tencent Cloud';

  @override
  String get settingsCdnPreferHuawei => 'Ưu tiên Huawei Cloud';

  @override
  String get settingsCdnPreferAlibaba => 'Ưu tiên Alibaba Cloud';

  @override
  String get settingsCdnPreferBaidu => 'Ưu tiên Baidu Cloud';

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
    return '$node (Nước ngoài)';
  }

  @override
  String settingsCdnNodeAlibabaOverseas(String node) {
    return '$node (Alibaba Cloud nước ngoài)';
  }

  @override
  String settingsCdnNodeTencentOverseas(String node) {
    return '$node (Tencent Cloud nước ngoài)';
  }

  @override
  String settingsCdnNodeHuaweiOverseas(String node) {
    return '$node (Huawei Cloud nước ngoài)';
  }

  @override
  String settingsCdnNodeBilibiliOverseas(String node) {
    return '$node (Bilibili nước ngoài)';
  }

  @override
  String get settingsPlaybackCacheTitle => 'Dung lượng bộ nhớ đệm phát';

  @override
  String settingsPlaybackCacheSummary(
    int videoForward,
    int videoBackward,
    int liveForward,
  ) {
    return 'Video phía trước $videoForward MiB · phía sau $videoBackward MiB\nTrực tiếp phía trước $liveForward MiB';
  }

  @override
  String get settingsPlaybackCacheVideoForward => 'Bộ đệm video phía trước';

  @override
  String get settingsPlaybackCacheVideoBackward => 'Bộ đệm video phía sau';

  @override
  String get settingsPlaybackCacheLiveForward => 'Bộ đệm trực tiếp phía trước';

  @override
  String settingsPlaybackCacheRange(int min, int max) {
    return 'Nhập số nguyên từ $min đến $max';
  }

  @override
  String get settingsPlaybackModePause => 'Tạm dừng khi kết thúc';

  @override
  String get settingsPlaybackModeContinuous => 'Phát liên tục';

  @override
  String get settingsPlaybackModeListLoop => 'Lặp danh sách';

  @override
  String get settingsPlaybackModeSingleLoop => 'Lặp một tập';

  @override
  String get settingsAudioLossless => 'Hi-Res / FLAC không mất dữ liệu';

  @override
  String get settingsAudioDolby => 'Âm thanh Dolby';

  @override
  String settingsAudioDefaultLabel(String label) {
    return '$label (mặc định)';
  }

  @override
  String get settingsLiveStreamAutomatic => 'Tự động (theo thứ tự của API)';

  @override
  String get settingsDolbyVision => 'Dolby Vision';

  @override
  String get settingsDolby => 'Dolby';

  @override
  String get settingsLiveQualityNetwork => 'Theo mạng (mặc định)';

  @override
  String get settingsLiveQualityAuto => 'Tự động';

  @override
  String get settingsLiveQualitySmooth => 'Mượt';

  @override
  String get settingsLiveQualityHd => 'HD';

  @override
  String get settingsLiveQualityUhd => 'Siêu nét';

  @override
  String get settingsLiveQualityBluRay => 'Blu-ray';

  @override
  String get settingsLiveQualityOriginal => 'Gốc';

  @override
  String get settingsAudioDriverHintAuto =>
      'Lần lượt thử OpenSL ES, AAudio và AudioTrack.';

  @override
  String get settingsAudioDriverHintOpenSl =>
      'Luôn dùng OpenSL ES; có thể chỉnh chế độ hiệu năng bên dưới.';

  @override
  String get settingsAudioDriverHintAAudio =>
      'Luôn dùng đầu ra AAudio gốc của Android.';

  @override
  String get settingsAudioDriverHintAudioTrack =>
      'Luôn dùng đầu ra AudioTrack của hệ thống.';

  @override
  String get settingsAudioModeHintLatency =>
      'Ưu tiên độ trễ thấp; hiệu ứng âm thanh hệ thống có thể bị hạn chế.';

  @override
  String get settingsAudioModeHintNone =>
      'Cho phép hiệu ứng âm thanh của thiết bị; hãy thử nếu loa ngoài thiếu âm trầm.';

  @override
  String get settingsAudioModeHintLatencyEffects =>
      'Cân bằng độ trễ thấp và hiệu ứng âm thanh hệ thống, tùy thiết bị hỗ trợ.';

  @override
  String get settingsAudioModeHintPowerSaving =>
      'Ưu tiên tiết kiệm pin và cho phép hiệu ứng âm thanh hệ thống.';

  @override
  String get settingsAudioModeHintInactive =>
      'Chỉ có hiệu lực khi thực sự dùng OpenSL ES.';

  @override
  String get settingsShortcutActionPlayPause => 'Phát / Tạm dừng';

  @override
  String get settingsShortcutActionFullscreen => 'Bật/tắt toàn màn hình';

  @override
  String get settingsShortcutActionExitFullscreen => 'Thoát toàn màn hình';

  @override
  String get settingsShortcutActionFullWindow =>
      'Thu gọn / Mở rộng thông tin video';

  @override
  String get settingsShortcutActionSeekBack => 'Tua lùi';

  @override
  String get settingsShortcutActionSeekForward =>
      'Tua tới (giữ để tăng tốc tạm thời)';

  @override
  String get settingsShortcutActionSeekLarge => 'Tua tới 90 giây';

  @override
  String get settingsShortcutActionVolumeUp => 'Tăng âm lượng';

  @override
  String get settingsShortcutActionVolumeDown => 'Giảm âm lượng';

  @override
  String get settingsShortcutActionVolumeUpTen => 'Tăng âm lượng 10%';

  @override
  String get settingsShortcutActionVolumeDownTen => 'Giảm âm lượng 10%';

  @override
  String get settingsShortcutActionMute => 'Tắt tiếng / Bật tiếng';

  @override
  String get settingsShortcutActionDanmaku => 'Hiện / Ẩn Danmaku';

  @override
  String get settingsShortcutActionComposeDanmaku => 'Nhập / Gửi Danmaku';

  @override
  String get settingsShortcutActionSubtitles => 'Bật / Tắt phụ đề';

  @override
  String get settingsShortcutActionSlower => 'Giảm tốc độ phát';

  @override
  String get settingsShortcutActionFaster => 'Tăng tốc độ phát';

  @override
  String get settingsShortcutActionToggleRate => 'Chuyển tốc độ 1x / 2x';

  @override
  String get settingsShortcutActionNormalRate => 'Đặt tốc độ 1x';

  @override
  String get settingsShortcutActionDoubleRate => 'Đặt tốc độ 2x';

  @override
  String get settingsShortcutActionPreviousPart => 'Phần trước';

  @override
  String get settingsShortcutActionNextPart => 'Phần tiếp theo';

  @override
  String get settingsShortcutActionLikeVideo => 'Thích / Bỏ thích video';

  @override
  String get settingsShortcutActionCoinVideo => 'Tặng xu cho video';

  @override
  String get settingsShortcutActionFavoriteVideo => 'Yêu thích video';

  @override
  String get settingsShortcutActionShareVideo =>
      'Chia sẻ video (sao chép liên kết)';

  @override
  String get settingsShortcutActionToggleVideoDescription =>
      'Mở rộng / Thu gọn mô tả video';

  @override
  String get settingsShortcutActionToggleVideoComments =>
      'Mở / Đóng bình luận video';

  @override
  String get settingsShortcutActionPreviousPlayback =>
      'Mục trước trong lịch sử phát';

  @override
  String get settingsShortcutActionNextPlayback => 'Mục sau trong lịch sử phát';

  @override
  String get settingsShortcutActionReturnToBrowser =>
      'Quay lại giao diện duyệt từ trình phát';

  @override
  String get settingsShortcutActionSwitchPlaybackWindow =>
      'Chuyển giữa cửa sổ duyệt và cửa sổ phát';

  @override
  String get settingsShortcutActionToggleMaximized =>
      'Phóng to / Khôi phục cửa sổ';

  @override
  String get settingsShortcutActionToggleMiniPlayer =>
      'Vào / Thoát trình phát mini';

  @override
  String get settingsShortcutActionToggleSidebar =>
      'Thu gọn / Mở rộng thanh bên';

  @override
  String get settingsShortcutActionBossKey => 'Phím sếp';

  @override
  String get settingsShortcutActionNewTab => 'Thẻ duyệt mới';

  @override
  String get settingsShortcutActionCloseTab => 'Đóng thẻ hiện tại';

  @override
  String get settingsShortcutActionNextTab => 'Chuyển sang thẻ tiếp theo';

  @override
  String get settingsShortcutActionPreviousTab => 'Chuyển sang thẻ trước';

  @override
  String get settingsShortcutActionRefresh => 'Làm mới trang hiện tại';

  @override
  String get settingsUpdateTimeout =>
      'Kiểm tra cập nhật quá thời gian. Vui lòng thử lại sau.';

  @override
  String get settingsUpdateFailedRetry =>
      'Không thể kiểm tra cập nhật. Vui lòng thử lại sau.';

  @override
  String get settingsUpdateFailedNetwork =>
      'Không thể kiểm tra cập nhật. Vui lòng kiểm tra kết nối mạng.';

  @override
  String get settingsUpdateCancelled => 'Đã hủy kiểm tra cập nhật';

  @override
  String get settingsUpdateRateLimited =>
      'Yêu cầu tới GitHub bị giới hạn. Vui lòng thử lại sau.';

  @override
  String get settingsUpdateInfoUnavailable =>
      'Không thể lấy thông tin cập nhật từ GitHub';

  @override
  String get settingsUpdateInfoTooLarge =>
      'Thông tin cập nhật vượt quá giới hạn dung lượng';

  @override
  String get settingsUpdateInfoInvalid =>
      'Thông tin cập nhật có định dạng bất thường';

  @override
  String get settingsUpdateGithubInfoInvalid =>
      'Thông tin cập nhật GitHub có định dạng bất thường';

  @override
  String settingsUpdateNotesTruncated(String notes) {
    return '$notes\n…Xem trang Release để đọc đầy đủ ghi chú';
  }

  @override
  String get settingsUpdateBuildVersionInvalid =>
      'Định dạng phiên bản bản dựng không hợp lệ';

  @override
  String get settingsUpdateVersionUnreadable =>
      'Không thể đọc phiên bản ứng dụng hiện tại';

  @override
  String get settingsUpdateSaveDateFailed =>
      'Không thể lưu ngày kiểm tra cập nhật';

  @override
  String get settingsUpdatePromptSaveFailed =>
      'Không thể lưu bản ghi nhắc cập nhật';

  @override
  String settingsUpdateNewVersion(String version) {
    return 'Có phiên bản mới $version';
  }

  @override
  String get settingsUpdateNoRelease => 'Chưa có bản phát hành nào';

  @override
  String get settingsUpdateNoStableRelease =>
      'Chưa có bản phát hành chính thức nào';

  @override
  String settingsUpdateLatest(String version) {
    return 'Bạn đang dùng phiên bản mới nhất ($version)';
  }

  @override
  String get settingsUpdatePreview =>
      'Đây là phiên bản xem trước; các tính năng vẫn đang được hoàn thiện.';

  @override
  String get settingsUpdateNotesEmpty =>
      'Đã phát hành phiên bản mới. Hãy xem trang Release để biết chi tiết và tải về.';

  @override
  String get settingsUpdateImageFailed => 'Không tải được hình ảnh';

  @override
  String get settingsUpdateLater => 'Để sau';

  @override
  String get settingsUpdateOpenRelease => 'Đến trang Release';

  @override
  String get settingsUpdateBrowserFailed =>
      'Không thể mở trình duyệt. Vui lòng thử lại sau.';

  @override
  String get settingsUpdateBrowserFailedAbout =>
      'Không thể mở trình duyệt. Hãy xem địa chỉ GitHub trong mục Giới thiệu.';

  @override
  String get settingsListSeparator => ', ';

  @override
  String get settingsSecondsSuffix => ' giây';

  @override
  String get settingsRecommendSource => 'Nguồn đề xuất';

  @override
  String get settingsRecommendSourceWeb => 'Đề xuất Web';

  @override
  String get settingsRecommendSourceApp => 'Đề xuất App';

  @override
  String get settingsRecommendSourceDesktop => 'Máy tính / PC';

  @override
  String get settingsRecommendFeaturedSource => 'Nguồn luồng video nổi bật';

  @override
  String get settingsRecommendFeaturedAuto => 'Theo nền tảng';

  @override
  String get settingsRecommendFeaturedDesktop => 'API nổi bật cho máy tính';

  @override
  String get settingsRecommendFeaturedMobile => 'API Story cho di động';

  @override
  String get settingsRecommendStoryTitle =>
      'Mở thẻ Story ở trang chủ trong chế độ vuốt lên xuống';

  @override
  String get settingsRecommendStoryDescription =>
      'Trên Android và iOS, khi tắt, chạm vào thẻ Story ở trang chủ sẽ mở chi tiết video thông thường.';

  @override
  String get settingsRecommendReportTitle =>
      'Báo cáo lượt hiển thị và lượt nhấp thẻ đề xuất';

  @override
  String get settingsRecommendReportDescription =>
      'Gửi cho Bilibili các thẻ bạn thực sự đã xem và nhấp trong đề xuất trang chủ để phản hồi đề xuất.';

  @override
  String get settingsRecommendKeepTitle =>
      'Giữ đề xuất trang chủ trước đó khi làm mới';

  @override
  String get settingsRecommendKeepDescription =>
      'Sau khi làm mới, nội dung mới ở trước và giữ tối đa 200 mục của lần trước.';

  @override
  String get settingsRecommendMarkerTitle => 'Hiện dấu vị trí đã xem lần trước';

  @override
  String get settingsRecommendMarkerDescription =>
      'Hiện dấu giữa đề xuất mới và nội dung được giữ lại.';

  @override
  String get settingsRecommendLikeRatio => 'Tỷ lệ thích tối thiểu';

  @override
  String get settingsRecommendLikeRatioHint =>
      'Áp dụng cho video đề xuất, thịnh hành, xếp hạng, phân khu và video liên quan đã bật bộ lọc. Video không có số lượt thích hoặc lượt xem sẽ không bị lọc theo tỷ lệ thích.';

  @override
  String get settingsRecommendTitleKeywords => 'Lọc theo từ khóa tiêu đề';

  @override
  String get settingsRecommendNotSet => 'Chưa đặt';

  @override
  String get settingsRecommendCategoryKeywords => 'Lọc theo từ khóa phân khu';

  @override
  String get settingsRecommendCategoryKeywordsEmpty =>
      'Chưa đặt; chỉ lọc các video có cung cấp tên phân khu';

  @override
  String get settingsRecommendMinDuration => 'Thời lượng video tối thiểu';

  @override
  String get settingsRecommendDurationHint =>
      'Chỉ áp dụng cho đề xuất và video liên quan đã bật bộ lọc. Video không rõ thời lượng sẽ không bị lọc.';

  @override
  String get settingsRecommendMinPlays => 'Lượt xem tối thiểu';

  @override
  String get settingsRecommendFollowedExempt =>
      'Miễn lọc đề xuất cho người đăng đã theo dõi';

  @override
  String get settingsRecommendFollowedExemptDescription =>
      'Khi đề xuất trang chủ đánh dấu người đăng đã được theo dõi, video của họ được giữ lại; các danh sách khác vẫn lọc theo quy tắc.';

  @override
  String get settingsRecommendFilterRelated =>
      'Áp dụng bộ lọc cho video liên quan ở trang chi tiết';

  @override
  String get settingsRecommendFilterRelatedDescription =>
      'Chỉ ảnh hưởng danh sách video liên quan; tìm kiếm, bảng tin, lịch sử, yêu thích và tải xuống giữ nguyên nội dung.';

  @override
  String get settingsRecommendFilterHint =>
      'Thay đổi bộ lọc sẽ lọc lại ngay các video đã tải mà không cần tải lại. Từ khóa được khớp như văn bản thuần và không phân biệt hoa thường.';

  @override
  String get settingsRecommendRestoreDefaults =>
      'Khôi phục mặc định phần đề xuất';

  @override
  String get settingsRecommendUnlimited => 'Không giới hạn';

  @override
  String get settingsRecommendCustom => 'Tùy chỉnh';

  @override
  String settingsRecommendCustomTitle(String title) {
    return 'Tùy chỉnh: $title';
  }

  @override
  String settingsRecommendCustomHelper(int maximum) {
    return '0 nghĩa là không giới hạn, tối đa $maximum';
  }

  @override
  String settingsRecommendCustomInvalid(int maximum) {
    return 'Nhập số nguyên từ 0 đến $maximum';
  }

  @override
  String get settingsRecommendKeywordsHelper =>
      'Mỗi dòng một từ khóa văn bản thuần, tối đa 32 từ\nMỗi từ tối đa 64 ký tự; xóa trống để tắt bộ lọc này';

  @override
  String get settingsRecommendKeywordsTooMany =>
      'Chỉ được đặt tối đa 32 từ khóa';

  @override
  String get settingsRecommendKeywordTooLong => 'Mỗi từ khóa tối đa 64 ký tự';

  @override
  String get settingsLayoutUnit => 'pixel logic';

  @override
  String settingsLayoutRange(int min, int max) {
    return 'Phạm vi $min–$max';
  }

  @override
  String settingsLayoutEnterInteger(int min, int max) {
    return 'Nhập số nguyên từ $min đến $max';
  }

  @override
  String get settingsLayoutGridTitle => 'Ngưỡng số cột thẻ video';

  @override
  String get settingsLayoutGridDefaultSummary =>
      'Quy tắc mặc định: 2 cột từ 300, 3 cột từ 492, 4 cột từ 1100';

  @override
  String settingsLayoutGridCustomSummary(int two, int three, int four) {
    return 'Tùy chỉnh: 2 cột từ $two, 3 cột từ $three, 4 cột từ $four';
  }

  @override
  String get settingsLayoutGridDescription =>
      'Kéo thanh trượt để đặt độ rộng tối thiểu để vào 2–12 cột, tính theo độ rộng lưới sau khi trừ thanh bên và lề. Trang chủ, tìm kiếm và lịch sử được cập nhật đồng thời; khi tăng cỡ chữ tiêu đề, ngưỡng cũng tăng theo tỷ lệ, và khôi phục mặc định sẽ dùng lại quy tắc ban đầu.';

  @override
  String settingsLayoutColumnsFrom(int count) {
    return 'Từ $count cột';
  }

  @override
  String get settingsLayoutNavTitle => 'Ngưỡng tự động chuyển thanh điều hướng';

  @override
  String settingsLayoutNavSummary(int sidebar, int expanded) {
    return 'Thanh bên từ $sidebar, thanh bên đầy đủ từ $expanded pixel logic';
  }

  @override
  String get settingsLayoutNavDescription =>
      'Điều chỉnh theo độ rộng cửa sổ khả dụng trong vùng an toàn. Ngưỡng thứ nhất điều khiển việc chuyển giữa thanh dưới và thanh bên khi chế độ thanh điều hướng là “Tự động”; ngưỡng thứ hai điều khiển việc mở rộng thanh bên đầy đủ khi kiểu thanh bên là “Theo độ rộng cửa sổ”. Cơ chế bảo vệ thanh dưới trên màn hình nhỏ của điện thoại vẫn được áp dụng.';

  @override
  String get settingsLayoutNavLabelBottomToSidebar => 'Thanh dưới → Thanh bên';

  @override
  String get settingsLayoutNavLabelSidebarToFull =>
      'Thanh bên → Thanh bên đầy đủ';

  @override
  String get settingsLayoutPlaybackTitle =>
      'Ngưỡng bố cục chia đôi của trang phát';

  @override
  String settingsLayoutPlaybackSummary(int width) {
    return '$width pixel logic (dùng chung cho video, phim và phòng trực tiếp)';
  }

  @override
  String get settingsLayoutPlaybackDescription =>
      'Bố cục chia đôi được dùng khi độ rộng khả dụng của trang phát đạt giá trị này; nếu không sẽ dùng bố cục xếp chồng.';

  @override
  String get settingsLayoutPlaybackLabel => 'Độ rộng bố cục chia đôi';

  @override
  String get settingsLayoutGridOrderError =>
      'Càng nhiều cột thì ngưỡng chuyển càng phải lớn';

  @override
  String get settingsGridEditorTitle => 'Độ rộng chuyển số cột';

  @override
  String settingsGridEditorScale(int maximum) {
    return 'Thang $maximum';
  }

  @override
  String settingsGridEditorThresholdLabel(int columns) {
    return 'Ngưỡng từ $columns cột';
  }

  @override
  String settingsGridEditorValue(int width) {
    return '$width pixel logic';
  }

  @override
  String settingsGridEditorColumns(int columns) {
    return '$columns cột';
  }

  @override
  String settingsGridEditorTooltip(int columns, int width) {
    return '$columns cột: từ $width pixel logic';
  }

  @override
  String settingsGridEditorExactLabel(int columns) {
    return 'Độ rộng chính xác từ $columns cột';
  }

  @override
  String settingsGridEditorHelper(int lower, int upper) {
    return 'Phạm vi $lower–$upper; các thanh trượt tăng dần từ trái sang phải';
  }

  @override
  String get settingsGridEditorHint =>
      'Kéo thanh trượt để điều chỉnh, hoặc chọn số cột trước. Phím mũi tên chỉnh 1; Shift + phím mũi tên chỉnh 10.';

  @override
  String get settingsShortcutUnbound => 'Chưa gán';

  @override
  String settingsShortcutMacLogoutHint(String keys) {
    return '$keys\nTrùng với phím tắt đăng xuất của macOS, có thể gán lại';
  }

  @override
  String get settingsShortcutEdit => 'Sửa phím tắt';

  @override
  String get settingsShortcutEnable => 'Bật phím tắt';

  @override
  String get settingsShortcutEnableDescription =>
      'Phím tắt có hiệu lực trong cửa sổ ứng dụng. Khi đang nhập, thao tác soạn thảo được giữ nguyên; các tổ hợp chuyển thẻ, nút bên hoặc tổ hợp đóng Ctrl / Command được gán rõ ràng vẫn điều khiển được thẻ. Hộp thoại cô lập lớp bên dưới; thao tác với ảnh không chịu ảnh hưởng của công tắc tổng.';

  @override
  String settingsShortcutIssueInvalid(String action) {
    return '$action: Các phím không hợp lệ đã bị vô hiệu hóa';
  }

  @override
  String settingsShortcutIssueConflict(String key) {
    return '$key: Phím bị xung đột đã bị vô hiệu hóa, vui lòng đặt lại';
  }

  @override
  String get settingsShortcutTabsAndPages => 'Thẻ và trang';

  @override
  String get settingsShortcutPlaybackControls => 'Điều khiển phát';

  @override
  String get settingsShortcutSeekStep => 'Bước tua tới / lùi (giây)';

  @override
  String get settingsShortcutHoldDelay =>
      'Độ trễ kích hoạt khi giữ (mili giây)';

  @override
  String settingsShortcutSliderValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get settingsShortcutHoldRate => 'Tốc độ tạm thời khi giữ';

  @override
  String get settingsShortcutHoldRateDescription =>
      'Chạm giữ vào video hoặc giữ phím tua tới; thả ra để trở về tốc độ ban đầu.';

  @override
  String get settingsShortcutRestoreDefaults => 'Khôi phục phím tắt mặc định';

  @override
  String get settingsShortcutInvalidKeyName =>
      'Tên phím không hợp lệ, ví dụ Space, Ctrl+K, Command+K, MouseBack';

  @override
  String settingsShortcutConflictInvalidName(String key) {
    return '$key không phải tên phím hợp lệ';
  }

  @override
  String settingsShortcutConflictInUse(String key, String action) {
    return '$key đã được dùng cho $action';
  }

  @override
  String get settingsShortcutSaveFailedInactive =>
      'Không thể lưu cài đặt. Vui lòng thử lại; các phím hiện tại chưa có hiệu lực.';

  @override
  String get settingsShortcutEditorHint =>
      'Nhập tên phím, phân tách bằng dấu phẩy; để trống để gỡ gán. Nút bên chuột là MouseBack / MouseForward; cũng có thể dùng nút ghi.';

  @override
  String get settingsShortcutFieldLabel => 'Phím tắt';

  @override
  String get settingsShortcutHintApple => 'Ví dụ Command+W, MouseBack';

  @override
  String get settingsShortcutHintDefault => 'Ví dụ Ctrl+W, MouseBack';

  @override
  String get settingsShortcutRecord => 'Ghi tổ hợp phím';

  @override
  String get settingsShortcutRecorderTitle =>
      'Nhấn một phím hoặc nút bên của chuột';

  @override
  String get settingsShortcutRecorderPrompt =>
      'Nhấn một phím bàn phím hoặc nút bên của chuột. Hỗ trợ tổ hợp Ctrl / Alt / Shift / Meta; nút bên có thể ghi ở mọi nơi trong vùng ứng dụng.';

  @override
  String settingsShortcutRecorderRecognized(String key) {
    return 'Đã nhận diện $key. Thả phím để hoàn tất ghi.';
  }

  @override
  String get settingsShortcutDiagnosticsTitle =>
      'Chẩn đoán phím tắt (lần chạy này)';

  @override
  String get settingsShortcutDiagnosticsDescription =>
      'Giữ tối đa 256 kết quả nhập và điều phối. Ô nhập chỉ ghi lý do bảo vệ. Sẽ được xóa khi tắt.';

  @override
  String settingsShortcutDiagnosticsCaptured(int count) {
    return 'Đã ghi $count mục';
  }

  @override
  String get settingsShortcutDiagnosticsInputProtected => 'bảo vệ nhập liệu';

  @override
  String get settingsShortcutDiagnosticsFallback => 'dự phòng vật lý';

  @override
  String get settingsShortcutDiagnosticsLogical => 'khớp logic';

  @override
  String get settingsUsageNoticeThirdParty =>
      'Ứng dụng này là ứng dụng khách bên thứ ba của Bilibili. Video, phim, trực tiếp, khóa học và nội dung liên quan đều đến từ Bilibili, và ứng dụng không có liên kết với dịch vụ chính thức.';

  @override
  String get settingsUsageNoticeLearning =>
      'Chương trình này chỉ phục vụ học tập, trao đổi và nghiên cứu kỹ thuật lập trình.';

  @override
  String get settingsUsageNoticeContact =>
      'Nếu xâm phạm quyền lợi hợp pháp của bạn, vui lòng liên hệ nhà phát triển kịp thời. Chúng tôi sẽ xử lý và gỡ nội dung liên quan ngay lập tức.';

  @override
  String get settingsRecommendSection => 'Cài đặt đề xuất';

  @override
  String get settingsCacheImagesTitle => 'Lưu đệm hình ảnh';

  @override
  String get settingsCacheImagesDescription =>
      'Dùng chung bộ nhớ đệm ảnh bìa và ảnh đại diện để giảm tải lặp lại khi chuyển trang. Khi tắt, việc đọc và ghi bộ nhớ đệm hình ảnh sẽ dừng, các ảnh đang hiển thị được giữ nguyên.';

  @override
  String get settingsPlaybackPinchShrinkTitle =>
      'Chụm hai ngón để thu nhỏ video';

  @override
  String get settingsPlaybackPinchShrinkDescription =>
      'Chụm hai ngón để thu phóng và di chuyển hình; có thể thu nhỏ tới 0,75 lần và phóng to tối đa 2 lần';

  @override
  String get settingsPlaybackSwipeFullscreenTitle =>
      'Vuốt ở giữa để bật/tắt toàn màn hình';

  @override
  String get settingsPlaybackSwipeFullscreenDescription =>
      'Chạm vào một phần ba giữa của video: vuốt lên để vào toàn màn hình, vuốt xuống để thoát';

  @override
  String get settingsPlaybackGestureReverseTitle =>
      'Đảo ngược cử chỉ toàn màn hình';

  @override
  String get settingsPlaybackGestureReverseDescription =>
      'Khi bật, vuốt xuống ở giữa để vào toàn màn hình và vuốt lên để thoát';

  @override
  String get settingsPlaybackSwipeAdjustTitle =>
      'Vuốt để chỉnh độ sáng và âm lượng';

  @override
  String get settingsPlaybackSwipeAdjustDescription =>
      'Dùng được ở cả chế độ thường và toàn màn hình: chạm một phần ba bên trái để chỉnh độ sáng, một phần ba bên phải để chỉnh âm lượng';

  @override
  String get settingsPlaybackFeaturedOpacityTitle =>
      'Độ mờ nền của trang Nổi bật / vuốt lên xuống';

  @override
  String get settingsPlaybackCollapsedProgressTitle =>
      'Hiện thanh tiến trình phía dưới khi ẩn điều khiển';

  @override
  String get settingsPlaybackCollapsedProgressDescription =>
      'Khi phát video và phim, hiển thị thanh tiến trình mỏng ở cạnh dưới của hình';

  @override
  String get settingsPlaybackDefaultCommentsTitle =>
      'Mặc định hiện bình luận ở trang phát';

  @override
  String get settingsPlaybackDefaultCommentsDescription =>
      'Khi mở video, phim hoặc khóa học sẽ ưu tiên hiện bình luận; khi tắt, mặc định hiện phần mô tả';

  @override
  String get settingsPlaybackAutoCollapseTitle =>
      'Tự động thu gọn thanh bên của trang phát';

  @override
  String get settingsPlaybackAutoCollapseDescription =>
      'Thu gọn thông tin bên phải hoặc bên dưới hình khi vào trang phát; có thể mở rộng thủ công';

  @override
  String get settingsPlaybackAutoPlayTitle => 'Tự động phát';

  @override
  String get settingsPlaybackAutoPlayDescription =>
      'Bắt đầu phát sau khi mở nội dung theo yêu cầu; vào phòng trực tiếp mới sẽ tự động phát';

  @override
  String get settingsPlaybackAutoSkipTitle =>
      'Tự động bỏ qua đoạn mở đầu / kết thúc chính thức';

  @override
  String get settingsPlaybackAutoSkipDescription =>
      'Áp dụng cho anime, hoạt hình Trung Quốc và phim bộ, dùng các khoảng do Bilibili cung cấp. Khi SponsorBlock tự động bỏ qua đoạn mở đầu / kết thúc, cũng ưu tiên khoảng chính thức và dùng dữ liệu SponsorBlock khi thiếu.';

  @override
  String get settingsPlaybackBackgroundTitle => 'Phát nền';

  @override
  String get settingsPlaybackBackgroundDescription =>
      'Cho phép thiết bị di động tiếp tục phát khi chạy nền; khi tắt, việc phát tự động tạm dừng khi chạy nền và cần tiếp tục thủ công sau khi quay lại';

  @override
  String get settingsPlaybackHoverTitle => 'Phát khi di chuột qua thẻ';

  @override
  String get settingsPlaybackHoverDescription =>
      'Phát xem trước không tiếng khi chuột dừng trên thẻ video hoặc thẻ trực tiếp; tắt để giảm tài nguyên và dữ liệu sử dụng';

  @override
  String get settingsPlaybackAudioOutput => 'Đầu ra âm thanh';

  @override
  String get settingsPlaybackOpenSlMode => 'Chế độ hiệu năng OpenSL ES';

  @override
  String get settingsPlaybackHighEnergyTitle => 'Thanh tiến trình cao trào';

  @override
  String get settingsPlaybackHighEnergyDescription =>
      'Hiện đường cong độ nóng của video; ưu tiên hiện chương khi có';

  @override
  String get settingsPlaybackModeTitle => 'Chế độ phát';

  @override
  String get settingsPlaybackModeDescription =>
      'Lặp danh sách phát các phần, hàng đợi phát, bộ sưu tập hoặc nhóm phim hiện tại theo thứ tự gốc. Trang Nổi bật luôn lặp một tập.';

  @override
  String get settingsPlaybackContinuousRelatedTitle =>
      'Phát liên tục video liên quan';

  @override
  String get settingsPlaybackContinuousRelatedDescription =>
      'Ở chế độ phát liên tục, video liên quan sẽ tiếp tục phát sau khi phát xong phần / bộ sưu tập; hàng đợi phát và phim vẫn dừng ở cuối';

  @override
  String get settingsPlaybackConcurrentTitle => 'Cho phép nhiều thẻ cùng phát';

  @override
  String get settingsPlaybackConcurrentDescription =>
      'Chỉ có hiệu lực ở chế độ nhiều thẻ; khi tắt, chuyển thẻ phát sẽ tạm dừng các thẻ khác';

  @override
  String get settingsPlaybackResumeTitle => 'Ghi nhớ vị trí phát';

  @override
  String get settingsPlaybackResumeDescription =>
      'Ưu tiên tiếp tục từ bản ghi cục bộ, và dùng tiến độ trên đám mây khi không có bản ghi cục bộ';

  @override
  String get settingsPlaybackDefaultQuality => 'Chất lượng video mặc định';

  @override
  String get settingsPlaybackDefaultQualityHint =>
      'Chọn trong các chất lượng khả dụng do API trả về; giới hạn quyền và nguồn phát vẫn được áp dụng';

  @override
  String get settingsPlaybackDefaultLiveQuality =>
      'Chất lượng trực tiếp mặc định';

  @override
  String get settingsPlaybackLiveStream => 'Ưu tiên luồng trực tiếp';

  @override
  String settingsPlaybackLiveStreamSubtitle(String preference) {
    return '$preference; có thể chọn và ghi nhớ tổ hợp trong trang phát trực tiếp';
  }

  @override
  String get settingsPlaybackLiveStreamReset => 'Khôi phục tự động';

  @override
  String get settingsPlaybackLiveStreamHint =>
      'Áp dụng cho các phòng trực tiếp mới mở; tự động để máy chủ chọn chất lượng, giới hạn quyền và nguồn phát vẫn được áp dụng. Lựa chọn thủ công trong phòng trực tiếp hiện tại được giữ nguyên.';

  @override
  String get settingsPlaybackDefaultRate => 'Tốc độ phát mặc định';

  @override
  String get settingsPlaybackDefaultRateHint =>
      'Tốc độ mặc định được dùng khi khởi động; khi tắt ghi nhớ tốc độ, mọi video, phần và tập mới đều dùng tốc độ này';

  @override
  String get settingsPlaybackRememberRateTitle => 'Ghi nhớ tốc độ phát';

  @override
  String get settingsPlaybackRememberRateDescription =>
      'Khi bật, các video tiếp theo trong lần chạy này kế thừa tốc độ bạn chọn gần nhất; sau khi khởi động lại ứng dụng sẽ dùng tốc độ mặc định';

  @override
  String get settingsPlaybackRememberVolumeTitle => 'Ghi nhớ âm lượng toàn cục';

  @override
  String get settingsPlaybackRememberVolumeDescription =>
      'Khi bật, âm lượng mặc định bị bỏ qua và âm lượng dùng gần nhất được ghi nhớ, kể cả sau khi khởi động lại ứng dụng';

  @override
  String get settingsPlaybackDefaultVolume => 'Âm lượng mặc định';

  @override
  String get settingsPlaybackVolumeGlobalHint =>
      'Ghi nhớ âm lượng toàn cục đang bật nên âm lượng mặc định tạm thời không có hiệu lực; sau khi tắt, ứng dụng dùng âm lượng mặc định ở lần khởi động tiếp theo';

  @override
  String get settingsPlaybackVolumeDefaultHint =>
      'Âm lượng mặc định được dùng khi khởi động; sau khi chỉnh ở trang phát, các lần phát tiếp theo trong lần chạy này kế thừa âm lượng mới';

  @override
  String get settingsCdnSection => 'Tuyến CDN';

  @override
  String get settingsCdnSectionHint =>
      'Tự động theo lịch điều phối của API; ưu tiên nhà mạng sẽ dùng các tuyến được trả về, hoặc bạn có thể chọn một nút CDN cụ thể. Khi kết nối thất bại sẽ thử địa chỉ dự phòng gốc.';

  @override
  String get settingsCdnSectionScope =>
      'Áp dụng cho video, phim, khóa học và xem trước khi di chuột, có hiệu lực ở lần tải nguồn phát tiếp theo.';

  @override
  String get settingsCodecSection => 'Codec video';

  @override
  String get settingsCodecDecoding => 'Giải mã video';

  @override
  String get settingsCodecSoftware => 'Giải mã phần mềm';

  @override
  String get settingsCodecHardware => 'Giải mã phần cứng (ưu tiên)';

  @override
  String get settingsCodecHardwareHint =>
      'Ưu tiên giải mã phần cứng và chuyển sang giải mã phần mềm khi không hỗ trợ codec hiện tại.';

  @override
  String get settingsCodecSoftwareHint =>
      'Dùng media_kit để giải mã phần mềm, có thể làm tăng mức sử dụng CPU và tiêu thụ điện.';

  @override
  String get settingsCodecAndroidOutput => 'Đầu ra video Android';

  @override
  String get settingsCodecRendered => 'Kết xuất tương thích (mặc định)';

  @override
  String get settingsCodecDirect =>
      'Kết xuất trực tiếp từ bộ giải mã (thử nghiệm)';

  @override
  String get settingsCodecSoftwareOutputHint =>
      'Giải mã phần mềm dùng kết xuất tương thích; tùy chọn đầu ra đã lưu sẽ được khôi phục sau khi chuyển lại giải mã phần cứng.';

  @override
  String get settingsCodecDirectHint =>
      'Vẫn giữ Danmaku, phụ đề và các nút điều khiển. Kết xuất trực tiếp cần thiết bị hỗ trợ giải mã phần cứng; HDR / Dolby Vision tự động dùng kết xuất tương thích, và bạn cũng có thể chuyển lại khi hình ảnh bất thường.';

  @override
  String get settingsCodecScopeHint =>
      'Cài đặt giải mã áp dụng cho video, phim, trực tiếp, khóa học, phát ngoại tuyến và xem trước khi di chuột, có hiệu lực ở lần mở hoặc tải lại nguồn phát tiếp theo.';

  @override
  String get settingsCodecPreferredVideo => 'Codec video ưu tiên';

  @override
  String get settingsCodecH264 => 'H.264 / AVC (mặc định)';

  @override
  String get settingsCodecDolbyVision => 'Dolby Vision / dvh1';

  @override
  String get settingsCodecPreferredVideoHint =>
      'Dùng cho video và phim: chọn chất lượng khả dụng trước, rồi chọn codec. Trực tiếp chọn riêng giao thức, định dạng và codec ở trang phát; hiệu quả hiển thị Dolby thực tế phụ thuộc vào thiết bị và đầu ra.';

  @override
  String get settingsCodecPreferredAudio => 'Chất lượng âm thanh ưu tiên';

  @override
  String get settingsCodecPreferredAudioHint =>
      'Áp dụng cho video và phim; ưu tiên chất lượng đã chọn và quay về AAC thường khi không có. Có hiệu lực ở lần tải nguồn phát tiếp theo.';

  @override
  String get settingsSubtitlesDefaultTitle => 'Mặc định hiện phụ đề';

  @override
  String get settingsSubtitlesDefaultDescription =>
      'Tự động chọn phụ đề khi có';

  @override
  String get settingsSubtitleFontSize => 'Cỡ chữ phụ đề';

  @override
  String get settingsSubtitleBackgroundOpacity => 'Độ mờ nền phụ đề';

  @override
  String get settingsSubtitleBottomPadding => 'Khoảng cách phụ đề tới đáy';

  @override
  String get settingsSponsorIntro =>
      'Khi bật, các đoạn của video hiện tại được truy vấn từ bên thứ ba bsbsb.top mà không gửi tài khoản. Mặc định nhắc thủ công và chọn tất cả loại; cũng có thể tắt hoặc chuyển sang tự động bỏ qua.';

  @override
  String get settingsSponsorMode => 'Chế độ';

  @override
  String get settingsSponsorModeDisabled => 'Tắt';

  @override
  String get settingsSponsorModeManual => 'Nhắc thủ công';

  @override
  String get settingsSponsorModeAutomatic => 'Tự động bỏ qua';

  @override
  String get settingsSponsorBottomPadding => 'Khoảng cách nút bỏ qua tới đáy';

  @override
  String get settingsSponsorCategorySponsor => 'Tài trợ quảng cáo';

  @override
  String get settingsSponsorCategoryIntro => 'Đoạn mở đầu';

  @override
  String get settingsSponsorCategoryOutro => 'Đoạn kết thúc';

  @override
  String get settingsSponsorCategorySelfPromo => 'Tự quảng bá';

  @override
  String get settingsSponsorCategoryInteraction => 'Nhắc tương tác';

  @override
  String get settingsSponsorCategoryPreview => 'Xem trước';

  @override
  String get settingsAboutPrerelease => 'Kiểm tra bản cập nhật tiền phát hành';

  @override
  String get settingsAboutPrereleaseDescription =>
      'Khi bật, cả kiểm tra cập nhật thủ công và tự động đều bao gồm các phiên bản tiền phát hành (pre-release).';

  @override
  String get settingsAboutTagline =>
      'Ứng dụng khách Bilibili bên thứ ba đa nền tảng, tập trung vào trải nghiệm xem';

  @override
  String get settingsAboutVersionUnavailable => 'Chưa có thông tin phiên bản';

  @override
  String get settingsAboutVersionLoading => 'Đang đọc phiên bản…';

  @override
  String get settingsAboutBrowserFailed =>
      'Không thể mở trình duyệt. Hãy sao chép địa chỉ GitHub để truy cập.';

  @override
  String get settingsAboutChecking => 'Đang kiểm tra cập nhật…';

  @override
  String get settingsAboutCheckUpdates => 'Kiểm tra cập nhật';

  @override
  String get settingsAboutAutoCheckHint =>
      'Ứng dụng tự động kiểm tra cập nhật ở lần mở đầu tiên mỗi ngày, và mỗi phiên bản mới (kể cả số bản dựng) chỉ được tự động nhắc một lần.';

  @override
  String get sharedAudioDriverAutoHint =>
      'Lần lượt thử OpenSL ES, AAudio và AudioTrack.';

  @override
  String get sharedAudioDriverOpenSlHint =>
      'Luôn dùng OpenSL ES. Bạn có thể chỉnh chế độ hiệu năng bên dưới.';

  @override
  String get sharedAudioDriverAAudioHint =>
      'Luôn dùng đầu ra AAudio gốc của Android.';

  @override
  String get sharedAudioDriverAudioTrackHint =>
      'Luôn dùng đầu ra AudioTrack của hệ thống.';

  @override
  String get sharedAudioModeLatencyHint =>
      'Ưu tiên độ trễ thấp; hiệu ứng âm thanh hệ thống có thể bị hạn chế.';

  @override
  String get sharedAudioModeNoneHint =>
      'Cho phép hiệu ứng âm thanh của thiết bị. Hãy thử khi loa ngoài thiếu âm trầm.';

  @override
  String get sharedAudioModeLatencyEffectsHint =>
      'Cân bằng giữa độ trễ thấp và hiệu ứng hệ thống, tùy thiết bị hỗ trợ.';

  @override
  String get sharedAudioModePowerSavingHint =>
      'Ưu tiên tiết kiệm pin và cho phép hiệu ứng hệ thống.';

  @override
  String get sharedAudioModeOpenSlOnlyHint =>
      'Chỉ có hiệu lực khi thực sự dùng OpenSL ES.';

  @override
  String get sharedAudioOutputTitle => 'Đầu ra âm thanh';

  @override
  String get sharedAudioOpenSlModeTitle => 'Chế độ hiệu năng OpenSL ES';

  @override
  String sharedLevelBadge(int level) {
    return 'Cấp $level';
  }

  @override
  String get sharedVerifyPersonal => 'Xác minh cá nhân';

  @override
  String get sharedVerifyOrganization => 'Xác minh tổ chức';

  @override
  String get sharedUploaderBadge => 'Người đăng';

  @override
  String get sharedActionInProgress => 'Đang xử lý';

  @override
  String get sharedMoreActions => 'Thao tác khác';

  @override
  String get sharedPlaybackPlayNow => 'Phát ngay';

  @override
  String get sharedPlaybackResume => 'Tiếp tục phát';

  @override
  String get sharedPlaybackReplay => 'Phát lại';

  @override
  String get sharedBack => 'Quay lại';

  @override
  String get sharedBackToHome => 'Về trang chủ';

  @override
  String get sharedMorePlaybackOptions => 'Thêm tùy chọn phát';

  @override
  String get sharedCommentUnlike => 'Bỏ thích bình luận';

  @override
  String get sharedCommentLike => 'Thích bình luận';

  @override
  String get sharedReply => 'Trả lời';

  @override
  String get sharedReplyToComment => 'Trả lời bình luận';

  @override
  String get sharedMoreCommentActions => 'Thao tác bình luận khác';

  @override
  String get sharedMentionSearchFailed => 'Tạm thời không thể tìm người dùng';

  @override
  String get sharedMentionUser => '@Người dùng';

  @override
  String get sharedMentionClose => 'Đóng trình chọn người dùng';

  @override
  String get sharedMentionSearchHint => 'Tìm tên người dùng';

  @override
  String sharedErrorTapToRetry(String error) {
    return '$error. Nhấn để thử lại';
  }

  @override
  String get sharedMentionNoUsers =>
      'Không tìm thấy người dùng. Hãy thử tìm theo tên người dùng';

  @override
  String get sharedConfirm => 'Đồng ý';

  @override
  String get sharedSaving => 'Đang lưu…';

  @override
  String get sharedSaveImage => 'Lưu hình ảnh';

  @override
  String get sharedCommentUnpin => 'Bỏ ghim';

  @override
  String get sharedCommentPin => 'Ghim';

  @override
  String get sharedCommentCopyAll => 'Sao chép tất cả';

  @override
  String get sharedCommentSave => 'Lưu bình luận';

  @override
  String get sharedCommentReport => 'Báo cáo';

  @override
  String get sharedCommentDelete => 'Xóa';

  @override
  String get sharedCommentCopied => 'Đã sao chép bình luận';

  @override
  String get sharedCommentCopyFailed => 'Sao chép thất bại. Vui lòng thử lại';

  @override
  String get sharedCommentReportSubmitted => 'Đã gửi báo cáo';

  @override
  String get sharedCommentPinTitle => 'Ghim bình luận';

  @override
  String get sharedCommentPinConfirm =>
      'Ghim bình luận này? Bình luận do người đăng ghim trước đó sẽ bị thay thế.';

  @override
  String get sharedCommentUnpinned => 'Đã bỏ ghim';

  @override
  String get sharedCommentPinned => 'Đã ghim';

  @override
  String get sharedCommentDeleteTitle => 'Xóa bình luận';

  @override
  String sharedCommentDeleteConfirm(String author, String message) {
    return 'Xóa bình luận này của @$author?\n\n$message';
  }

  @override
  String get sharedCommentDeleted => 'Đã xóa bình luận';

  @override
  String get sharedReportReasonSpam => 'Spam quảng cáo';

  @override
  String get sharedReportReasonFlooding => 'Spam liên tục';

  @override
  String get sharedReportReasonProvoking => 'Kích động tranh cãi';

  @override
  String get sharedReportReasonPersonalAttack => 'Công kích cá nhân';

  @override
  String get sharedReportReasonPrivacy => 'Xâm phạm quyền riêng tư';

  @override
  String get sharedReportReasonIllegal => 'Vi phạm pháp luật';

  @override
  String get sharedReportReasonPornography => 'Nội dung khiêu dâm';

  @override
  String get sharedReportReasonVulgar => 'Nội dung thô tục';

  @override
  String get sharedReportReasonGamblingFraud => 'Cờ bạc, lừa đảo';

  @override
  String get sharedReportReasonIllegalLinks => 'Liên kết ngoài bất hợp pháp';

  @override
  String get sharedReportReasonPoliticalRumor => 'Tin đồn chính trị';

  @override
  String get sharedReportReasonSocialRumor => 'Tin đồn về sự kiện xã hội';

  @override
  String get sharedReportReasonFalseInfo => 'Thông tin sai sự thật';

  @override
  String get sharedReportReasonSpoiler => 'Tiết lộ nội dung';

  @override
  String get sharedReportReasonIrrelevant => 'Không liên quan đến video';

  @override
  String get sharedReportReasonRaffle => 'Bốc thăm vi phạm quy định';

  @override
  String get sharedReportReasonMinors =>
      'Thông tin có hại cho trẻ vị thành niên';

  @override
  String get sharedReportReasonOther => 'Khác';

  @override
  String get sharedCommentReportTitle => 'Báo cáo bình luận';

  @override
  String get sharedReportReasonLabel => 'Lý do báo cáo';

  @override
  String get sharedReportDescriptionRequired => 'Giải thích thêm (bắt buộc)';

  @override
  String get sharedReportDescriptionOptional =>
      'Giải thích thêm (không bắt buộc)';

  @override
  String get sharedReportSubmit => 'Gửi báo cáo';

  @override
  String sharedCommentImageSaved(String path) {
    return 'Đã lưu ảnh bình luận tại $path';
  }

  @override
  String get sharedCommentImageSaveFailed =>
      'Không thể lưu ảnh bình luận. Vui lòng thử lại sau';

  @override
  String sharedCommentVideoLink(String title) {
    return 'Video: $title';
  }

  @override
  String get sharedCommentViewImage => 'Xem ảnh bình luận';

  @override
  String get sharedImageLoadFailed => 'Không tải được hình ảnh';

  @override
  String get sharedCommentUploaderLiked => 'Người đăng thấy rất hay';

  @override
  String get sharedCommentUploaderReplied => 'Người đăng đã trả lời';

  @override
  String get sharedCommentPinnedBadge => 'Đã ghim';

  @override
  String get sharedCommentDecoration => 'Trang trí bình luận';

  @override
  String sharedCommentDecorationFan(String name, String number) {
    return '$name, số fan $number';
  }

  @override
  String get sharedLoginFirst => 'Vui lòng đăng nhập trước';

  @override
  String get sharedCannotOpenBrowser =>
      'Không thể mở trình duyệt. Vui lòng thử lại sau';

  @override
  String get sharedCommentImageReadFailed =>
      'Không thể đọc hình ảnh. Vui lòng chọn lại ảnh JPG, PNG hoặc GIF';

  @override
  String get sharedPlayerNotReady => 'Trình phát chưa sẵn sàng';

  @override
  String get sharedCommentsUnavailable => 'Không có thông tin bình luận';

  @override
  String get sharedCommentSortHot => 'Nổi bật';

  @override
  String get sharedCommentSortLatest => 'Mới nhất';

  @override
  String sharedCommentCount(String count) {
    return '$count bình luận';
  }

  @override
  String get sharedCommentsRefresh => 'Làm mới bình luận';

  @override
  String get sharedBackToComments => 'Quay lại bình luận';

  @override
  String get sharedCommentDetail => 'Chi tiết bình luận';

  @override
  String get sharedCommentAcknowledgeSend =>
      'Tôi đã kiểm tra kết quả, cho phép gửi lại';

  @override
  String sharedReplyToUser(String author) {
    return 'Trả lời @$author';
  }

  @override
  String get sharedCancelReply => 'Hủy trả lời';

  @override
  String get sharedCommentHintTop => 'Viết một bình luận thân thiện';

  @override
  String get sharedCommentHintReply => 'Viết một phản hồi thân thiện';

  @override
  String get sharedCommentHintSignedOut => 'Đăng nhập để tham gia bình luận';

  @override
  String sharedRemoveImage(int number) {
    return 'Xóa hình ảnh $number';
  }

  @override
  String get sharedCommentImagesRootOnly =>
      'Chỉ bình luận gốc mới hỗ trợ hình ảnh. Hãy hủy trả lời để đăng';

  @override
  String get sharedChooseEmoticon => 'Chọn biểu tượng cảm xúc';

  @override
  String get sharedCommentAddImages =>
      'Thêm hình ảnh (tối đa 9, mỗi ảnh 10 MB)';

  @override
  String get sharedInsertPlaybackTime => 'Chèn thời điểm đang phát';

  @override
  String get sharedSyncToFeed => 'Đồng bộ lên Bảng tin';

  @override
  String get sharedPublish => 'Đăng';

  @override
  String get sharedSyncToFeedOnPublish => 'Sẽ đồng bộ lên Bảng tin khi đăng';

  @override
  String get sharedCommentsLoadFailed => 'Tạm thời không thể tải bình luận';

  @override
  String get sharedCommentsNoneDisplayable =>
      'Phiên hiện tại không trả về bình luận nào để hiển thị';

  @override
  String get sharedCommentsEmpty => 'Chưa có bình luận. Hãy trò chuyện nào';

  @override
  String get sharedCommentsLimitReached => 'Đang hiển thị 500 bình luận';

  @override
  String get sharedNoMore => 'Không còn nữa';

  @override
  String get sharedOriginalComment => 'Bình luận gốc';

  @override
  String sharedAllReplies(int count) {
    return 'Tất cả phản hồi $count';
  }

  @override
  String get sharedRetryLoad => 'Thử tải lại';

  @override
  String get sharedLoadMore => 'Tải thêm';

  @override
  String get sharedCommentEmoticons => 'Biểu tượng cảm xúc bình luận';

  @override
  String get sharedNoEmoticons => 'Chưa có biểu tượng cảm xúc nào';

  @override
  String get sharedNotPublic => 'Chưa công khai';

  @override
  String sharedViewAllReplies(int count) {
    return '$count phản hồi ›';
  }

  @override
  String get sharedColorWhite => 'Trắng';

  @override
  String get sharedColorRed => 'Đỏ';

  @override
  String get sharedColorOrange => 'Cam';

  @override
  String get sharedColorAmber => 'Hổ phách';

  @override
  String get sharedColorGoldenYellow => 'Vàng kim';

  @override
  String get sharedColorYellow => 'Vàng';

  @override
  String get sharedColorYellowGreen => 'Vàng lục';

  @override
  String get sharedColorGreen => 'Xanh lá';

  @override
  String get sharedColorCyan => 'Xanh lơ';

  @override
  String get sharedColorIndigo => 'Chàm';

  @override
  String get sharedColorLightBlue => 'Xanh nhạt';

  @override
  String get sharedColorMagenta => 'Hồng tím';

  @override
  String get sharedColorDarkGray => 'Xám đậm';

  @override
  String get sharedColorGray => 'Xám';

  @override
  String get sharedColorPink => 'Hồng';

  @override
  String get sharedColorGold => 'Vàng ánh kim';

  @override
  String get sharedColorBlue => 'Xanh dương';

  @override
  String get sharedDanmakuModeBottom => 'Dưới';

  @override
  String get sharedDanmakuModeTop => 'Trên';

  @override
  String get sharedDanmakuModeScroll => 'Cuộn';

  @override
  String sharedColorSemantics(String label, String hex) {
    return '$label, #$hex';
  }

  @override
  String get sharedDanmakuColorful => 'Màu VIP';

  @override
  String get sharedDanmakuColorfulVipOnly =>
      'Màu VIP (chỉ dành cho hội viên VIP)';

  @override
  String get sharedDanmakuSendStyle => 'Kiểu bình luận chạy';

  @override
  String get sharedDanmakuCloseStylePanel => 'Đóng bảng kiểu';

  @override
  String get sharedDanmakuPosition => 'Vị trí bình luận chạy';

  @override
  String get sharedDanmakuColor => 'Màu bình luận chạy';

  @override
  String get sharedDanmakuCustomColor => 'Màu tùy chỉnh';

  @override
  String get sharedDanmakuColorCode => 'Mã màu';

  @override
  String get sharedDanmakuColorCodeInvalid => 'Hãy nhập đủ mã màu 6 ký tự';

  @override
  String sharedDanmakuPreviewSummary(String mode, String color) {
    return 'Xem trước · $mode · $color';
  }

  @override
  String get sharedDanmakuPreview => 'Xem trước bình luận chạy';

  @override
  String get sharedDanmakuColorfulRequiresVip =>
      'Màu VIP cần quyền lợi hội viên VIP còn hiệu lực. Vui lòng chọn màu thường';

  @override
  String get sharedDone => 'Xong';

  @override
  String get sharedDanmakuStyleSaveFailed =>
      'Lưu kiểu bình luận chạy thất bại. Vui lòng thử lại';

  @override
  String sharedDanmakuStyleSemantics(String mode, String color) {
    return '$mode, $color';
  }

  @override
  String get sharedDanmakuOffsetRange =>
      'Hãy nhập độ lệch bình luận chạy từ -60 đến 60 giây';

  @override
  String get sharedDanmakuShow => 'Hiện bình luận chạy';

  @override
  String get sharedDanmakuHideScrolling => 'Ẩn bình luận chạy cuộn';

  @override
  String get sharedDanmakuArea => 'Vùng hiển thị';

  @override
  String get sharedDanmakuAreaHint =>
      'Vùng tối đa tính từ phía trên xuống; sẽ không lấp đầy màn hình khi có ít bình luận.';

  @override
  String get sharedDanmakuFontScale => 'Tỷ lệ cỡ chữ';

  @override
  String get sharedDanmakuSpeed => 'Tốc độ cuộn';

  @override
  String get sharedDanmakuLineSpacing => 'Khoảng cách dòng';

  @override
  String get sharedDanmakuLineSpacingHint =>
      'Khoảng cách từ đáy dòng trên đến đỉnh dòng dưới; bằng 0 thì hai dòng sát nhau.';

  @override
  String get sharedDanmakuOpacity => 'Độ mờ đục';

  @override
  String get sharedDanmakuTopMargin => 'Khoảng cách phía trên';

  @override
  String get sharedDanmakuMaxOnScreen => 'Số lượng cùng lúc (0 là tự động)';

  @override
  String get sharedDanmakuUnitItems => ' mục';

  @override
  String get sharedDanmakuMaxOnScreenHint =>
      'Tối đa 120 bình luận cùng lúc; số lượng thực tế còn bị giới hạn bởi số lượng mỗi giây, vùng hiển thị và làn chống chồng lấn.';

  @override
  String get sharedDanmakuMaxPerSecond =>
      'Số lượng tối đa mỗi giây (0 là không giới hạn)';

  @override
  String get sharedDanmakuFont => 'Phông chữ bình luận chạy';

  @override
  String sharedSystemFontNamed(String family) {
    return 'Phông chữ hệ thống: $family';
  }

  @override
  String get sharedDanmakuOffsetSeconds => 'Độ lệch bình luận chạy (giây)';

  @override
  String get sharedDanmakuOffsetHint =>
      'Số dương làm chậm, số âm làm sớm; trực tiếp chỉ hỗ trợ làm chậm';

  @override
  String get sharedUnitSeconds => 'giây';

  @override
  String get sharedDanmakuApplyOffset => 'Áp dụng độ lệch';

  @override
  String get sharedDanmakuOffsetMinusOne => '-1 giây';

  @override
  String get sharedDanmakuOffsetPlusOne => '+1 giây';

  @override
  String get sharedDanmakuOffsetReset => 'Đặt lại độ lệch';

  @override
  String get sharedDanmakuBold => 'Chữ in đậm';

  @override
  String get sharedDanmakuStyle => 'Kiểu bình luận chạy';

  @override
  String get sharedDanmakuStyleShadow => 'Đổ bóng';

  @override
  String get sharedDanmakuStyleStroke => 'Viền';

  @override
  String get sharedDanmakuStylePlain => 'Không hiệu ứng';

  @override
  String get sharedDanmakuMergeDuplicates => 'Gộp bình luận chạy trùng lặp';

  @override
  String get sharedDanmakuBlockLevel => 'Mức chặn (0 là không chặn, chỉ video)';

  @override
  String get sharedDanmakuUnitLevel => ' cấp';

  @override
  String get sharedDanmakuShowVipColor => 'Hiện bình luận chạy màu VIP';

  @override
  String get sharedDanmakuBlockColored => 'Chặn bình luận chạy có màu';

  @override
  String get sharedDanmakuTop => 'Bình luận chạy ở trên';

  @override
  String get sharedDanmakuBottom => 'Bình luận chạy ở dưới';

  @override
  String get sharedDanmakuKeywordBlockTitle =>
      'Chặn từ khóa (tối đa 200 mục, mỗi mục 100 ký tự)';

  @override
  String get sharedDanmakuKeywordBlockHint => 'Nhập từ khóa cần chặn';

  @override
  String get sharedDanmakuAddKeyword => 'Thêm từ khóa';

  @override
  String get sharedCollapseBottomBar => 'Thu gọn thanh dưới';

  @override
  String get sharedExpandBottomBar => 'Mở rộng thanh dưới';

  @override
  String get sharedCollapseSidebar => 'Thu gọn thanh bên';

  @override
  String get sharedExpandSidebar => 'Mở rộng thanh bên';

  @override
  String get sharedBackToList => 'Quay lại danh sách';

  @override
  String get sharedFavoriteOrderRecentlySaved => 'Mới lưu gần đây';

  @override
  String get sharedFavoriteOrderMostPlayed => 'Xem nhiều nhất';

  @override
  String get sharedFavoriteOrderRecentlyPublished => 'Mới đăng gần đây';

  @override
  String get sharedSearchScope => 'Phạm vi tìm kiếm';

  @override
  String get sharedFavoriteScopeCurrent => 'Thư mục hiện tại';

  @override
  String get sharedFavoriteScopeAll => 'Tất cả mục yêu thích của tôi';

  @override
  String get sharedFavoriteSearchAllHint => 'Tìm trong tất cả mục yêu thích';

  @override
  String get sharedFavoriteSearchFolderHint => 'Tìm video trong thư mục';

  @override
  String get sharedFavoriteSearchTooltip => 'Tìm mục yêu thích';

  @override
  String sharedSortBy(String order) {
    return 'Sắp xếp theo ($order)';
  }

  @override
  String get sharedImageLoadingOriginal => 'Đang tải ảnh gốc…';

  @override
  String get sharedImageLoadingPreview => 'Đang tải ảnh xem trước…';

  @override
  String get sharedImageViewOriginal => 'Xem ảnh gốc';

  @override
  String get sharedRetry => 'Thử lại';

  @override
  String sharedImageOriginalIndexed(int number) {
    return 'Ảnh gốc $number';
  }

  @override
  String sharedImagePreviewIndexed(int number) {
    return 'Ảnh xem trước $number';
  }

  @override
  String get sharedImageDecodeFailed => 'Không giải mã được hình ảnh';

  @override
  String get sharedImageSave => 'Lưu hình ảnh';

  @override
  String get sharedImageSavePreview => 'Lưu ảnh xem trước';

  @override
  String get sharedImageCopy => 'Sao chép hình ảnh';

  @override
  String get sharedImageCopyPreview => 'Sao chép ảnh xem trước';

  @override
  String get sharedImageFitWindow => 'Vừa cửa sổ';

  @override
  String get sharedImageActualSize => 'Kích thước thực';

  @override
  String get sharedImageZoomOut => 'Thu nhỏ';

  @override
  String get sharedImageZoomIn => 'Phóng to';

  @override
  String get sharedImagePrevious => 'Ảnh trước';

  @override
  String get sharedImageNext => 'Ảnh sau';

  @override
  String get sharedImageClose => 'Đóng hình ảnh';

  @override
  String get sharedImageDownscaledNotice =>
      'Ảnh lớn được hiển thị dạng xem trước thu nhỏ; lưu và sao chép dùng ảnh gốc';

  @override
  String get sharedStateLoading => 'Đang tải…';

  @override
  String get sharedStateLoadFailed => 'Tải thất bại. Vui lòng thử lại sau';

  @override
  String get sharedRefreshList => 'Làm mới danh sách';

  @override
  String get sharedBackToTop => 'Lên đầu trang';

  @override
  String get sharedTop => 'Đầu';

  @override
  String get sharedCollapseInfoPanel => 'Thu gọn thanh thông tin bên phải';

  @override
  String get sharedExpandInfoPanel => 'Mở rộng thanh thông tin bên phải';

  @override
  String get sharedKeySpace => 'Space';

  @override
  String sharedShortcutHint(String label, String key) {
    return '$label ($key)';
  }

  @override
  String get sharedLiveBadgeLive => 'Đang phát trực tiếp';

  @override
  String get sharedLiveBadgeOffline => 'Chưa phát';

  @override
  String get sharedLiveBadgeGeneric => 'Trực tiếp';

  @override
  String get sharedUserAvatar => 'Ảnh đại diện người dùng';

  @override
  String sharedUserAvatarNamed(String name) {
    return 'Ảnh đại diện của $name';
  }

  @override
  String sharedRateOptionsTitle(int count, int max) {
    return 'Tùy chọn tốc độ ($count/$max)';
  }

  @override
  String sharedRateDelete(String rate) {
    return 'Xóa $rate';
  }

  @override
  String get sharedRateAdd => 'Thêm tốc độ';

  @override
  String get sharedRateOptionsHint =>
      'Tối đa 9 tùy chọn; 0.5x, 1.0x và 2.0x luôn được giữ lại. Xóa tốc độ mặc định sẽ quay về 1.0x.';

  @override
  String get sharedRateInvalid =>
      'Nhập từ 0.25 đến 5.0, tối đa hai chữ số thập phân';

  @override
  String get sharedRateExists => 'Tốc độ này đã tồn tại';

  @override
  String get sharedRateFieldLabel => 'Tốc độ phát';

  @override
  String get sharedRateFieldHint => 'Ví dụ 1.75';

  @override
  String get sharedRateFieldHelper =>
      'Từ 0.25 đến 5.0, tối đa hai chữ số thập phân';

  @override
  String get sharedAdd => 'Thêm';

  @override
  String get sharedControlsModeTitle => 'Cách điều khiển trình phát';

  @override
  String get sharedControlsModeClick => 'Nhấp';

  @override
  String get sharedControlsModeDynamic => 'Động';

  @override
  String get sharedControlsModeClickHint =>
      'Nhấp vào hình ảnh để hiện hoặc ẩn thanh điều khiển. Bộ đếm được tính lại khi di chuyển chuột trong trình phát hoặc thao tác với điều khiển, và thanh điều khiển tự mờ dần sau 5 giây đứng yên. Thanh điều khiển luôn hiện khi di chuột lên trên, kéo, nhập liệu hoặc đang mở menu, rồi bộ đếm được tính lại sau đó.';

  @override
  String get sharedControlsModeDynamicHint =>
      'Thanh điều khiển hiện dần khi chuột vào hoặc di chuyển, và mờ dần sau 2,5 giây đứng yên hoặc khi chuột rời khỏi hình ảnh. Thanh luôn hiện khi di chuột lên trên, và bộ đếm được tính lại sau khi di chuột ra. Nhấp vào hình ảnh video để phát/tạm dừng; nhấp vào hình ảnh trực tiếp không tạm dừng và cũng không bật/tắt thanh điều khiển.';

  @override
  String get sharedFontListUnsupported =>
      'Nền tảng này không cung cấp danh sách phông chữ đã cài. Hãy dùng phông chữ tích hợp hoặc mặc định hệ thống';

  @override
  String get sharedFontPick => 'Chọn phông chữ hệ thống';

  @override
  String get sharedFontPickSubtitle => 'Tìm và xem trước phông chữ đã cài';

  @override
  String get sharedFontSearch => 'Tìm phông chữ';

  @override
  String get sharedFontReadFailed =>
      'Không đọc được phông chữ hệ thống. Vui lòng làm mới và thử lại';

  @override
  String get sharedFontSelectedUnavailable =>
      'Phông chữ đã chọn hiện không khả dụng, hệ thống đang dùng phông dự phòng. Bạn có thể chọn lại';

  @override
  String get sharedFontNoMatch => 'Không có phông chữ hệ thống phù hợp';

  @override
  String get sharedFontRefreshList => 'Làm mới danh sách phông chữ';

  @override
  String get sharedFollowSetGroups => 'Đặt nhóm';

  @override
  String get sharedUnfollow => 'Bỏ theo dõi';

  @override
  String get sharedFollowActions => 'Thao tác theo dõi';

  @override
  String get sharedProcessing => 'Đang xử lý';

  @override
  String get sharedFollowing => 'Đã theo dõi';

  @override
  String get sharedFollowRefreshStatus => 'Làm mới trạng thái theo dõi';

  @override
  String get sharedFollow => 'Theo dõi';

  @override
  String get sharedRefreshStatus => 'Làm mới trạng thái';

  @override
  String get sharedFollowLoadingStatus => 'Đang tải trạng thái theo dõi';

  @override
  String get sharedFollowGroupsLoadFailed =>
      'Tải nhóm thất bại. Vui lòng thử lại';

  @override
  String get sharedFollowGroupsEmpty => 'Chưa có nhóm nào để đặt';

  @override
  String get sharedSavingShort => 'Đang lưu';

  @override
  String get sharedSave => 'Lưu';

  @override
  String sharedCountHundredMillion(String value) {
    return '$value trăm triệu';
  }

  @override
  String sharedCountTenThousand(String value) {
    return '$value vạn';
  }

  @override
  String sharedCountBillion(String value) {
    return '$value tỷ';
  }

  @override
  String sharedCountMillion(String value) {
    return '$value tr';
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
    return 'Lượt xem $views, bình luận chạy $danmaku, thời lượng $duration';
  }

  @override
  String get sharedWatchLaterStatusUnavailable =>
      'Không đọc được trạng thái Xem sau. Vui lòng thử lại sau';

  @override
  String get sharedNotInterested => 'Không quan tâm';

  @override
  String get sharedCancelWatchLater => 'Bỏ khỏi Xem sau';

  @override
  String get sharedDeleteRecord => 'Xóa bản ghi';

  @override
  String get sharedRemoveFavorite => 'Bỏ yêu thích';

  @override
  String get sharedWatchLaterAdded => 'Đã thêm vào Xem sau';

  @override
  String get sharedAddWatchLater => 'Thêm vào Xem sau';

  @override
  String get sharedFeedbackNotInterested => 'Không quan tâm nội dung này';

  @override
  String get sharedFeedbackFewerRecommendations =>
      'Sẽ giảm đề xuất nội dung tương tự';

  @override
  String get sharedUndoing => 'Đang hoàn tác';

  @override
  String get sharedUndo => 'Hoàn tác';

  @override
  String get sharedWatchLaterRemoved => 'Đã bỏ khỏi Xem sau';

  @override
  String get sharedWatchLaterSignIn =>
      'Vui lòng đăng nhập trước khi dùng Xem sau';

  @override
  String get sharedWatchLaterUncertain =>
      'Tạm thời chưa xác nhận được kết quả. Hãy làm mới danh sách Xem sau để kiểm tra hoặc thử lại';

  @override
  String get sharedWatchLaterRemoveFailed =>
      'Bỏ khỏi danh sách thất bại. Vui lòng thử lại sau';

  @override
  String get sharedWatchLaterAddFailed => 'Thêm thất bại. Vui lòng thử lại sau';

  @override
  String get translateContentTitle => 'Dịch tiêu đề video';

  @override
  String get translateContentDescription =>
      'Dịch tiêu đề video tiếng Trung sang ngôn ngữ của ứng dụng khi chúng hiện trên màn hình. Văn bản được gửi đến dịch vụ dịch đã chọn, kết quả được lưu tạm trong phiên này và nếu dịch lỗi thì giữ nguyên tiêu đề gốc. Mặc định tắt.';

  @override
  String get translateProviderTitle => 'Dịch vụ dịch';

  @override
  String get translateProviderGoogleFree => 'Google Dịch (không cần khóa)';

  @override
  String get translateProviderGoogleCloud =>
      'Google Cloud Translation (khóa API)';

  @override
  String get translateProviderDeepl => 'DeepL (khóa API)';

  @override
  String get translateProviderHint =>
      'Tùy chọn Google miễn phí dùng endpoint không chính thức, có thể bị giới hạn hoặc ngừng hoạt động. Google Cloud và DeepL ổn định hơn nhưng cần khóa API của riêng bạn, khóa được lưu trong kho bảo mật của hệ thống.';

  @override
  String get translateKeyLabel => 'Khóa API';

  @override
  String get translateKeySave => 'Lưu khóa';

  @override
  String get translateKeyRemove => 'Xóa khóa';

  @override
  String get translateKeySaved => 'Đã lưu khóa API';

  @override
  String get translateKeyRemoved => 'Đã xóa khóa API';

  @override
  String get translateKeySaveFailed => 'Không thể lưu khóa API';

  @override
  String get translateKeyStored =>
      'Đã lưu một khóa. Nhập khóa mới để thay thế.';

  @override
  String get translateKeyMissing => 'Hãy thêm khóa API để dùng dịch vụ này.';

  @override
  String get translateAction => 'Dịch';

  @override
  String get translateShowOriginal => 'Xem bản gốc';

  @override
  String get translateLoading => 'Đang dịch…';

  @override
  String get translateFailed => 'Không dịch được. Chạm để thử lại';

  @override
  String get translateMachineBadge => 'Dịch tự động';

  @override
  String get translateConsentTitle => 'Gửi văn bản để dịch?';

  @override
  String translateConsentMessage(String provider) {
    return 'Văn bản bạn chọn dịch sẽ được gửi đến $provider. Sẽ không có gì được gửi cho đến khi bạn bấm Dịch.';
  }

  @override
  String get translateConsentConfirm => 'Dịch';
}
