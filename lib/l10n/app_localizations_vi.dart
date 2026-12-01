// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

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
}
