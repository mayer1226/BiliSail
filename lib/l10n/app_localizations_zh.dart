// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get accountLoginCancelled => '登录已取消';

  @override
  String get accountLoginTimedOut => '登录已超时，请重新打开';

  @override
  String get accountCaptchaUnavailable => '登录验证码暂时不可用，请重新发起登录或使用扫码登录';

  @override
  String get accountCaptchaTypeUnavailable => '当前人机验证类型暂不可用，请使用扫码登录或官网登录';

  @override
  String get accountWrongCredentials => '账号或密码错误，请重新输入';

  @override
  String get accountNotFound => '账号不存在，请检查输入';

  @override
  String get accountSmsCodeWrong => '短信验证码错误，请重新输入';

  @override
  String accountLoginIncompleteCode(String code) {
    return '登录未完成，请检查输入后重试（$code）';
  }

  @override
  String get accountInputFormatInvalid => '请检查账号、密码或验证码格式';

  @override
  String get accountLoginIncompleteSecure => '登录未完成，或无法安全保存登录信息，请重试';

  @override
  String get accountGetSmsFirst => '请先获取短信验证码';

  @override
  String get accountCaptchaConfigExpired => '验证码配置已失效，请重新发起登录或使用扫码登录';

  @override
  String get accountRestartLogin => '请重新发起登录';

  @override
  String get accountRedoCaptcha => '请重新完成人机验证';

  @override
  String get accountSessionRestoredOffline => '已恢复本地会话，联网后将重新验证权限';

  @override
  String get accountSessionVerifyUnavailable => '暂时无法验证本地会话，请稍后重试';

  @override
  String get accountSecureStorageUnavailable => '无法读取安全存储，已使用游客模式；登录信息未写入普通文件';

  @override
  String get accountQrExpired => '二维码已过期，请刷新';

  @override
  String get accountLoginIncompleteNoSave => '登录未完成，请重试；无法安全保存凭据时不会保留登录';

  @override
  String get accountWebSessionInvalid => '未取得有效的网页登录会话，请重试或使用扫码登录';

  @override
  String get accountSignedOutCleanupFailed => '已退出登录，但部分会话资源清理失败，请重试';

  @override
  String get accountSignedOutCredentialDeleteFailed =>
      '本次会话已退出，但系统凭据删除失败，请重试退出后再关闭应用';

  @override
  String get accountPasswordSmsUnsupported => '当前环境不支持密码和短信登录';

  @override
  String get accountMyAccount => '我的账号';

  @override
  String get accountSignIn => '登录';

  @override
  String get accountSignInBilibili => '登录哔哩哔哩';

  @override
  String get accountClose => '关闭';

  @override
  String get accountSignedIn => '已登录';

  @override
  String get accountProfilePage => '个人主页';

  @override
  String get accountSignOut => '退出登录';

  @override
  String get accountQrScanned => '已扫描，请在手机上确认';

  @override
  String get accountQrScanPrompt => '使用哔哩哔哩手机客户端扫一扫';

  @override
  String get accountSwitchLoginMethod => '切换登录方式';

  @override
  String get accountWaitingWebLogin => '正在等待官网登录完成';

  @override
  String get accountQrIntro => '扫码一次即可登录，并使用账号的 Web 和 App 推荐。\n也可以继续以游客身份观看。';

  @override
  String get accountGetQrCode => '获取登录二维码';

  @override
  String get accountPasswordSmsLogin => '密码 / 短信登录';

  @override
  String get accountWebLogin => '官网登录';

  @override
  String get accountLoginToSync => '登录后同步收藏、动态和观看记录';

  @override
  String get accountSignInAction => '登录账号';

  @override
  String accountLevel(String level) {
    return '等级 $level';
  }

  @override
  String accountMaxLevel(String experience) {
    return '已满级 · $experience';
  }

  @override
  String accountExperience(String current, String next) {
    return '经验 $current / $next';
  }

  @override
  String accountCoins(String count) {
    return '硬币 $count';
  }

  @override
  String get accountProfileLoadRetry => '资料加载失败，点击重试';

  @override
  String get accountFollowing => '关注';

  @override
  String get accountFollowers => '粉丝';

  @override
  String get accountPersonalCenter => '个人中心';

  @override
  String get accountMyMessages => '我的消息';

  @override
  String get accountUnreadRetry => '未读数量获取失败，重试';

  @override
  String get accountHistory => '历史记录';

  @override
  String get accountDownloadManager => '下载管理';

  @override
  String get accountLiveCenter => '直播中心';

  @override
  String accountRetryProfileWithReason(String reason) {
    return '$reason，重试账号资料';
  }

  @override
  String get accountRetryProfile => '账号资料加载失败，重试账号资料';

  @override
  String get accountCoinPrefix => '硬';

  @override
  String get accountBCoinPrefix => 'B';

  @override
  String get accountCoinSuffix => '币';

  @override
  String get accountNotSignedIn => '未登录';

  @override
  String get accountExperienceProgress => '经验进度';

  @override
  String get accountExperienceProgressUnknown => '经验进度未知';

  @override
  String get accountLoginToSyncWatching => '登录后同步观看内容';

  @override
  String get accountLoginCancelledReopen => '登录已取消，请关闭后重新登录';

  @override
  String get accountVerifyInfoIncomplete => '验证信息不完整';

  @override
  String get accountCaptchaLoadFailed => '人机验证加载失败，请检查网络后重试';

  @override
  String get accountVerifyIncomplete => '验证未完成，请稍后重试';

  @override
  String get accountVerifyBoundPhone => '验证绑定手机号';

  @override
  String get accountClosePasswordSmsLogin => '关闭密码短信登录';

  @override
  String get accountPasswordLogin => '密码登录';

  @override
  String get accountSmsLogin => '短信登录';

  @override
  String get accountPhoneOrEmail => '手机号 / 邮箱';

  @override
  String get accountPassword => '密码';

  @override
  String get accountCountryCode => '国家 / 地区代码';

  @override
  String get accountPhone => '手机号';

  @override
  String get accountSmsCode => '短信验证码';

  @override
  String accountResendIn(String seconds) {
    return '${seconds}s 后重发';
  }

  @override
  String get accountGetSmsCode => '获取短信验证码';

  @override
  String get accountProcessing => '正在处理…';

  @override
  String get commentLoadFailed => '评论加载失败，请稍后重试';

  @override
  String get commentLocateUnsupported => '当前评论区不支持定位';

  @override
  String get commentEmoteUnavailable => '表情服务暂不可用';

  @override
  String get commentNoEmotes => '暂无可用表情';

  @override
  String get commentResultUncertain => '结果暂时无法确认，请核对评论后再操作，未自动重试。';

  @override
  String get commentImageRootOnly => '图片仅支持主评论，请取消回复后发布';

  @override
  String get commentImageUploadUnavailable => '当前无法上传评论图片';

  @override
  String get commentSubmittedRestricted => '评论已提交，暂未公开，请稍后查看';

  @override
  String get commentReplySubmittedRestricted => '回复已提交，暂未公开，请稍后查看';

  @override
  String get commentSent => '评论已发送';

  @override
  String get commentReplySent => '回复已发送';

  @override
  String get commentSubmittedRefresh => '评论已提交，请刷新确认显示状态';

  @override
  String get commentReplySubmittedRefresh => '回复已提交，请刷新确认显示状态';

  @override
  String get commentImageFileLabel => '评论图片';

  @override
  String get commentLocateTimeout => '评论定位超时，请稍后重试';

  @override
  String get commentVideoLinkTimeout => '视频链接解析超时，请稍后重试';

  @override
  String get commentVideoLinkFailed => '视频链接解析失败，请检查网络后重试';

  @override
  String get commentVideoLinkInvalid => '视频链接格式异常';

  @override
  String get commentShortLinkRedirectInvalid => '视频短链接重定向异常';

  @override
  String get commentRequestCancelled => '请求已取消';

  @override
  String get commentShortLinkNoTarget => '视频短链接缺少目标地址';

  @override
  String get commentShortLinkUnreachable => '视频短链接暂时无法访问';

  @override
  String get commentTimeJustNow => '刚刚';

  @override
  String commentTimeMinutesAgo(int count) {
    return '$count分钟前';
  }

  @override
  String commentTimeHoursAgo(int count) {
    return '$count小时前';
  }

  @override
  String commentTimeYesterday(String time) {
    return '昨天 $time';
  }

  @override
  String commentTimeDaysAgo(int count) {
    return '$count天前';
  }

  @override
  String get profileBlockActionUnconfirmed => '操作未确认，请刷新黑名单状态后重试';

  @override
  String get profileBlocklistLoadFailed => '黑名单状态暂时无法加载，请重试';

  @override
  String get profileUploaderFallback => 'UP主';

  @override
  String get profileFolderFallback => '收藏夹';

  @override
  String get profileQueueTimeout => '播放列表加载超时，请重试';

  @override
  String get profileNoPlayableUploads => '暂无可播放的公开投稿';

  @override
  String get profileNoPlayableInFolder => '当前收藏页暂无可播放的视频';

  @override
  String get profileVideoNotInFolder => '该视频已不在当前收藏页，请刷新后重试';

  @override
  String get profileQueueLoadFailed => '播放列表暂时无法加载，请重试';

  @override
  String get profileLoadFailed => '用户资料暂时无法加载，请重试';

  @override
  String get profileFollowGroupsLoadFailed => '关注分组暂时无法加载，请重试';

  @override
  String get profileGroupCreateInvalid => '新建分组未返回有效身份';

  @override
  String get profileActionUnconfirmed => '操作结果未确认，请刷新后再操作';

  @override
  String get profileRefreshFollowingFirst => '刷新关注管理状态后再操作';

  @override
  String get profileDetailsLoadFailed => '扩展资料暂时无法加载';

  @override
  String get profileLiveRoomLoadFailed => '直播间信息暂时无法加载，请重试';

  @override
  String get profileNoNewContent => '连续多页没有新内容，可重试继续加载';

  @override
  String get profileContentLoadFailed => '内容暂时无法加载，请重试';

  @override
  String get profileReportSessionChanged => '登录状态已变化，请关闭后重新发起举报';

  @override
  String get profileReportCancelled => '举报已取消，请关闭此窗口';

  @override
  String get profileReportUnavailable => '暂时无法举报，请稍后重试';

  @override
  String get profileReportUncertain => '举报结果未确认，请勿重复提交';

  @override
  String get profileReportRejected => '举报未被受理，请稍后重试';

  @override
  String get profileFollowGroupsOwnerOnly => '只能查看自己的关注分组';

  @override
  String get profileDefaultGroup => '默认分组';

  @override
  String get profileContentNotFound => '用户或主页内容不存在，可能已被删除';

  @override
  String get profileContentRestricted => '该主页内容暂不可见，可能为私密或受限内容';

  @override
  String get profileFolderEntryUnplayable => '该收藏内容不可播放';

  @override
  String get profileAllFollowing => '全部关注';

  @override
  String profileMessageTapRetry(String message) {
    return '$message，点击重试';
  }

  @override
  String get profileLibraryBangumi => '追番';

  @override
  String get profileLibraryDrama => '追剧';

  @override
  String get profileFolderLabel => '收藏夹';

  @override
  String get profileSeriesLabel => '系列';

  @override
  String get profileCollectionLabel => '合集';

  @override
  String get profileVideoCountUnknown => '视频数量未知';

  @override
  String profileVideoCount(int count) {
    return '$count 个视频';
  }

  @override
  String profilePlayTitle(String title) {
    return '播放 $title';
  }

  @override
  String get profileViewOriginalPost => '查看原动态';

  @override
  String profileManageUser(String name) {
    return '管理 $name';
  }

  @override
  String get profileWatched => '已看完';

  @override
  String get profileViewsLabel => '观看';

  @override
  String get profileDanmakuLabel => '弹幕';

  @override
  String get profilePublishedUnknown => '发布时间未知';

  @override
  String profilePublishedOn(String date) {
    return '发表于 $date';
  }

  @override
  String get profileDetailsTitle => '用户资料';

  @override
  String get profileNickname => '昵称';

  @override
  String get profileLevelLabel => '等级';

  @override
  String get profileMember => '会员';

  @override
  String get profileVerification => '认证';

  @override
  String get profileGender => '性别';

  @override
  String get profileBirthday => '生日';

  @override
  String get profileLikes => '获赞';

  @override
  String get profileUploads => '投稿';

  @override
  String get profileUnknown => '未知';

  @override
  String get profileBio => '简介';

  @override
  String get profileNoBio => '暂无简介';

  @override
  String profileExtendedInfo(String message) {
    return '扩展资料：$message';
  }

  @override
  String get profileReportTitle => '举报 UP 主';

  @override
  String profileUidLabel(String uid) {
    return 'UID：$uid';
  }

  @override
  String get profileReportContentPrompt => '举报内容（必选，可多选）';

  @override
  String get profileReportAvatar => '头像违规';

  @override
  String get profileReportNickname => '昵称违规';

  @override
  String get profileReportSignature => '签名违规';

  @override
  String get profileReportReasonPrompt => '举报理由（选填，单选）';

  @override
  String get profileReasonSexual => '色情低俗';

  @override
  String get profileReasonMisinformation => '不实信息';

  @override
  String get profileReasonProhibited => '违禁';

  @override
  String get profileReasonPersonalAttack => '人身攻击';

  @override
  String get profileReasonGamblingFraud => '赌博诈骗';

  @override
  String get profileReasonIllegalPromotion => '违规引流外链';

  @override
  String get profileSubmitting => '提交中…';

  @override
  String get profileSubmitReport => '提交举报';

  @override
  String get profileNewGroup => '新建分组';

  @override
  String get profileRenameGroup => '重命名分组';

  @override
  String get profileGroupName => '分组名称';

  @override
  String get profileDeleteGroup => '删除分组';

  @override
  String profileDeleteGroupMessage(String name) {
    return '删除“$name”？分组中的关注关系会保留。';
  }

  @override
  String get profileDelete => '删除';

  @override
  String get profileAddToBlocklist => '加入黑名单';

  @override
  String get profileUserUid => '用户 UID';

  @override
  String get profileBackToFollowing => '返回关注';

  @override
  String get profileBlocklistManage => '黑名单管理';

  @override
  String get profileSearchAllFollowing => '搜索全部关注';

  @override
  String get profileSearchFollowing => '搜索关注';

  @override
  String get profileClearSearch => '清除搜索';

  @override
  String get profileFollowingSort => '关注排序';

  @override
  String get profileRecentFollowed => '最近关注';

  @override
  String get profileMostVisited => '最常访问';

  @override
  String get profileFollowingManage => '关注管理';

  @override
  String get profileGroupSort => '分组排序';

  @override
  String get profileAllFollowingSearchResults => '全部关注的搜索结果';

  @override
  String get profileRefreshFollowingState => '刷新关注管理状态';

  @override
  String get profileFollowAndGroupSettings => '关注与分组设置';

  @override
  String get profileRemoveFromBlocklist => '移出黑名单';

  @override
  String get profileDone => '完成';

  @override
  String get profileConfirmRemoveBlock => '确认将该用户移出黑名单？';

  @override
  String get profileConfirmAddBlock => '确认将该用户加入黑名单？';

  @override
  String get profileConfirm => '确认';

  @override
  String profileEnterField(String label) {
    return '请输入$label';
  }

  @override
  String profileMaxChars(int count) {
    return '最多 $count 个字符';
  }

  @override
  String get profileEnterValidUid => '请输入有效 UID';

  @override
  String get profileSave => '保存';

  @override
  String get profileEnterLiveRoomLive => '进入正在直播的直播间';

  @override
  String get profileEnterLiveRoomOffline => '进入直播间，当前未开播';

  @override
  String get profileNowLive => '正在直播';

  @override
  String get profileLiveRoom => '直播间';

  @override
  String get profileMyHome => '我的主页';

  @override
  String get profileViewAvatar => '查看头像';

  @override
  String get profileVip => '大会员';

  @override
  String get profileBack => '返回';

  @override
  String get profileMoreActions => '主页更多操作';

  @override
  String get profileBlockStateLoading => '正在读取黑名单状态…';

  @override
  String get profileRefreshBlockState => '刷新黑名单状态';

  @override
  String get profileReport => '举报';

  @override
  String get profileCopyUid => '复制 UID';

  @override
  String get profileCopyLink => '复制主页链接';

  @override
  String get profileOpenInBrowser => '在浏览器打开';

  @override
  String get profileRefreshHome => '刷新主页';

  @override
  String get profileCollapseBio => '收起简介';

  @override
  String get profileExpandBio => '展开简介';

  @override
  String profileStatTooltip(String label, String count) {
    return '$label：$count';
  }

  @override
  String get profileLoadingQueue => '正在加载播放列表';

  @override
  String get profilePlayAll => '播放全部';

  @override
  String get profileSortLatest => '最新发布';

  @override
  String get profileSortMostPlayed => '最多播放';

  @override
  String get profileSortMostFavorited => '最多收藏';

  @override
  String get profileSearchUploads => '搜索投稿';

  @override
  String get profileCollapseSearch => '收起搜索';

  @override
  String get profileExpandSearch => '展开搜索';

  @override
  String get profileOrderDefault => '默认排序';

  @override
  String get profileOrderReversed => '倒序排序';

  @override
  String get profileCopyFailed => '复制失败，请重试';

  @override
  String get profileOpenHomeLinkFailed => '无法打开主页链接';

  @override
  String get profileReportSubmitted => '举报已提交';

  @override
  String get profileBlockConfirmAdd => '确定将该用户加入黑名单？';

  @override
  String get profileBlockConfirmRemove => '确定将该用户移出黑名单？';

  @override
  String get profileUidCopied => '已复制 UID';

  @override
  String get profileLinkCopied => '已复制主页链接';

  @override
  String get profileDirectMessage => '私信';

  @override
  String profileLiveRoomMessage(String message) {
    return '直播间：$message';
  }

  @override
  String get profileDetailsRetry => '扩展资料加载失败，点击重试';

  @override
  String get profileVideoNotInFolderQueue => '该视频不在当前收藏夹播放列表内，请刷新后重试';

  @override
  String get profileOpenLinkFailed => '无法打开链接，请稍后重试';

  @override
  String get profileBackToFolders => '返回收藏夹';

  @override
  String get profileBackToCollections => '返回合集';

  @override
  String profileSortBy(String order) {
    return '排序方式（$order）';
  }

  @override
  String profileSectionNotPublic(String section) {
    return '该用户未公开$section列表';
  }

  @override
  String profileSectionEmpty(String section) {
    return '$section暂无公开内容';
  }

  @override
  String get profileBlocklistEmpty => '黑名单为空';

  @override
  String get profileNoMatchingFollowing => '没有找到匹配的关注用户';

  @override
  String get profileNoMatchingFavorites => '没有找到匹配的收藏视频';

  @override
  String get profileShownCap => '已显示 500 条，请通过搜索或排序查找更多';

  @override
  String get profileShownAll => '已显示全部可见内容';

  @override
  String get profileRefresh => '刷新';

  @override
  String get commentTitle => '评论';

  @override
  String get videoCollectionSubscriptionLoadFailed => '订阅状态加载失败，请刷新';

  @override
  String get videoCollectionSubscriptionUncertain => '订阅结果暂时无法确认，请刷新状态后再操作';

  @override
  String get videoCollectionSubscriptionFailed => '合集订阅操作失败，请稍后重试';

  @override
  String get videoRequestCancelled => '请求已取消';

  @override
  String get videoQueueTimeoutFavorites => '收藏夹视频加载超时，请重试';

  @override
  String get videoQueueTimeoutUploads => '投稿加载超时，请重试';

  @override
  String get videoQueueNothingPlayable => '当前视频所在页暂无可播放内容';

  @override
  String get videoQueueNoNewFavorites => '连续多页没有新收藏夹视频，请重试继续加载';

  @override
  String get videoQueueNoNewUploads => '连续多页没有新投稿，请重试继续加载';

  @override
  String get videoQueueLoadFailedFavorites => '收藏夹视频暂时无法加载，请重试';

  @override
  String get videoQueueLoadFailedUploads => '投稿暂时无法加载，请重试';

  @override
  String get videoQueueSourceInvalid => '播放列表来源无效';

  @override
  String get videoLoginRequired => '请先登录';

  @override
  String get videoActionSucceeded => '操作成功';

  @override
  String get videoWatchLaterUncertain => '添加结果暂时无法确认，可刷新稍后再看列表核对或重试';

  @override
  String get videoResultUncertain => '结果暂时无法确认，未自动重试。请核对状态后再操作。';

  @override
  String get videoVipDanmakuRequired => '会员彩色弹幕需要有效的大会员权益';

  @override
  String get videoActionFailed => '操作失败，请稍后重试';

  @override
  String get videoFollowUncertain => '关注结果暂时无法确认，请刷新状态后再操作';

  @override
  String get videoGroupUncertain => '分组结果暂时无法确认，请刷新状态后再操作';

  @override
  String get videoAuthorActionFailed => 'UP 主信息加载或操作失败，请重试';

  @override
  String videoUploadsOf(String name) {
    return '$name的投稿';
  }

  @override
  String videoFollowersCount(String count) {
    return '$count粉丝';
  }

  @override
  String videoLikesCount(String count) {
    return '$count获赞';
  }

  @override
  String get videoExpandInfo => '展开视频信息';

  @override
  String get videoFeaturedLoading => '正在加载精选…';

  @override
  String get videoFeaturedEmpty => '暂无精选视频';

  @override
  String get videoReload => '重新加载';

  @override
  String videoMessageRetry(String message) {
    return '$message · 重试';
  }

  @override
  String get videoDetailLoadFailed => '视频详情加载失败';

  @override
  String get videoPartNotFound => '找不到此视频分 P';

  @override
  String get videoInfo => '视频信息';

  @override
  String get videoAccessGranted => '当前账号已取得观看权限，播放内容以服务端返回为准。';

  @override
  String get videoAccessCharging =>
      '完整观看需要开通 UP 主指定的充电档位。已开通请登录对应账号；开通或试看可前往官网。';

  @override
  String get videoAccessPurchase => '完整观看需要购买。已购买请登录对应账号；购买或试看可前往官网。';

  @override
  String get videoGoToBilibili => '前往哔哩哔哩';

  @override
  String get videoOpenOfficialFailed => '无法打开官方页面';

  @override
  String get videoCoinCheckFailed => '暂时无法核对投币状态，请重试';

  @override
  String get videoCoinRefreshed => '已刷新投币状态，请核对后再投币';

  @override
  String get videoAlreadyCoined => '已为这个视频投币';

  @override
  String get videoCoinTitle => '为视频投币';

  @override
  String get videoCoinPrompt => '选择本次投入的硬币数量';

  @override
  String videoCoinCount(int count) {
    return '$count 枚';
  }

  @override
  String get videoCoinCaptchaFailed => '无法加载投币安全验证，请稍后重试';

  @override
  String get videoFoldersLoadFailed => '收藏夹加载失败，请重试';

  @override
  String get videoCopyLinkFailed => '无法复制视频链接';

  @override
  String get videoLinkCopied => '视频链接已复制';

  @override
  String get videoMore => '更多';

  @override
  String get videoStoryMode => '上下滑观看';

  @override
  String get videoDownload => '下载视频';

  @override
  String get videoAddedWatchLater => '已加入稍后再看';

  @override
  String get videoLiked => '已点赞';

  @override
  String videoLikeWithCount(String count) {
    return '点赞 $count';
  }

  @override
  String get videoCoinCheckStatus => '核对投币状态';

  @override
  String videoCoinedCount(int count) {
    return '已投 $count 枚';
  }

  @override
  String videoCoinWithCount(String count) {
    return '投币 $count';
  }

  @override
  String get videoCheck => '核对';

  @override
  String get videoFavorited => '已收藏';

  @override
  String videoFavoriteWithCount(String count) {
    return '收藏 $count';
  }

  @override
  String get videoShare => '分享';

  @override
  String get videoOfficialPage => '官方页面';

  @override
  String get videoOfficialShort => '官网';

  @override
  String get videoLike => '点赞';

  @override
  String get videoCoin => '投币';

  @override
  String get videoFavorite => '收藏';

  @override
  String get videoFavoriteTo => '收藏到';

  @override
  String get videoNoFavoriteFolders => '还没有收藏夹，请先在哔哩哔哩创建收藏夹。';

  @override
  String videoAuthorStats(String followers, String likes) {
    return '$followers粉丝 · $likes获赞';
  }

  @override
  String get videoRefreshAuthor => '刷新 UP 主信息';

  @override
  String get videoBranchLoading => '正在加载剧情选项…';

  @override
  String get videoBranchLoadFailed => '剧情选项加载失败';

  @override
  String get videoRetry => '重试';

  @override
  String get videoRestart => '从头再看';

  @override
  String videoPartsHeading(int count) {
    return '视频选集 · $count P';
  }

  @override
  String get videoJumpTop => '跳至顶部';

  @override
  String get videoJumpBottom => '跳至底部';

  @override
  String get videoJumpCurrent => '跳至当前';

  @override
  String get videoPlayAscending => '正序播放';

  @override
  String get videoPlayDescending => '倒序播放';

  @override
  String get videoOrderAscending => '顺序';

  @override
  String get videoOrderDescending => '倒序';

  @override
  String videoPlayCount(String count) {
    return '$count播放';
  }

  @override
  String get videoSubProcessing => '处理中';

  @override
  String get videoSubReading => '读取中';

  @override
  String get videoSubRefreshStatus => '刷新状态';

  @override
  String get videoSubscribed => '已订阅';

  @override
  String get videoSubscribeCollection => '订阅合集';

  @override
  String get videoRefreshSubscription => '刷新合集订阅状态';

  @override
  String get videoUnsubscribeCollection => '取消订阅合集';

  @override
  String get videoLoginFirst => '请先登录后操作';

  @override
  String get videoUnsubscribed => '已取消订阅';

  @override
  String get videoSubscribedCollection => '已订阅合集';

  @override
  String get videoCollapseParts => '收起分 P';

  @override
  String get videoExpandParts => '展开分 P';

  @override
  String get videoPartsLoadFailed => '分 P 加载失败';

  @override
  String get videoNoParts => '暂无分 P';

  @override
  String get videoNoCommentInfo => '暂无评论信息';

  @override
  String get videoPlayerNotReady => '播放器尚未就绪';

  @override
  String get videoDanmakuSent => '弹幕已发送';

  @override
  String get videoDanmakuHintSignedIn => '发个友善的弹幕见证当下';

  @override
  String get videoDanmakuHintGuest => '登录后发送弹幕';

  @override
  String get videoDanmakuVerifyTooltip => '核对上一条弹幕的发送结果后恢复发送';

  @override
  String get videoDanmakuVerified => '已核对';

  @override
  String get videoSending => '发送中';

  @override
  String get videoSend => '发送';

  @override
  String get videoStaffTitle => '创作团队';

  @override
  String videoStaffCount(int count) {
    return '$count人';
  }

  @override
  String get videoCollapseStaff => '收起创作团队';

  @override
  String get videoExpandStaff => '展开创作团队';

  @override
  String get videoTagsLoading => '正在加载标签…';

  @override
  String get videoTagsLoadFailed => '标签加载失败，点击重试';

  @override
  String get videoTags => '标签';

  @override
  String videoSearchTag(String tag) {
    return '搜索：$tag';
  }

  @override
  String get videoDetailLoading => '正在加载视频详情…';

  @override
  String get videoDetailUnavailable => '视频详情不可用';

  @override
  String get videoNoPlayableParts => '这个视频没有可播放的分 P';

  @override
  String get videoCollectionAndRelated => '选集与推荐';

  @override
  String get videoRelated => '相关推荐';

  @override
  String get videoSynopsis => '简介';

  @override
  String get videoCollapseInfo => '收起视频信息';

  @override
  String get videoLoadingNext => '正在加载下一个视频…';

  @override
  String get videoCollapse => '收起';

  @override
  String get videoExpand => '展开';

  @override
  String get videoInteractive => '互动视频';

  @override
  String get videoNoDescription => 'UP 主还没有填写简介';

  @override
  String get videoRelatedLoadStopped => '相关视频加载失败，已停止连续播放';

  @override
  String get videoClosePlaylistTitle => '关闭播放列表？';

  @override
  String get videoClosePlaylistMessage => '关闭后，当前视频将按普通视频播放。';

  @override
  String get videoRemovedFromWatchLater => '已从稍后再看删除';

  @override
  String get videoRemoveUncertain => '删除结果暂时无法确认，请刷新稍后再看列表核对';

  @override
  String get videoRelatedLoading => '正在加载相关推荐…';

  @override
  String get videoRelatedLoadFailed => '相关推荐加载失败';

  @override
  String get videoNoRelated => '暂无相关推荐';

  @override
  String videoItemCount(int count) {
    return '$count 项';
  }

  @override
  String get videoClosePlaylistTooltip => '关闭播放列表';

  @override
  String get videoLoadPrevious => '加载之前的视频';

  @override
  String get videoLoadMoreUploads => '加载更多投稿';

  @override
  String get videoLoadMoreVideos => '加载更多视频';

  @override
  String get browseAdjustSplitWidth => '调节专栏与评论宽度';

  @override
  String get browseAll => '全部';

  @override
  String get browseAllFeed => '全部动态';

  @override
  String get browseAllMyFavorites => '我的全部收藏';

  @override
  String get browseAllSite => '全站';

  @override
  String get browseAppIdentityUnsupported => '当前环境暂不支持 App 推荐身份设置';

  @override
  String get browseAppLoginExpired => 'App 登录信息已失效，请在账号菜单重新登录';

  @override
  String get browseAppSourceUnsupported => '当前推荐服务暂不支持 App 来源';

  @override
  String browseAreaName(String name) {
    return '分区 $name';
  }

  @override
  String get browseArticle => '专栏';

  @override
  String get browseArticleCollection => '文集';

  @override
  String get browseArticleCollectionInvalid => '文集地址无效';

  @override
  String get browseArticleComments => '专栏评论';

  @override
  String get browseArticleCommentsClosed => '该专栏已关闭评论';

  @override
  String get browseArticleCommentsUnsupported => '该专栏暂不支持评论，请在官方页面查看';

  @override
  String browseArticleCount(String count) {
    return '$count 篇专栏';
  }

  @override
  String get browseArticleLinkCopied => '专栏链接已复制';

  @override
  String get browseArticleLinkInvalid => '专栏地址无效';

  @override
  String get browseArticleListNotFound => '文集不存在或已被删除';

  @override
  String get browseArticleLoadFailed => '专栏加载失败，请稍后再试';

  @override
  String get browseArticleNotFound => '专栏不存在或已被删除';

  @override
  String get browseArticleSaveUncertain => '收藏结果暂未确认，可刷新核对或手动重试';

  @override
  String get browseArticleServiceUnavailable => '专栏服务暂不可用';

  @override
  String browseArticleWithId(String id) {
    return '专栏 $id';
  }

  @override
  String get browseAuthorsLoadFailedTap => 'UP 主列表加载失败，点击重试';

  @override
  String get browseAuthorsNoNew => '没有新的 UP 主，可重试继续加载';

  @override
  String get browseAuthorsPageStalled => 'UP 主列表分页没有前进，请重试';

  @override
  String get browseBack => '返回';

  @override
  String get browseBackToChat => '返回聊天';

  @override
  String get browseCannotEditFolder => '当前账号无法修改这个收藏夹';

  @override
  String get browseCannotOpenBrowser => '无法打开浏览器，请稍后重试';

  @override
  String get browseCannotOpenLink => '无法打开链接，请稍后重试';

  @override
  String get browseCannotOpenRecommendation => '无法打开此推荐，请稍后重试';

  @override
  String get browseCannotOpenWebsite => '无法打开官网页面';

  @override
  String get browseCategoriesLoadFailed => '分区列表加载失败';

  @override
  String get browseCategoryAnimals => '动物圈';

  @override
  String get browseCategoryAnimation => '动画';

  @override
  String get browseCategoryArticle => '专栏';

  @override
  String get browseCategoryArticleList => '文集';

  @override
  String get browseCategoryCinema => '影视';

  @override
  String get browseCategoryCourse => '课程';

  @override
  String get browseCategoryEntertainment => '娱乐';

  @override
  String get browseCategoryFashion => '时尚';

  @override
  String get browseCategoryFilmTv => '影视';

  @override
  String get browseCategoryFood => '美食';

  @override
  String get browseCategoryGaming => '游戏';

  @override
  String get browseCategoryKichiku => '鬼畜';

  @override
  String get browseCategoryKnowledge => '知识';

  @override
  String get browseCategoryLifestyle => '生活';

  @override
  String get browseCategoryMusic => '音乐';

  @override
  String get browseCategoryTech => '科技';

  @override
  String get browseChat => '聊天';

  @override
  String get browseClearHistory => '清空历史';

  @override
  String get browseClearHistoryBody =>
      '将清空当前账号在所有设备上的全部云端观看历史，包括视频、影视、直播、专栏和课程等记录。此操作无法撤销。';

  @override
  String get browseClearHistoryTitle => '清空观看历史？';

  @override
  String get browseClearSearch => '清除搜索';

  @override
  String get browseClearUncertain => '清空结果待确认，请刷新核对';

  @override
  String get browseCloudHistoryCleared => '已清空云端观看历史';

  @override
  String get browseCollapse => '收起';

  @override
  String get browseCollapseAreas => '收起分区';

  @override
  String get browseCollapseLiveInfo => '收起直播信息';

  @override
  String get browseCollapseRoomDetails => '收起房间详情';

  @override
  String get browseCollapseSearch => '收起搜索';

  @override
  String get browseCollection => '合集';

  @override
  String get browseCollectionEmpty => '文集暂无专栏';

  @override
  String get browseCollectionLoadFailed => '文集加载失败';

  @override
  String browseCollectionWithId(String id) {
    return '文集 $id';
  }

  @override
  String get browseComment => '评论';

  @override
  String get browseConfirmCancel => '确认取消';

  @override
  String get browseConfirmClear => '确认清空';

  @override
  String get browseConfirmDelete => '确认删除';

  @override
  String get browseContentLoadFailed => '内容加载失败，请重试';

  @override
  String get browseCopyFailed => '复制失败，请重试';

  @override
  String get browseCopyLink => '复制链接';

  @override
  String browseCreatedOn(String date) {
    return '创建于$date';
  }

  @override
  String get browseCreatedUnknown => '创建时间未知';

  @override
  String get browseDanmakuSendFailed => '弹幕发送失败，请稍后重试';

  @override
  String get browseDanmakuSent => '弹幕已发送';

  @override
  String get browseDeleteFolder => '删除收藏夹';

  @override
  String browseDeleteFolderConfirm(String title) {
    return '确定删除收藏夹“$title”吗？夹内的收藏记录也会一并删除，此操作不可恢复。';
  }

  @override
  String get browseDeleteFolderUnavailable => '当前无法删除收藏夹';

  @override
  String get browseDeleteRecord => '删除记录';

  @override
  String get browseDeleting => '删除中';

  @override
  String get browseDescriptionOptional => '简介（可选）';

  @override
  String get browseDesktopSourceUnsupported => '当前推荐服务暂不支持桌面端来源';

  @override
  String get browseDynamicCursorStalled => '动态分页游标没有前进，请重试';

  @override
  String get browseDynamicFilterUnavailable => '当前无法按 UP 主筛选动态';

  @override
  String get browseEditFolderTitle => '编辑收藏夹';

  @override
  String get browseEditInfo => '编辑信息';

  @override
  String get browseEmoticonHint => '选择后点击发送；锁定表情按账号权限显示';

  @override
  String get browseEmoticonsLoadFailed => '表情包加载失败，请重试';

  @override
  String get browseExpand => '展开';

  @override
  String get browseExpandAreas => '展开分区';

  @override
  String get browseExpandLiveInfo => '展开直播信息';

  @override
  String get browseExpandRoomDetails => '展开房间详情';

  @override
  String get browseExpandSearch => '展开搜索';

  @override
  String get browseFavorite => '收藏';

  @override
  String get browseFavoriteFilterUnavailable => '当前无法筛选收藏内容';

  @override
  String get browseFavoriteFolder => '收藏夹';

  @override
  String get browseFavoriteMissingId => '收藏内容缺少视频标识，请刷新';

  @override
  String get browseFavoriteSnapshotExpired => '收藏列表快照已失效，请刷新后重试';

  @override
  String get browseFavoritesLoadTimeout => '加载收藏夹超时，请重试';

  @override
  String get browseFavoritesNoPlayable => '当前收藏页暂无可播放的视频';

  @override
  String get browseFavoritesVideoGone => '该视频已不在当前收藏页，请刷新后重试';

  @override
  String get browseFeaturedLoadFailed => '精选加载失败，请重试';

  @override
  String get browseFeaturedNoMatch => '本批没有符合条件的视频';

  @override
  String get browseFeaturedUnavailable => '热门精选服务暂不可用';

  @override
  String get browseFeedbackLimit => '本次浏览的反馈操作已达上限';

  @override
  String get browseFeedbackReasonRequired => '请选择此视频的反馈原因';

  @override
  String get browseFeedbackTooMany => '推荐反馈操作较多，请稍后重试';

  @override
  String get browseFeedbackUnavailable => '当前无法提交推荐反馈';

  @override
  String get browseFeedbackUncertain => '反馈结果暂时无法确认，可手动重试';

  @override
  String get browseFeedbackUnsupported => '此推荐暂不支持反馈，请刷新后重试';

  @override
  String get browseFolderActionFailed => '收藏夹操作失败，请重试';

  @override
  String get browseFolderDeleteFailed => '删除收藏夹失败，请重试';

  @override
  String get browseFolderDeleteUncertain => '删除收藏夹结果未确认，请刷新列表查看';

  @override
  String get browseFolderDeleted => '收藏夹已删除';

  @override
  String get browseFolderName => '收藏夹名称';

  @override
  String get browseFolderNameRequired => '请输入收藏夹名称';

  @override
  String get browseFolderSaveUncertain => '保存结果暂时无法确认，请先重新读取服务器信息';

  @override
  String get browseFolderServerInfoLoaded => '已读取服务器信息，请核对后再保存';

  @override
  String get browseFolderUpdated => '收藏夹已修改';

  @override
  String get browseFollowAnime => '追番';

  @override
  String get browseFollowDrama => '追剧';

  @override
  String get browseHistoryActionUncertain => '操作结果暂时无法确认，请刷新历史记录核对';

  @override
  String get browseHistoryActions => '历史记录操作';

  @override
  String get browseHistoryCursorStalled => '历史分页游标没有前进，请刷新重试';

  @override
  String get browseHistoryEmptyAll => '还没有云端观看记录';

  @override
  String browseHistoryEmptyCategory(String category) {
    return '还没有$category观看记录';
  }

  @override
  String get browseHistoryLimitReached => '已显示 500 条记录，可更换关键词继续查找';

  @override
  String get browseHistoryLoadFailed => '历史记录加载失败';

  @override
  String get browseHistoryLoginRequired => '请先登录后查看云端观看历史';

  @override
  String get browseHistoryMissingId => '该记录缺少历史标识，请刷新后重试';

  @override
  String get browseHistoryNoNewRecords => '连续多页没有新增记录，可重试继续加载';

  @override
  String get browseHistoryNoResults => '未找到相关观看记录，试试其他关键词';

  @override
  String get browseHistoryUnavailable => '历史操作暂不可用';

  @override
  String get browseIncludedInCollection => '收录于文集';

  @override
  String get browseInvalidCinemaUrl => '影视地址无效';

  @override
  String get browseInvalidLiveUrl => '直播房间地址无效';

  @override
  String browseItemCount(String count) {
    return '$count个内容';
  }

  @override
  String get browseLastSeenHere => '上次看到这里';

  @override
  String get browseLegacyLoginCleanupFailed => '旧登录信息清理失败，请重新登录';

  @override
  String get browseLegacyLoginInvalid => '旧登录信息无效，请在账号菜单重新登录';

  @override
  String get browseLike => '点赞';

  @override
  String get browseLinkCopied => '链接已复制';

  @override
  String get browseLiveAuthFailed => '实时弹幕鉴权失败，请刷新或重新登录';

  @override
  String get browseLiveChatRefreshFailed => '历史消息暂时无法更新';

  @override
  String get browseLiveConnectInterrupted => '实时弹幕连接暂时中断';

  @override
  String get browseLiveConnectTimeout => '实时弹幕连接超时';

  @override
  String get browseLiveDanmakuConnectFailed => '实时弹幕暂时无法连接，请重试';

  @override
  String get browseLiveDanmakuConnected => '实时弹幕已连接';

  @override
  String get browseLiveDanmakuConnecting => '正在连接实时弹幕…';

  @override
  String get browseLiveDanmakuDisconnected => '实时弹幕已断开';

  @override
  String get browseLiveDanmakuPaused => '实时弹幕已暂停';

  @override
  String get browseLiveDanmakuReconnecting => '实时弹幕重连中…';

  @override
  String get browseLiveEmoticons => '直播表情包';

  @override
  String get browseLiveHistoryPolling => '历史消息 · 定时刷新';

  @override
  String get browseLiveHistoryReportFailed => '直播观看记录上报失败';

  @override
  String get browseLiveLimited => '实时弹幕请求受到限制，请稍后重试';

  @override
  String get browseLiveNow => '直播中';

  @override
  String get browseLiveNowDot => '● 直播中';

  @override
  String get browseLiveProtocolIncompatible => '实时弹幕数据暂不兼容，请重试';

  @override
  String get browseLiveRoomInvalid => '直播间号无效';

  @override
  String get browseLiveRoomLoadFailed => '直播间暂时无法加载，请重试';

  @override
  String get browseLiveSendRejected => '发送被拒绝，请检查禁言、弹幕长度或表情权限';

  @override
  String get browseLiveSendUncertain => '发送结果暂时无法确认，请核对聊天记录后再发送';

  @override
  String get browseLiveSuperChatRefreshFailed => '醒目留言暂时无法更新';

  @override
  String get browseLoadMore => '加载更多';

  @override
  String get browseLoadMoreAuthors => '加载更多 UP 主';

  @override
  String get browseLoadMoreFailed => '加载更多失败';

  @override
  String get browseLoading => '加载中';

  @override
  String get browseLoadingArticle => '正在加载专栏…';

  @override
  String get browseLoadingCollection => '正在加载文集…';

  @override
  String get browseLoadingLiveRoom => '正在加载直播间…';

  @override
  String get browseLoadingRecentMessages => '正在读取最近消息…';

  @override
  String get browseLoadingSc => '正在读取 SC…';

  @override
  String get browseLoginRequired => '请先登录';

  @override
  String get browseLoginStateChanged => '登录状态已变化，请关闭后重新打开';

  @override
  String get browseMoreActions => '更多操作';

  @override
  String get browseMoreContentLoadFailed => '更多内容加载失败';

  @override
  String get browseMoreHistoryLoadFailed => '更多历史加载失败';

  @override
  String get browseNoChatMessages => '暂无聊天消息';

  @override
  String get browseNoFeedbackReasons => '此推荐暂未提供可用的反馈原因';

  @override
  String get browseNoLiveEmoticons => '这个房间暂无可用表情包';

  @override
  String get browseNoMatchingFavorites => '没有找到匹配的收藏视频';

  @override
  String get browseNoNewContentRetry => '连续多页没有新内容，可重试继续加载';

  @override
  String get browseNoNewVideosRetry => '连续多页没有新视频，可重试继续加载';

  @override
  String get browseNoSc => '暂无 SC';

  @override
  String get browseNoUpdates => '暂无更新';

  @override
  String get browseNoVideosHere => '这里暂时没有视频';

  @override
  String get browseNotInterested => '不感兴趣';

  @override
  String get browseNotLive => '未开播';

  @override
  String get browseNotLiveDot => '● 未开播';

  @override
  String get browseNotUnlockedYet => '尚未解锁';

  @override
  String get browseNothingHere => '这里暂时没有内容';

  @override
  String get browseOnlyDeleteOwnFolder => '只能删除自己创建的收藏夹';

  @override
  String get browseOnlyEditOwnFolder => '只能修改自己创建的收藏夹';

  @override
  String get browseOnlyOperateOwnFolder => '只能操作自己创建的收藏夹';

  @override
  String get browseOpenExternal => '外部打开 ↗';

  @override
  String get browseOpenInBrowser => '在浏览器打开';

  @override
  String get browsePgcBusy => '影视详情请求繁忙，请稍后重试';

  @override
  String browsePgcCollapseInfo(String kind) {
    return '收起$kind信息';
  }

  @override
  String get browsePgcCopyLink => '复制播放链接';

  @override
  String get browsePgcCourseBusy => '课程详情请求繁忙，请稍后重试';

  @override
  String get browsePgcCourseCatalog => '课程目录';

  @override
  String get browsePgcCourseHistoryFailed => '学习记录读取失败，本次从首个可播课时开始';

  @override
  String get browsePgcCourseLoadFailed => '课程详情暂时无法加载，请重试';

  @override
  String browsePgcDanmakuCount(String count) {
    return '$count弹幕';
  }

  @override
  String get browsePgcDanmakuHint => '发个友善的弹幕见证当下';

  @override
  String browsePgcDetailUnavailable(String kind) {
    return '$kind详情暂时无法加载';
  }

  @override
  String get browsePgcDownloadEpisodes => '下载剧集';

  @override
  String get browsePgcEpisodes => '选集';

  @override
  String browsePgcExpandInfo(String kind) {
    return '展开$kind信息';
  }

  @override
  String browsePgcFollowCount(String count) {
    return '$count追番';
  }

  @override
  String get browsePgcFollowFailed => '追番操作失败，请稍后重试';

  @override
  String get browsePgcFollowLogin => '请先登录后再追番';

  @override
  String get browsePgcFollowLoginDrama => '请先登录后再追剧';

  @override
  String get browsePgcFollowUncertain => '追番结果暂时无法确认，请刷新状态后再操作';

  @override
  String get browsePgcFollowedAnime => '已追番';

  @override
  String get browsePgcFollowedDrama => '已追剧';

  @override
  String get browsePgcHistoryFailed => '观看记录读取失败，本次从首集播放';

  @override
  String browsePgcInstructor(String name) {
    return '讲师 · $name';
  }

  @override
  String get browsePgcKindCourse => '课程';

  @override
  String get browsePgcKindFilm => '影视';

  @override
  String get browsePgcLessonNotFound => '未找到指定的课时';

  @override
  String get browsePgcLessons => '课时';

  @override
  String get browsePgcLoadFailed => '影视详情暂时无法加载，请重试';

  @override
  String browsePgcLoadingDetail(String kind) {
    return '正在加载$kind详情…';
  }

  @override
  String get browsePgcMissingCourseId => '缺少课程或课时编号';

  @override
  String get browsePgcMissingSeasonId => '缺少剧集或作品编号';

  @override
  String browsePgcMoreActions(String kind) {
    return '更多$kind操作';
  }

  @override
  String get browsePgcNoEpisodes => '暂无剧集';

  @override
  String get browsePgcNoLessons => '暂无课时';

  @override
  String get browsePgcNoLessonsInCourse => '这门课程暂无课时';

  @override
  String get browsePgcNoSelectableEpisodes => '这个作品暂无可选择的剧集';

  @override
  String get browsePgcNoSynopsis => '暂无简介';

  @override
  String browsePgcRating(String score) {
    return '$score分';
  }

  @override
  String browsePgcRefreshDetail(String kind) {
    return '刷新$kind详情';
  }

  @override
  String get browsePgcRefreshFollowAnime => '刷新追番状态';

  @override
  String get browsePgcRefreshFollowDrama => '刷新追剧状态';

  @override
  String get browsePgcSendUncertain => '发送结果暂时无法确认，请核对后再发送，未自动重试';

  @override
  String browsePgcSeriesTitle(String title) {
    return '$title系列';
  }

  @override
  String get browsePgcSignInPurchased => '登录已购账号';

  @override
  String get browsePgcSignInToFollowAnime => '登录后追番';

  @override
  String get browsePgcSignInToFollowDrama => '登录后追剧';

  @override
  String get browsePgcSynopsis => '简介';

  @override
  String get browsePgcUnfollowAnime => '取消追番';

  @override
  String get browsePgcUnfollowDrama => '取消追剧';

  @override
  String get browsePgcVerifyToResume => '核对上一条弹幕的发送结果后恢复发送';

  @override
  String get browsePgcVipColorDanmaku => '会员彩色弹幕需要有效的大会员权益';

  @override
  String get browsePlayAll => '播放全部';

  @override
  String browsePlays(String count) {
    return '$count播放';
  }

  @override
  String get browsePopularLoadFailed => '热门内容加载失败';

  @override
  String browsePopularity(String value) {
    return '人气 $value';
  }

  @override
  String get browsePrivate => '私密';

  @override
  String get browsePrivateFolder => '私密收藏夹';

  @override
  String get browseProcessing => '处理中';

  @override
  String get browsePublic => '公开';

  @override
  String get browsePublicVisible => '公开，所有人可见';

  @override
  String get browsePublishTimeRateLimited => '发布时间请求过多';

  @override
  String get browseRankingUnavailable => '排行榜服务暂不可用';

  @override
  String browseReadsCount(String count) {
    return '$count 阅读';
  }

  @override
  String get browseRecentUpdates => '最近更新';

  @override
  String get browseRecommendationTypeUnsupported => '暂不支持打开此推荐类型';

  @override
  String get browseReconnectDanmaku => '重新连接弹幕';

  @override
  String get browseRecordDeleted => '已删除观看记录';

  @override
  String get browseRefresh => '刷新';

  @override
  String get browseRefreshAuthors => '刷新 UP 主列表';

  @override
  String get browseRefreshCloudHistory => '刷新云端观看历史';

  @override
  String get browseRefreshLikeState => '刷新点赞状态';

  @override
  String get browseRefreshMessages => '刷新消息';

  @override
  String get browseRefreshSc => '刷新 SC';

  @override
  String get browseRefreshStatus => '刷新状态';

  @override
  String get browseRefreshVideos => '刷新视频';

  @override
  String get browseReload => '重新读取';

  @override
  String get browseRelogForFeedback => '请在账号菜单重新登录后再反馈 App 推荐';

  @override
  String get browseRemoveLimit => '本次浏览的删除操作已达上限';

  @override
  String get browseRemovedFromWatchLater => '已从稍后再看删除';

  @override
  String get browseRequestCancelled => '请求已取消';

  @override
  String get browseRetry => '重试';

  @override
  String browseRoomId(String id) {
    return '房间号 $id';
  }

  @override
  String get browseSave => '保存';

  @override
  String get browseSaving => '保存中…';

  @override
  String browseScTotal(String count) {
    return '共 $count 条 SC';
  }

  @override
  String get browseSearchHistory => '搜索观看历史';

  @override
  String browseSecondsLeft(String seconds) {
    return '剩余 $seconds 秒';
  }

  @override
  String get browseSectionAnimeIndex => '番剧索引';

  @override
  String get browseSectionDefaultFolder => '默认收藏夹';

  @override
  String get browseSectionDocumentary => '纪录片';

  @override
  String get browseSectionGuochuangIndex => '国创索引';

  @override
  String get browseSectionImageText => '图文';

  @override
  String get browseSectionLatestVideos => '最新视频';

  @override
  String get browseSectionMovies => '电影';

  @override
  String get browseSectionMyAnime => '我的追番';

  @override
  String get browseSectionMyDrama => '我的追剧';

  @override
  String get browseSectionMyFolders => '我创建的收藏夹';

  @override
  String get browseSectionPopularAll => '综合热门';

  @override
  String get browseSectionPrecious => '入站必刷';

  @override
  String get browseSectionSchedule => '时间表';

  @override
  String get browseSectionSubscriptions => '我的收藏与订阅';

  @override
  String get browseSectionTv => '电视剧';

  @override
  String get browseSectionUnfinished => '未看完';

  @override
  String get browseSectionVariety => '综艺';

  @override
  String get browseSectionVideo => '视频';

  @override
  String get browseSectionWeekly => '每周必看';

  @override
  String get browseSend => '发送';

  @override
  String get browseSendFriendlyDanmaku => '发个友善的弹幕';

  @override
  String get browseSending => '发送中';

  @override
  String get browseShare => '转发';

  @override
  String get browseShareToMessages => '分享至消息';

  @override
  String browseShowingEntries(String count) {
    return '已显示 $count 条内容，可刷新重新加载';
  }

  @override
  String get browseSignInAccount => '登录账号';

  @override
  String get browseSignInToGiveFeedback => '请先登录后再反馈推荐';

  @override
  String get browseSignInToSendDanmaku => '登录后发送弹幕';

  @override
  String browseSignInToView(String name) {
    return '登录后可查看$name';
  }

  @override
  String browseSplitRatio(String percent, String rest) {
    return '专栏 $percent% · 评论 $rest%';
  }

  @override
  String get browseSplitSaveFailed => '分栏比例保存失败，请重试';

  @override
  String get browseStreamerInvalid => '主播账号无效';

  @override
  String get browseStreamerOffline => '主播尚未开播';

  @override
  String browseSuperChatSemantics(String name, String price) {
    return '$name，醒目留言 $price 元';
  }

  @override
  String get browseSwitchToAscending => '切换为正序';

  @override
  String get browseSwitchToDescending => '切换为倒序';

  @override
  String get browseSwitchToGrid => '切换为网格';

  @override
  String get browseSwitchToList => '切换为列表';

  @override
  String get browseUndoUncertain => '撤销结果暂时无法确认，可手动重试';

  @override
  String get browseUnfavorite => '取消收藏';

  @override
  String browseUnfavoriteConfirm(String title) {
    return '确定将“$title”从当前收藏夹中移除吗？';
  }

  @override
  String get browseUnfavoriteFailed => '取消收藏失败，请重试';

  @override
  String get browseUnfavoriteUnavailable => '当前无法取消收藏';

  @override
  String get browseUnfavoriteUncertain => '取消收藏结果未确认，请刷新列表查看';

  @override
  String get browseUnfavorited => '已取消收藏';

  @override
  String get browseUnlike => '取消点赞';

  @override
  String get browseUnsubscribe => '取消订阅';

  @override
  String browseUnsubscribeConfirm(String title) {
    return '确定取消订阅“$title”吗？';
  }

  @override
  String get browseUnsubscribeUnavailable => '当前无法取消订阅';

  @override
  String get browseUnsubscribeUncertain => '取消订阅结果未确认，请刷新列表查看';

  @override
  String get browseUnsubscribed => '已取消订阅';

  @override
  String get browseUnsubscribing => '取消订阅中';

  @override
  String get browseVerified => '已核对';

  @override
  String get browseVideoLoadFailed => '视频加载失败，请稍后重试';

  @override
  String get browseVideoNotInFavoritesQueue => '该视频不在当前收藏夹播放列表内，请刷新后重试';

  @override
  String get browseVideoNotInList => '该视频已不在当前列表，请刷新后重试';

  @override
  String get browseViewCollection => '查看文集';

  @override
  String browseViewImage(String index) {
    return '查看图片 $index';
  }

  @override
  String browseViewSuperChats(String count) {
    return '查看醒目留言，共 $count 条';
  }

  @override
  String get browseViewersNoData => '在看人数暂无数据';

  @override
  String get browseViewersUnknown => '在看人数未知';

  @override
  String browseViewersWatching(String value) {
    return '$value 人在看';
  }

  @override
  String browseViewersWatchingNow(String value) {
    return '当前$value人在看';
  }

  @override
  String get browseVisibleOnlyToMe => '仅自己可见';

  @override
  String get browseWatchLaterMissingId => '稍后再看条目缺少视频标识，请刷新';

  @override
  String get browseWatchLaterRemoveUnavailable => '当前无法删除稍后再看';

  @override
  String get browseWatchLaterRemoveUncertain => '删除结果暂时无法确认，请刷新稍后再看列表核对';

  @override
  String get browseWatchLaterUnrecognized => '无法识别稍后再看视频';

  @override
  String browseWatchedAt(String time) {
    return '观看于 $time';
  }

  @override
  String browseWatchedCount(String value) {
    return '$value人看过';
  }

  @override
  String get browseWatchedNoData => '看过人数暂无数据';

  @override
  String browseWordCount(String count) {
    return '$count 字';
  }

  @override
  String get appName => '哔帆';

  @override
  String get playbackWindowTitle => '哔帆 · 播放';

  @override
  String get actionCancel => '取消';

  @override
  String get actionExit => '退出';

  @override
  String get optionAutomatic => '自动';

  @override
  String get navHome => '首页';

  @override
  String get navFeatured => '精选';

  @override
  String get navDynamic => '动态';

  @override
  String get navLive => '直播';

  @override
  String get navMine => '我的';

  @override
  String get navMessages => '消息';

  @override
  String get navDownloads => '下载';

  @override
  String get navSettings => '设置';

  @override
  String get watchHistory => '观看历史';

  @override
  String get channelRecommended => '推荐';

  @override
  String get channelPopular => '热门';

  @override
  String get channelDynamic => '动态';

  @override
  String get channelVideoDynamic => '视频动态';

  @override
  String get channelLive => '直播';

  @override
  String get channelBangumi => '番剧';

  @override
  String get channelGuochuang => '国创';

  @override
  String get channelCinema => '放映厅';

  @override
  String get channelCategories => '分区';

  @override
  String get channelRanking => '排行榜';

  @override
  String get channelWatchLater => '稍后再看';

  @override
  String get channelFavorites => '我的收藏';

  @override
  String get liveSectionRecommended => '推荐直播';

  @override
  String get liveSectionFollowing => '我的关注';

  @override
  String get liveSectionHistory => '观看记录';

  @override
  String get tabBrowse => '浏览';

  @override
  String get tabSearch => '搜索';

  @override
  String tabSearchQuery(String query) {
    return '搜索：$query';
  }

  @override
  String get tabMessages => '我的消息';

  @override
  String get tabOffline => '离线播放';

  @override
  String tabCourse(String id) {
    return '课程 · $id';
  }

  @override
  String tabPgc(String id) {
    return '影视 · $id';
  }

  @override
  String tabLiveRoom(String id) {
    return '直播 · $id';
  }

  @override
  String tabProfile(String id) {
    return '用户主页 · $id';
  }

  @override
  String tabTopic(String id) {
    return '话题 · $id';
  }

  @override
  String tabArticle(String id) {
    return '专栏 · $id';
  }

  @override
  String tabArticleCollection(String id) {
    return '文集 · $id';
  }

  @override
  String get tabDynamicDetail => '动态详情';

  @override
  String tabBrowsePrefixed(String title) {
    return '浏览 · $title';
  }

  @override
  String tabClose(String title) {
    return '关闭$title';
  }

  @override
  String get tabMute => '将标签页静音';

  @override
  String get tabUnmute => '取消标签页静音';

  @override
  String get tabNew => '新建标签页';

  @override
  String tabLimitReached(int count) {
    return '最多打开 $count 个标签页，请先关闭不用的标签';
  }

  @override
  String get exitTitle => '退出哔帆？';

  @override
  String get exitMessage => '确定要退出应用吗？';

  @override
  String get playbackWindowFailed => '独立播放窗口未能打开，已保留当前播放页面，请重试或切换导航模式';

  @override
  String get backToPlayback => '返回播放';

  @override
  String get backToPreviousVideo => '返回上一视频';

  @override
  String get closePlayback => '关闭播放';

  @override
  String get goToPlayerPage => '回到播放页';

  @override
  String get backToPreviousPage => '返回上一页';

  @override
  String get goToHome => '回到主页';

  @override
  String get sidebarExpand => '展开侧栏';

  @override
  String get sidebarCollapse => '收起侧栏';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsResetDefaults => '恢复默认设置';

  @override
  String get settingsResetMessage =>
      '将所有应用设置（包括快捷键）恢复为当前平台的默认值，并立即保存。账号、观看记录和下载内容不受影响。';

  @override
  String get settingsResetConfirm => '确认恢复';

  @override
  String get settingsResetDone => '已恢复当前平台的默认设置';

  @override
  String get settingsResetFailed => '恢复默认设置失败，请重试';

  @override
  String get settingsSaveFailed => '设置保存失败，请重试';

  @override
  String get settingsLoadFailed => '设置加载失败';

  @override
  String get settingsCategoryAppearance => '外观';

  @override
  String get settingsCategoryCache => '缓存';

  @override
  String get settingsCategoryRecommendation => '推荐流';

  @override
  String get settingsCategoryShortcuts => '快捷键';

  @override
  String get settingsCategoryPlayback => '播放';

  @override
  String get settingsCategoryDanmaku => '弹幕';

  @override
  String get settingsCategorySubtitles => '字幕';

  @override
  String get settingsCategorySponsorBlock => '空降助手';

  @override
  String get settingsCategoryAbout => '关于';

  @override
  String get languageTitle => '语言';

  @override
  String get languageSystem => '系统语言';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageHint => '跟随系统时使用设备语言；设备语言不受支持时使用英文。';

  @override
  String get appearanceSection => '外观';

  @override
  String get orientationTitle => '应用方向';

  @override
  String get orientationPortrait => '竖屏';

  @override
  String get orientationLandscape => '横屏';

  @override
  String get orientationHint =>
      '自动：窄屏移动设备浏览时保持竖屏，其他设备按系统方向或窗口尺寸自适应；竖屏或横屏：固定普通页面方向。播放全屏始终按视频方向自动选择。';

  @override
  String get navModeTitle => '页面导航模式';

  @override
  String get navModeSingle => '单标签页';

  @override
  String get navModeDual => '双标签页';

  @override
  String get navModeMultiple => '多标签页';

  @override
  String get predictiveBackTitle => '预测式返回动画';

  @override
  String get predictiveBackDescription => '返回手势时预览上一页，仅底栏布局生效；关闭后仍可正常返回。';

  @override
  String get closeTabTitle => '关闭标签页（可多选）';

  @override
  String get closeTabMiddleClick => '鼠标中键';

  @override
  String get closeTabRightClick => '鼠标右键';

  @override
  String get closeTabDoubleClick => '鼠标双击';

  @override
  String get closeTabHint => '使用所选方式点击顶部标签页即可关闭该页；固定标签页无法关闭。';

  @override
  String get navModeHint =>
      'Android 和 iOS 默认单标签页，其他平台默认双标签页。单标签页按访问顺序返回，回到播放页时保留状态。双标签页在 Windows 和 macOS 使用独立播放窗口，在 Android 和 iOS 应用内切换浏览与播放。多标签页可保留多个页面。切换模式保留未关闭页面。macOS 切换到双标签页后需重启应用。';

  @override
  String get navBarModeTitle => '导航栏模式';

  @override
  String get navBarModeBottom => '底栏';

  @override
  String get navBarModeSidebar => '侧边栏';

  @override
  String get navBarModeHint => '自动模式根据窗口宽度切换底栏和侧边栏；也可固定使用底栏或侧边栏。';

  @override
  String get featuredEntryTitle => '显示精选入口';

  @override
  String get featuredEntryDescription => '在底栏和侧边栏显示精选入口。';

  @override
  String get sidebarStyleTitle => '侧栏样式';

  @override
  String get sidebarStyleAuto => '随窗口宽度';

  @override
  String get sidebarStyleExpanded => '完整侧栏';

  @override
  String get sidebarStyleCompact => '图标文字上下';

  @override
  String get sidebarStyleHint =>
      '随窗口宽度模式按下方阈值展开。左上角可收放侧栏，移动端横屏时仅在侧栏已收起时显示展开按钮。';

  @override
  String get coverRatioHomeTitle => '首页卡片封面比例';

  @override
  String get coverRatioHomeDescription => '用于首页各子标签、直播和搜索结果中的视频卡与直播卡。';

  @override
  String get coverRatioDynamicTitle => '动态卡片封面比例';

  @override
  String get coverRatioDynamicDescription => '用于「视频动态」的视频卡网格。';

  @override
  String get coverRatioMineTitle => '我的卡片封面比例';

  @override
  String get coverRatioMineDescription =>
      '用于稍后再看、我的收藏、历史记录，以及个人空间和 UP 主空间收藏夹里的视频。';

  @override
  String get playbackSidebarWidthTitle => '播放页右侧栏宽度';

  @override
  String get playbackSidebarWidthUnit => ' 逻辑像素';

  @override
  String get splitLayoutHint => '视频、影视、直播和课程的左右布局共用，默认 380。窗口较窄时会为播放器保留空间。';

  @override
  String get splitVideoTitle => '视频页左右布局样式';

  @override
  String get splitPgcTitle => '番剧页左右布局样式';

  @override
  String get splitCourseTitle => '课程页左右布局样式';

  @override
  String get splitLiveTitle => '直播页左右布局样式';

  @override
  String get splitInfoRight => '信息在右侧';

  @override
  String get splitInfoBelow => '信息在下方';

  @override
  String get splitAutoHint => '进入左右布局后，自动模式会在画面上下留白足够时将信息放到画面下方。';

  @override
  String get defaultFeedTabTitle => '动态页默认标签';

  @override
  String get defaultFeedTabHint =>
      '首次进入动态页时打开所选标签，本次运行内保留手动切换；修改此设置后，下次进入动态页生效。';

  @override
  String get themeTitle => '应用主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get interfaceScaleTitle => '界面缩放';

  @override
  String get interfaceScaleHint => '自动跟随桌面或系统缩放。手动倍率基于平台原有的界面大小。';

  @override
  String get fontTitle => '界面字体';

  @override
  String get fontDouyinSans => '抖音美好体';

  @override
  String get fontSystemDefault => '系统默认';

  @override
  String get fontPreview => '字体预览：哔哩哔哩 BiliSail（哔帆） · Aa 0123456789';

  @override
  String get scrollAnimationTitle => '滚动动画';

  @override
  String get scrollAnimationSpring => '原有弹簧';

  @override
  String get scrollAnimationChromium => 'Chromium 平滑';

  @override
  String get scrollAnimationMultiplatform => '多平台平滑';

  @override
  String get scrollAnimationHint => '用于桌面鼠标滚轮，切换时保留当前滚动位置。';

  @override
  String get chromiumCurveTitle => 'Chromium 动画类型';

  @override
  String get multiplatformHint =>
      'smooth_scroll_multiplatform：基础时长 380 毫秒、距离 2 倍；下方倍率在此基础上调整。';

  @override
  String get scrollDistanceTitle => '滚动距离倍率';

  @override
  String get scrollDurationTitle => '动画时长倍率';

  @override
  String get scrollDurationHint => '默认倍率 1.30；1.00 为原始动画时长。数值越大，过渡越舒缓。只影响鼠标滚轮。';

  @override
  String get scrollResetParameters => '恢复默认滚动参数';

  @override
  String get wheelDampingTitle => '滚轮阻尼比';

  @override
  String get wheelDampingHint =>
      '用于原有弹簧动画，释放滑块后生效，默认 1.30。小于 1 更有弹性，大于 1 收尾更缓和。';

  @override
  String get wheelDampingReset => '恢复默认阻尼比';

  @override
  String get dynamicuiAccountChanged => '账号已变化，请重新打开';

  @override
  String get dynamicuiActionFailedLater => '动态操作失败，请稍后重试';

  @override
  String get dynamicuiActionFailedRetry => '动态操作失败，请重试';

  @override
  String get dynamicuiActionUncertain => '结果暂时无法确认，请核对后再操作，未自动重试。';

  @override
  String get dynamicuiAddImage => '添加图片';

  @override
  String get dynamicuiAddOption => '添加选项';

  @override
  String get dynamicuiAddOptionImage => '添加选项图片';

  @override
  String get dynamicuiAlreadyBlocked => '该UP主已在黑名单';

  @override
  String get dynamicuiArticleLinkCopied => '专栏链接已复制';

  @override
  String get dynamicuiBack => '返回';

  @override
  String get dynamicuiBackToVerify => '返回核对';

  @override
  String get dynamicuiBilibiliEmotes => 'B站表情';

  @override
  String dynamicuiBlockConfirm(String name) {
    return '确定拉黑 $name？';
  }

  @override
  String get dynamicuiBlockUploader => '拉黑该UP主';

  @override
  String get dynamicuiBlockUploaderTitle => '拉黑UP主';

  @override
  String get dynamicuiCannotEditAccount => '当前账号不能编辑该动态';

  @override
  String get dynamicuiCannotOpenLink => '无法打开链接，请稍后重试';

  @override
  String get dynamicuiChangeOptionImage => '更换选项图片';

  @override
  String get dynamicuiCheckPublicVisibility => '检查动态公开可见性';

  @override
  String get dynamicuiChoiceCount => '可选数量';

  @override
  String get dynamicuiChooseDateTime => '选择日期和时间';

  @override
  String get dynamicuiChooseTopic => '选择话题';

  @override
  String get dynamicuiClearDraft => '清空草稿';

  @override
  String get dynamicuiClearSearch => '清除搜索';

  @override
  String get dynamicuiClose => '关闭';

  @override
  String get dynamicuiCloseEdit => '关闭编辑';

  @override
  String get dynamicuiCloseKeepDraft => '关闭并保留草稿';

  @override
  String get dynamicuiClosePoll => '关闭投票';

  @override
  String get dynamicuiCollapse => '收起';

  @override
  String get dynamicuiCommentPermission => '评论权限';

  @override
  String get dynamicuiCommentsClosed => '评论已关闭';

  @override
  String get dynamicuiCommentsClosedPost => '该动态已关闭评论';

  @override
  String get dynamicuiCommentsUnsupported => '该动态暂不支持评论，请在官方页面查看';

  @override
  String get dynamicuiComposerImageLimit => '最多添加18张图片，每张不超过10 MB';

  @override
  String get dynamicuiComposerPublishFailed => '发布失败，草稿已保留，请稍后重试';

  @override
  String get dynamicuiComposerTimeInvalid =>
      '请检查定时发布时间（6分钟至7天）、投票截止或预约时间；附件时间须晚于发布时间。';

  @override
  String get dynamicuiComposerUncertain =>
      '动态或附件的创建结果暂时无法确认，请先核对自己的动态、投票和预约，确认未创建后再继续。';

  @override
  String get dynamicuiConfirm => '确定';

  @override
  String get dynamicuiConfirmNotPublished => '确认未发布';

  @override
  String get dynamicuiConfirmNotSentRetry => '确认未发送并重试';

  @override
  String get dynamicuiConfirmPublishBody =>
      '请先核对自己的动态、投票和直播预约，确认未创建的内容后再继续，避免重复发布。';

  @override
  String get dynamicuiConfirmPublishResult => '确认发布结果';

  @override
  String get dynamicuiCopied => '已复制';

  @override
  String get dynamicuiCopyArticleLink => '复制专栏链接';

  @override
  String get dynamicuiCopyFailed => '复制失败，请重试';

  @override
  String get dynamicuiCopyFailedLater => '复制失败，请稍后重试';

  @override
  String get dynamicuiCopyPostLink => '复制动态链接';

  @override
  String get dynamicuiCopyPostText => '复制动态正文';

  @override
  String get dynamicuiCrop => '裁剪';

  @override
  String get dynamicuiCropApply => '应用裁剪';

  @override
  String get dynamicuiCropCancel => '取消裁剪';

  @override
  String get dynamicuiCropFailed => '无法裁剪这张图片，原图已保留';

  @override
  String get dynamicuiCropHint => '拖动选择需要保留的区域';

  @override
  String get dynamicuiCropTooLarge => '裁剪后的图片超过10 MB，请选择更小的区域';

  @override
  String get dynamicuiDeleteConfirm => '确定删除这条动态？删除后无法恢复。';

  @override
  String dynamicuiDeleteOption(int index) {
    return '删除选项$index';
  }

  @override
  String get dynamicuiDeletePost => '删除动态';

  @override
  String get dynamicuiDescriptionOptional => '补充说明（选填）';

  @override
  String get dynamicuiDetailInvalidAddress => '动态地址无效';

  @override
  String get dynamicuiDetailLoadFailed => '动态加载失败，请稍后再试';

  @override
  String get dynamicuiDetailLoading => '正在加载动态…';

  @override
  String get dynamicuiEditPost => '编辑动态';

  @override
  String get dynamicuiEditSaved => '动态修改已保存';

  @override
  String get dynamicuiEditUnavailable => '编辑服务暂不可用';

  @override
  String get dynamicuiEditUnsupported => '该动态包含尚不支持编辑的内容，请用官方客户端编辑';

  @override
  String get dynamicuiEmotesEmpty => '暂无可用表情';

  @override
  String get dynamicuiEmotesLoadFailed => '表情加载失败，请重试';

  @override
  String get dynamicuiExpandFull => '展开全文';

  @override
  String get dynamicuiGuardLive => '大航海直播';

  @override
  String get dynamicuiHour => '小时';

  @override
  String get dynamicuiIdentityMismatch => '动态身份不匹配';

  @override
  String dynamicuiImageCountHint(int count) {
    return '$count/18 张 · 点击预览或裁剪';
  }

  @override
  String get dynamicuiImagePoll => '图片投票';

  @override
  String get dynamicuiImagePreview => '图片预览';

  @override
  String get dynamicuiImagePreviewFailed => '图片无法预览';

  @override
  String get dynamicuiImageReadFailed => '无法读取图片，请重新选择';

  @override
  String get dynamicuiImageReadFailedShort => '无法读取图片';

  @override
  String get dynamicuiInsertEmoji => '插入表情';

  @override
  String get dynamicuiInteractionSettings => '互动设置';

  @override
  String get dynamicuiKeptLiveReservation => '已保留原直播预约';

  @override
  String get dynamicuiKindArticle => '专栏';

  @override
  String get dynamicuiKindCommon => '相关内容';

  @override
  String get dynamicuiKindCourse => '课程';

  @override
  String get dynamicuiKindGoods => '商品';

  @override
  String get dynamicuiKindLottery => '抽奖';

  @override
  String get dynamicuiKindMatch => '赛事';

  @override
  String get dynamicuiKindMedialist => '收藏列表';

  @override
  String get dynamicuiKindMusic => '音乐';

  @override
  String get dynamicuiKindPgc => '影视';

  @override
  String get dynamicuiKindReservation => '预约';

  @override
  String get dynamicuiKindSeason => '合集';

  @override
  String get dynamicuiKindUgc => '相关视频';

  @override
  String get dynamicuiKindUnknown => '更多内容';

  @override
  String get dynamicuiLikePost => '点赞动态';

  @override
  String get dynamicuiLikeUncertainRefresh => '点赞结果未确认，刷新状态';

  @override
  String get dynamicuiLiveReservation => '直播预约';

  @override
  String dynamicuiLiveStartTime(String time) {
    return '开播时间 $time';
  }

  @override
  String get dynamicuiLoadFailedRetry => '加载失败，重试';

  @override
  String dynamicuiLocalTime(String time) {
    return '本地时间 $time';
  }

  @override
  String get dynamicuiLocksNotice => '部分操作结果待核对，已阻止重复提交。请先刷新动态并核对已发布内容。';

  @override
  String get dynamicuiLoginRequired => '请先登录后操作';

  @override
  String get dynamicuiLoginToBlock => '请先登录后拉黑';

  @override
  String get dynamicuiLoginToPublish => '请先登录后发布动态';

  @override
  String get dynamicuiLoginToReport => '请先登录后举报';

  @override
  String get dynamicuiLoginToRepost => '登录后转发';

  @override
  String get dynamicuiManagementUnavailable => '动态管理服务暂不可用';

  @override
  String get dynamicuiManagementUncertain => '操作结果未确认，请核对后再操作，未自动重试。';

  @override
  String get dynamicuiManageTempBlocks => '管理临时屏蔽';

  @override
  String get dynamicuiMentionUser => '@用户';

  @override
  String get dynamicuiMinute => '分钟';

  @override
  String get dynamicuiMorePostActions => '更多动态操作';

  @override
  String get dynamicuiMoreRepostsHint => '更多转发内容请在原动态查看';

  @override
  String get dynamicuiMoveEarlier => '前移';

  @override
  String get dynamicuiMoveLater => '后移';

  @override
  String get dynamicuiNoTempBlockedUploaders => '没有临时屏蔽的UP主';

  @override
  String dynamicuiOptionLabel(int index) {
    return '选项$index';
  }

  @override
  String get dynamicuiOriginalUnavailable => '原动态已不可用';

  @override
  String get dynamicuiPinned => '置顶';

  @override
  String get dynamicuiPinPost => '置顶动态';

  @override
  String get dynamicuiPinUpdated => '置顶设置已更新';

  @override
  String get dynamicuiPoll => '投票';

  @override
  String get dynamicuiPollAnonymous => '匿名投票';

  @override
  String dynamicuiPollAttachment(String title) {
    return '投票：$title';
  }

  @override
  String dynamicuiPollChoiceLimit(int count) {
    return '最多选$count项';
  }

  @override
  String get dynamicuiPollConfirmBody => '刷新后尚未查到已投记录。请确认这次投票没有成功，再解除重试限制。';

  @override
  String get dynamicuiPollConfirmNotVoted => '确认未投票';

  @override
  String get dynamicuiPollConfirmNotVotedChecked => '已核对，确认未投票';

  @override
  String get dynamicuiPollConfirmTitle => '确认投票结果';

  @override
  String dynamicuiPollDeadline(String time) {
    return '截止时间 $time';
  }

  @override
  String get dynamicuiPollDetail => '投票详情';

  @override
  String get dynamicuiPollEnded => '已结束';

  @override
  String dynamicuiPollEndsAt(String time) {
    return '截止 $time';
  }

  @override
  String get dynamicuiPollFailed => '投票加载或提交失败，请稍后重试';

  @override
  String get dynamicuiPollFolloweeVotes => '关注的人的投票';

  @override
  String get dynamicuiPollInvalid => '请填写标题和2至20个完整选项，截止时间须在未来90天内';

  @override
  String get dynamicuiPollKeepChecking => '继续核对';

  @override
  String get dynamicuiPollLoginToVote => '登录后投票';

  @override
  String dynamicuiPollMaxChoices(int count) {
    return '最多选择$count项';
  }

  @override
  String get dynamicuiPollMismatch => '投票信息不匹配';

  @override
  String dynamicuiPollParticipants(int count) {
    return '$count人参与';
  }

  @override
  String get dynamicuiPollRefresh => '刷新投票';

  @override
  String get dynamicuiPollSave => '保存投票';

  @override
  String get dynamicuiPollShowRatio => '显示比例';

  @override
  String get dynamicuiPollSingleChoice => '单选';

  @override
  String get dynamicuiPollSuccess => '投票成功';

  @override
  String get dynamicuiPollTitleLabel => '投票标题';

  @override
  String get dynamicuiPollUnavailable => '投票服务暂不可用';

  @override
  String get dynamicuiPollUncertain => '投票结果暂时无法确认，请刷新核对后再操作。';

  @override
  String get dynamicuiPollVoted => '已投票';

  @override
  String dynamicuiPollVotes(int count, String percent) {
    return '$count票 · $percent%';
  }

  @override
  String get dynamicuiPollVoting => '投票中…';

  @override
  String get dynamicuiPostActions => '动态操作';

  @override
  String get dynamicuiPostDeleted => '动态已删除';

  @override
  String get dynamicuiPostImageSaved => '动态图片已保存';

  @override
  String get dynamicuiPostImageSaveFailed => '无法保存动态图片，请稍后重试或复制动态链接';

  @override
  String get dynamicuiPostLinkCopied => '动态链接已复制';

  @override
  String get dynamicuiPostReasonAbuse => '人身攻击';

  @override
  String get dynamicuiPostReasonFalseInfo => '虚假不实信息';

  @override
  String get dynamicuiPostReasonFlameWar => '引战';

  @override
  String get dynamicuiPostReasonIllegal => '违法信息';

  @override
  String get dynamicuiPostReasonIllegalLink => '违法信息外链';

  @override
  String get dynamicuiPostReasonOther => '其他（请填写说明）';

  @override
  String get dynamicuiPostReasonPoliticalRumor => '涉政谣言';

  @override
  String get dynamicuiPostReasonSocialRumor => '涉社会事件谣言';

  @override
  String get dynamicuiPostReasonSpam => '垃圾广告';

  @override
  String get dynamicuiPostStateRefreshed => '动态状态已刷新';

  @override
  String get dynamicuiPostSubmitted => '动态已提交';

  @override
  String get dynamicuiProcessing => '处理中…';

  @override
  String get dynamicuiPublicNotVisible => '游客暂时不能读取这条动态；仅自己可见或内容审核等情况也可能产生此结果。';

  @override
  String get dynamicuiPublicVisibility => '动态公开可见性';

  @override
  String get dynamicuiPublicVisible => '游客可以读取这条动态。';

  @override
  String get dynamicuiPublish => '发布';

  @override
  String get dynamicuiPublishing => '正在发布…';

  @override
  String get dynamicuiPublishingShort => '发布中…';

  @override
  String get dynamicuiPublishPost => '发布动态';

  @override
  String get dynamicuiReadFullArticle => '阅读全文';

  @override
  String get dynamicuiReadingBlocklist => '正在读取黑名单状态…';

  @override
  String get dynamicuiReasonAds => '广告';

  @override
  String get dynamicuiReasonOther => '其他问题';

  @override
  String get dynamicuiReasonPorn => '色情';

  @override
  String get dynamicuiRefreshPostState => '刷新动态状态';

  @override
  String get dynamicuiRefreshReservationState => '刷新预约状态';

  @override
  String get dynamicuiRefreshSettings => '刷新设置';

  @override
  String get dynamicuiRefreshStatus => '刷新状态';

  @override
  String dynamicuiRemoveAttachment(String title) {
    return '移除$title';
  }

  @override
  String dynamicuiRemoveExistingImage(int index) {
    return '移除已有图片$index';
  }

  @override
  String dynamicuiRemoveImage(int index) {
    return '移除图片$index';
  }

  @override
  String dynamicuiReorderImage(int index) {
    return '调整图片$index顺序';
  }

  @override
  String get dynamicuiReplyAllow => '允许评论';

  @override
  String get dynamicuiReplyClose => '关闭评论';

  @override
  String get dynamicuiReplySelected => '精选评论';

  @override
  String get dynamicuiReport => '举报';

  @override
  String get dynamicuiReportDetail => '补充说明';

  @override
  String get dynamicuiReportDetailOptional => '补充说明（可选）';

  @override
  String get dynamicuiReportDetailRequired => '请填写举报说明';

  @override
  String get dynamicuiReported => '已举报';

  @override
  String get dynamicuiReportLocked => '举报已提交或结果未确认，请勿重复举报。';

  @override
  String get dynamicuiReportPost => '举报动态';

  @override
  String get dynamicuiReportReason => '举报理由';

  @override
  String get dynamicuiReportSubmitted => '举报已提交';

  @override
  String get dynamicuiRepostAcknowledge => '我已核对结果，允许再次转发';

  @override
  String get dynamicuiRepostArticle => '转发专栏';

  @override
  String get dynamicuiReposted => '动态已转发';

  @override
  String get dynamicuiRepostForbidden => '该动态禁止转发';

  @override
  String get dynamicuiReposting => '正在转发…';

  @override
  String get dynamicuiRepostPost => '转发动态';

  @override
  String get dynamicuiRepostReasonHint => '说说转发的理由（可选）';

  @override
  String get dynamicuiRequestCancelled => '请求已取消';

  @override
  String dynamicuiReservationAttachment(String title) {
    return '直播预约：$title';
  }

  @override
  String get dynamicuiReservationFailed => '预约操作失败，请稍后重试';

  @override
  String get dynamicuiReservationHint => '点击发布时创建预约；请确认账号拥有对应直播权限。';

  @override
  String get dynamicuiReservationInvalid => '请填写标题，并选择未来90天内的开播时间';

  @override
  String get dynamicuiReservationSave => '保存预约';

  @override
  String get dynamicuiReservationStateUnknown => '暂时无法确认预约状态，请稍后刷新';

  @override
  String get dynamicuiReservationTitleLabel => '预约标题';

  @override
  String get dynamicuiReservationUncertain => '预约结果暂时无法确认，请刷新状态后再操作，未自动重试。';

  @override
  String dynamicuiReservedCount(int count) {
    return '$count人预约';
  }

  @override
  String get dynamicuiRestoreVisible => '恢复显示';

  @override
  String get dynamicuiRetry => '重试';

  @override
  String get dynamicuiSaveChanges => '保存修改';

  @override
  String get dynamicuiSaveImage => '保存图片';

  @override
  String get dynamicuiSavePost => '保存动态';

  @override
  String get dynamicuiSaving => '保存中…';

  @override
  String dynamicuiScheduledAt(String time) {
    return '定时 $time';
  }

  @override
  String get dynamicuiSchedulePublish => '定时发布';

  @override
  String get dynamicuiScheduleRange => '请选择6分钟后至7天内的时间';

  @override
  String get dynamicuiSearchTopic => '搜索话题';

  @override
  String get dynamicuiSearchUser => '搜索用户';

  @override
  String get dynamicuiSelectedComments => '评论精选';

  @override
  String get dynamicuiSentToMessage => '已发送至消息';

  @override
  String get dynamicuiServiceUnavailable => '动态服务暂不可用';

  @override
  String dynamicuiShareConfirmArticle(String name) {
    return '发送这条专栏给 $name？';
  }

  @override
  String dynamicuiShareConfirmPost(String name) {
    return '发送这条动态给 $name？';
  }

  @override
  String get dynamicuiSharePost => '分享动态';

  @override
  String dynamicuiShareRetryArticle(String name) {
    return '上一次发送给 $name 的结果未确认。请先核对该会话，确认这条专栏未发送后再试。';
  }

  @override
  String dynamicuiShareRetryPost(String name) {
    return '上一次发送给 $name 的结果未确认。请先核对该会话，确认这条动态未发送后再试。';
  }

  @override
  String get dynamicuiShareToMessage => '分享至消息';

  @override
  String get dynamicuiSignedOutDraftCleared => '账号已退出，草稿已清空，请重新登录。';

  @override
  String get dynamicuiSubmitReport => '提交举报';

  @override
  String get dynamicuiSubmitting => '提交中…';

  @override
  String get dynamicuiTempBlocksRestoreHint => '重新启动或切换账号后恢复。';

  @override
  String get dynamicuiTempBlockUploader => '临时屏蔽该UP主';

  @override
  String get dynamicuiTemporaryBlockedUploaders => '临时屏蔽的UP主';

  @override
  String get dynamicuiTextHint => '分享新鲜事…';

  @override
  String get dynamicuiTitleHint => '标题（选填，最多20字）';

  @override
  String get dynamicuiTopic => '话题';

  @override
  String get dynamicuiTopicActionFailed => '操作失败，请稍后重试';

  @override
  String get dynamicuiTopicActions => '话题操作';

  @override
  String get dynamicuiTopicCreator => '话题发起人';

  @override
  String get dynamicuiTopicFavorite => '收藏';

  @override
  String get dynamicuiTopicFavoriteUncertain => '收藏结果暂未确认，请刷新话题后核对。';

  @override
  String get dynamicuiTopicFoldedFailed => '折叠内容加载失败，请重试';

  @override
  String get dynamicuiTopicIdentityMismatch => '话题身份不匹配';

  @override
  String get dynamicuiTopicInvalidAddress => '话题地址无效';

  @override
  String get dynamicuiTopicJoin => '参与话题';

  @override
  String get dynamicuiTopicLimitReached => '已显示500条动态，可刷新查看';

  @override
  String get dynamicuiTopicLoadFailed => '话题加载失败，请重试';

  @override
  String get dynamicuiTopicLoadFailedShort => '话题加载失败';

  @override
  String get dynamicuiTopicLoadMore => '加载更多动态';

  @override
  String get dynamicuiTopicNoMore => '没有更多动态了';

  @override
  String get dynamicuiTopicNoNewPosts => '没有新的动态，请刷新或重试';

  @override
  String get dynamicuiTopicNoPosts => '话题下暂时没有动态';

  @override
  String get dynamicuiTopicNotFound => '没有找到话题';

  @override
  String get dynamicuiTopicPagingStalled => '话题分页没有前进，请重试';

  @override
  String get dynamicuiTopicReasonFlameWar => '话题引战';

  @override
  String get dynamicuiTopicReasonViolation => '违规话题';

  @override
  String get dynamicuiTopicRefresh => '刷新话题';

  @override
  String get dynamicuiTopicReportTitle => '举报话题';

  @override
  String get dynamicuiTopicReportUncertain => '举报结果暂未确认，请勿重复提交。';

  @override
  String get dynamicuiTopicServiceUnavailable => '话题服务暂不可用';

  @override
  String dynamicuiTopicStartedBy(String name) {
    return '$name 发起';
  }

  @override
  String dynamicuiTopicStats(String views, String discuss) {
    return '$views浏览 · $discuss讨论';
  }

  @override
  String get dynamicuiTopicSubmitFailed => '提交失败，请检查登录状态后重试';

  @override
  String get dynamicuiTopicUnfavorite => '取消收藏';

  @override
  String get dynamicuiUnlikePost => '取消点赞动态';

  @override
  String get dynamicuiUnpin => '取消置顶';

  @override
  String dynamicuiUploadedPublishing(int uploaded, int total) {
    return '已上传 $uploaded/$total 张图片，正在发布…';
  }

  @override
  String get dynamicuiUploaderBlocked => '该UP主已临时屏蔽';

  @override
  String get dynamicuiUserNotFound => '没有找到用户';

  @override
  String get dynamicuiVerifyPublishResult => '核对发布结果';

  @override
  String dynamicuiVideoStats(String plays, String danmaku) {
    return '$plays播放 · $danmaku弹幕';
  }

  @override
  String get dynamicuiViewComments => '查看评论';

  @override
  String get dynamicuiViewPostDetail => '查看动态详情';

  @override
  String get dynamicuiViewPostImage => '查看动态图片';

  @override
  String dynamicuiViewTopic(String name) {
    return '查看话题 $name';
  }

  @override
  String get dynamicuiVisibility => '可见范围';

  @override
  String get dynamicuiVisibilityUpdated => '可见范围已更新';

  @override
  String get dynamicuiVisibleEveryone => '所有人可见';

  @override
  String get dynamicuiVisibleOnlyMe => '仅自己可见';

  @override
  String get downloadErrIndexInitFailed => '下载索引初始化失败';

  @override
  String get downloadErrFolderPickerUnavailable => '文件夹选择不可用';

  @override
  String get downloadErrServiceNotInitialized => '下载服务尚未初始化';

  @override
  String get downloadErrOfflineNotFound => '离线下载不存在';

  @override
  String get downloadErrPublicLocationUnavailable => '公共下载位置不可用，请重新授权或连接存储设备';

  @override
  String get downloadErrFolderInfoInvalid => '文件夹信息无效';

  @override
  String get downloadErrFolderUnreadable => '无法读取文件夹';

  @override
  String get downloadErrPickPublicLocationFirst => '请先选择公共下载保存位置';

  @override
  String get downloadErrSaveCancelled => '保存已取消';

  @override
  String get downloadErrBackgroundUnavailable => '后台下载服务不可用';

  @override
  String get downloadErrBackgroundNotAllowed => '系统未允许后台下载，请回到应用后重试';

  @override
  String get downloadErrBackgroundResponseInvalid => '后台下载响应无效';

  @override
  String get downloadErrCancelled => '下载已取消';

  @override
  String get downloadErrBackgroundTempUnavailable => '后台下载临时文件不可用';

  @override
  String get downloadErrBackgroundRequestInvalid => '后台下载请求或响应无效';

  @override
  String get downloadMuxCancelled => '合并已取消';

  @override
  String get downloadMuxTimeout => '合并超时，请重试';

  @override
  String get downloadMuxUnavailable => '当前无法合并音视频';

  @override
  String get downloadMuxInputInvalid => '音视频格式不支持或文件不完整';

  @override
  String get downloadMuxVerificationFailed => '合并文件校验失败，原分轨已保留';

  @override
  String get downloadMuxWriteFailed => '合并文件写入失败，请检查剩余空间';

  @override
  String get downloadMuxFailed => '合并失败，原分轨已保留，可重试';

  @override
  String get downloadErrNoMediaUrl => '没有可用的媒体下载地址';

  @override
  String get downloadErrTimeLimit => '下载超过时间限制';

  @override
  String downloadErrMediaUrlExpired(String status) {
    return '媒体地址已失效（HTTP $status）';
  }

  @override
  String downloadErrMediaDownloadHttp(String status) {
    return '媒体下载失败（HTTP $status）';
  }

  @override
  String get downloadErrResumeRangeInvalid => '媒体续传范围无效';

  @override
  String get downloadErrResponseLengthMissing => '媒体响应缺少有效长度';

  @override
  String get downloadErrResponseLengthMismatch => '媒体响应长度不符';

  @override
  String get downloadErrResponseTooLong => '媒体响应超过声明长度';

  @override
  String get downloadErrResponseEndedEarly => '媒体响应提前结束';

  @override
  String get downloadErrSegmentValidatorMissing => '媒体分段响应缺少续传校验标识';

  @override
  String get downloadErrMediaTimeout => '媒体下载超时';

  @override
  String get downloadErrConnectionInterrupted => '媒体连接中断';

  @override
  String get downloadErrConnectionFailed => '媒体连接失败';

  @override
  String get downloadErrMediaDownloadFailed => '媒体下载失败';

  @override
  String get downloadErrExtrasTooLarge => '离线附属内容超过容量限制';

  @override
  String get downloadErrOfflineVideoUnreadable => '离线视频文件不存在或无法读取';

  @override
  String get downloadErrOfflineAudioUnreadable => '离线音频文件不存在或无法读取';

  @override
  String get downloadErrAppDirUnavailable => '应用下载目录不存在或无法访问';

  @override
  String get downloadErrDirCreateFailed => '无法访问或创建下载目录';

  @override
  String get downloadErrDirUnavailable => '下载目录不存在或无法访问';

  @override
  String get downloadErrMediaLengthIncomplete => '媒体文件长度不完整';

  @override
  String get downloadErrPreviewOnly => '当前账号仅能播放试看片段，无法下载完整剧集';

  @override
  String get downloadErrNoAudioTrack => '当前没有可下载的音频轨道';

  @override
  String get downloadErrQualityUnavailable => '所选画质或视频编码当前不可用';

  @override
  String downloadWarnCoverInfoFailed(String reason) {
    return '封面信息获取失败：$reason';
  }

  @override
  String downloadWarnCoverSaveFailed(String reason) {
    return '封面保存失败：$reason';
  }

  @override
  String get downloadWarnSubtitleTracksCapped => '字幕轨道超过 16 条，仅保存前 16 条';

  @override
  String downloadWarnSubtitleTooLarge(String label) {
    return '字幕内容超过离线保存上限，已跳过「$label」';
  }

  @override
  String downloadWarnSubtitleSaveFailed(String label, String reason) {
    return '字幕「$label」保存失败：$reason';
  }

  @override
  String downloadWarnSubtitleListFailed(String reason) {
    return '字幕列表获取失败：$reason';
  }

  @override
  String get downloadWarnDanmakuSegmentsCapped => '视频弹幕超过 120 段，仅保存前 120 段';

  @override
  String downloadWarnDanmakuSegmentTooMany(int segment) {
    return '第 $segment 段弹幕超过 6000 条，仅保存前 6000 条';
  }

  @override
  String downloadWarnDanmakuLongSkipped(int segment) {
    return '第 $segment 段存在过长弹幕，已跳过';
  }

  @override
  String get downloadWarnDanmakuCapacity => '弹幕超过离线保存容量上限，后续弹幕未保存';

  @override
  String get downloadWarnDanmakuCapped => '弹幕超过 60000 条，仅保存前 60000 条';

  @override
  String downloadWarnDanmakuSegmentFailed(int segment, String reason) {
    return '第 $segment 段弹幕获取失败：$reason';
  }

  @override
  String get downloadErrContentFormat => '网络或内容格式异常';

  @override
  String get downloadErrCoverUrlInvalid => '封面地址无效';

  @override
  String get downloadErrCoverResponseInvalid => '封面响应无效或超过 4 MiB';

  @override
  String get downloadErrCoverTooLarge => '封面超过 4 MiB';

  @override
  String get downloadErrCoverTimeout => '封面读取超时';

  @override
  String get downloadErrCoverRedirects => '封面重定向次数过多';

  @override
  String get downloadErrPublicOpenUnsupported => '当前平台不能打开此公共下载';

  @override
  String get downloadErrOfflineFileUnreadable => '离线文件不存在或无法读取';

  @override
  String get downloadErrOfflineDirUnavailable => '离线目录不可用';

  @override
  String get downloadErrServiceClosed => '下载服务已关闭';

  @override
  String get downloadErrMergeUnavailableChooseSeparate => '当前无法合并音视频，请选择分轨保存';

  @override
  String get downloadErrQueueLimit => '下载队列最多保留 500 项';

  @override
  String get downloadErrTrackUnavailable => '所选画质或音视频轨道不可用';

  @override
  String get downloadErrRefreshedTrackUnavailable => '刷新后所选轨道不可用';

  @override
  String get downloadErrIndexWriteFailed => '下载索引写入失败';

  @override
  String get downloadErrFileIoFailed => '离线文件读写失败';

  @override
  String get downloadErrGeneric => '下载失败，请重试';

  @override
  String get downloadErrMediaFileUnreadable => '媒体文件不存在或无法读取';

  @override
  String downloadWarnExtrasFailedWith(String reason) {
    return '附属内容下载失败：$reason';
  }

  @override
  String get downloadWarnExtrasFailed => '附属内容下载失败';

  @override
  String get downloadErrPublicDeleteUnsupported => '当前平台不能删除公共下载';

  @override
  String get downloadErrIndexSwitchFailed => '下载索引切换失败';

  @override
  String get downloadErrAccountSwitched => '账号已切换';

  @override
  String get downloadFolderAccessRequired => '需要文件访问权限才能选择和保存下载。请允许访问后重试。';

  @override
  String get downloadFolderReadFailed => '无法读取文件夹，请重试';

  @override
  String get downloadFolderSaveFailed => '无法保存到此文件夹，请重试';

  @override
  String get downloadFolderDialogTitle => '选择下载文件夹';

  @override
  String get downloadFolderParent => '上一级';

  @override
  String get downloadFolderChooseLocation => '选择存储位置';

  @override
  String get downloadFolderReauthorize => '重新授权';

  @override
  String get downloadFolderReload => '重新加载';

  @override
  String get downloadFolderNoStorage => '没有可用的存储设备';

  @override
  String get downloadFolderEmpty => '此文件夹中没有子文件夹';

  @override
  String get downloadFolderTruncated => '子文件夹过多，仅显示前 2000 项。';

  @override
  String get downloadFolderAffectsNewOnly => '仅影响之后新增的任务。';

  @override
  String get downloadFolderChooseThis => '选择此文件夹';

  @override
  String get downloadDialogNoVideoTrack => '当前分集没有可下载的视频轨道';

  @override
  String get downloadDialogNoAudioTrack => '当前分集没有可下载的音频轨道';

  @override
  String get downloadDialogOptionsFailed => '读取下载选项失败，请重试';

  @override
  String get downloadDialogAccountChanged => '账号已变化，请重新打开下载窗口';

  @override
  String downloadDialogAdded(int count) {
    return '已添加 $count 项下载任务';
  }

  @override
  String get downloadDialogAddFailed => '添加任务失败，请重试';

  @override
  String get downloadDialogTitle => '下载视频';

  @override
  String downloadDialogSelectHint(int selected, int total) {
    return '选择分 P 或剧集 · 已选 $selected / $total';
  }

  @override
  String get downloadDialogSelectAll => '全选';

  @override
  String get downloadDialogClear => '清空';

  @override
  String downloadEpisodeNumber(String number) {
    return '第 $number 集';
  }

  @override
  String get downloadDialogNotDownloadable => '不可下载';

  @override
  String get downloadDialogLoadingOptions => '正在读取可用画质和音质…';

  @override
  String get downloadDialogQuality => '画质';

  @override
  String get downloadDialogCodec => '视频编码';

  @override
  String get downloadDialogAudioQuality => '音质';

  @override
  String get downloadDialogAudioFallbackHint => '其他分集缺少所选音质时会自动选择可用档位';

  @override
  String get downloadDialogOutput => '保存格式';

  @override
  String get downloadDialogMergeHint => '保留原画质，字幕和弹幕单独保存';

  @override
  String get downloadDialogMergeUnavailableHint => '当前无法合并，可分轨保存';

  @override
  String get downloadDialogSaveDanmaku => '保存弹幕';

  @override
  String get downloadDialogSaveSubtitles => '保存字幕';

  @override
  String get downloadDialogReloadOptions => '重新读取下载选项';

  @override
  String get downloadDialogAdding => '添加中…';

  @override
  String get downloadDialogStart => '开始下载';

  @override
  String get downloadOutputSeparate => '音视频分轨';

  @override
  String get downloadOutputMp4 => '合并 MP4';

  @override
  String get downloadOutputMkv => '合并 MKV';

  @override
  String get downloadCategoryAll => '全部';

  @override
  String get downloadCategoryVideo => '视频';

  @override
  String get downloadCategoryBangumi => '番剧';

  @override
  String get downloadCategoryGuochuang => '国创';

  @override
  String get downloadCategoryCinema => '影视';

  @override
  String get downloadGroupSeason => '本季剧集';

  @override
  String get downloadGroupCollection => '视频合集';

  @override
  String get downloadGroupVideo => '视频分 P';

  @override
  String downloadCountEpisodes(int count) {
    return '$count 集';
  }

  @override
  String downloadCountCollection(int posts, int parts) {
    return '$posts 个投稿 · $parts P';
  }

  @override
  String downloadCountParts(int count) {
    return '$count P';
  }

  @override
  String get downloadCountOneVideo => '1 个视频';

  @override
  String get downloadDolbyVision => '杜比视界';

  @override
  String get downloadQuality1080p60 => '1080P 60帧';

  @override
  String get downloadQuality720p60 => '720P 60帧';

  @override
  String downloadQualityFallback(int quality) {
    return '画质 $quality';
  }

  @override
  String get downloadNoticeFailed => '操作失败，请重试';

  @override
  String get downloadScreenRefresh => '刷新下载';

  @override
  String get downloadScreenSettings => '下载设置';

  @override
  String get downloadTabCompleted => '已完成';

  @override
  String get downloadTabQueue => '队列';

  @override
  String get downloadSearchHint => '搜索标题或分集';

  @override
  String get downloadPauseAll => '全部暂停';

  @override
  String get downloadResumeAll => '全部继续';

  @override
  String get downloadEmptyNoMatch => '没有匹配的下载任务';

  @override
  String get downloadEmptyNoCompleted => '还没有已完成的下载';

  @override
  String downloadEmptyNoCompletedCategory(String category) {
    return '还没有已完成的$category下载';
  }

  @override
  String get downloadEmptyNone => '还没有下载任务';

  @override
  String downloadTransferred(String bytes) {
    return '已传输 $bytes';
  }

  @override
  String get downloadStatusQueued => '等待下载';

  @override
  String get downloadStatusResolving => '解析中';

  @override
  String get downloadStatusDownloading => '下载中';

  @override
  String get downloadStatusVerifying => '正在保存';

  @override
  String get downloadStatusMuxing => '合并中';

  @override
  String get downloadStatusPaused => '已暂停';

  @override
  String get downloadStatusFailed => '下载失败';

  @override
  String get downloadStatusCompleted => '已完成';

  @override
  String get downloadActionPlay => '播放';

  @override
  String get downloadActionPause => '暂停';

  @override
  String get downloadActionRetry => '重试';

  @override
  String get downloadActionResume => '继续';

  @override
  String get downloadActionOpenFolder => '打开目录';

  @override
  String get downloadActionDeleteTask => '删除任务';

  @override
  String downloadWarningPrefix(String warning) {
    return '提示：$warning';
  }

  @override
  String get downloadDeleteTitle => '删除下载任务';

  @override
  String get downloadDeleteFilesToo => '同时删除已下载文件';

  @override
  String get downloadSettingsAbsolutePath => '请输入绝对路径';

  @override
  String get downloadSettingsSaveFailed => '保存失败，请重试';

  @override
  String get downloadSettingsConcurrency => '同时下载任务数';

  @override
  String get downloadSettingsPublicLocation => '公共下载位置（更改仅影响新任务）';

  @override
  String get downloadSettingsDefaultLocationHint =>
      '默认保存在应用文档目录的离线文件夹。目录变更只影响之后新增的任务。';

  @override
  String get downloadSettingsCustomDirectory => '自定义下载目录';

  @override
  String get downloadSettingsCustomDirectoryHint => '留空使用默认目录';

  @override
  String get downloadSettingsSaving => '保存中…';

  @override
  String get downloadSettingsSave => '保存';

  @override
  String get downloadLocalLabel => '本地';

  @override
  String get downloadSummaryCollapse => '收起简介';

  @override
  String get downloadSummaryExpand => '展开简介';

  @override
  String downloadOfflineExtrasWarning(String warning) {
    return '离线附属内容提示：$warning';
  }

  @override
  String get downloadUnsectioned => '未分区';

  @override
  String get downloadBackToDownloads => '返回下载';

  @override
  String get downloadAllDownloads => '全部下载';

  @override
  String downloadGroupDownloaded(String count) {
    return '已下载 $count';
  }

  @override
  String downloadGroupDownloadedWithTitle(String title, String count) {
    return '$title · 已下载 $count';
  }

  @override
  String get downloadNowPlaying => '正在播放';

  @override
  String downloadLocalVersionsTooltip(int count) {
    return '$count 个本地版本';
  }

  @override
  String downloadVersionsCount(int count) {
    return '$count 个版本';
  }

  @override
  String get downloadLocalFileUnavailable => '本地文件不可用';

  @override
  String get downloadOpeningLocal => '正在打开本地文件…';

  @override
  String get downloadOfflineUnavailable => '这项离线下载已不可用，可能已删除或切换了账号';

  @override
  String get downloadInfoCollapse => '收起离线信息';

  @override
  String get downloadInfoExpand => '展开离线信息';

  @override
  String get inboxErrWriteUncertainRetry => '操作结果尚未确认，请刷新核对后再决定是否重试';

  @override
  String get inboxErrWriteIncomplete => '操作未完成，请刷新核对后再操作';

  @override
  String get inboxErrCenterLoadFailed => '消息功能加载失败，请重试';

  @override
  String get inboxSettingsSaved => '设置已保存';

  @override
  String inboxWordInvalid(int length, int limit) {
    return '请输入不重复的屏蔽词，最多 $length 字、$limit 个';
  }

  @override
  String get inboxWordAdded => '已添加屏蔽词';

  @override
  String get inboxWordRemoved => '已删除屏蔽词';

  @override
  String get inboxBlacklistRemoved => '已移出黑名单';

  @override
  String get inboxContentPushSaved => '内容推送设置已保存';

  @override
  String get inboxBlacklistAdded => '已加入黑名单';

  @override
  String get inboxReportSubmitted => '举报已提交';

  @override
  String inboxMarkReadAll(int count) {
    return '已将 $count 个已加载私信会话标为已读';
  }

  @override
  String inboxMarkReadPartialUncertain(int acknowledged, int requested) {
    return '已确认 $acknowledged/$requested 个会话已读，已停止后续操作。最后一次操作结果尚未确认，请刷新核对。';
  }

  @override
  String inboxMarkReadPartial(int acknowledged, int requested) {
    return '已确认 $acknowledged/$requested 个会话已读，已停止后续操作。请刷新核对后再操作。';
  }

  @override
  String inboxClearAll(int count) {
    return '已移除 $count 个已确认的会话';
  }

  @override
  String inboxClearPartialUncertain(int removed, int requested) {
    return '已确认移除 $removed/$requested 个会话，已停止后续操作。最后一次操作结果尚未确认，请刷新核对。';
  }

  @override
  String inboxClearPartial(int removed, int requested) {
    return '已确认移除 $removed/$requested 个会话，已停止后续操作。请刷新核对后再操作。';
  }

  @override
  String get inboxErrLoadFailed => '消息加载失败，请重试';

  @override
  String get inboxErrWriteIncompleteRetry => '操作未完成，请刷新核对后再重试';

  @override
  String inboxUserFallback(String id) {
    return '用户 $id';
  }

  @override
  String get inboxEmotesEmpty => '暂无可用表情';

  @override
  String get inboxMessageLengthInvalid => '请输入 1–1000 字的消息';

  @override
  String get inboxConversationRemoved => '已移除会话';

  @override
  String get inboxConversationPinned => '已置顶会话';

  @override
  String get inboxConversationUnpinned => '已取消置顶';

  @override
  String get inboxMuteOn => '已开启免打扰';

  @override
  String get inboxMuteOff => '已关闭免打扰';

  @override
  String get inboxSent => '已发送';

  @override
  String get inboxMarkedRead => '已标为已读';

  @override
  String get inboxErrLoginToManage => '登录后管理消息';

  @override
  String get inboxErrChatSettingsUnsupported => '此会话暂不支持聊天设置';

  @override
  String get inboxErrLoginToView => '登录后查看我的消息';

  @override
  String get inboxErrMessageInaccessible => '当前消息不可访问或账号暂时无法执行此操作';

  @override
  String get inboxErrSendUnsupported => '此会话暂不支持发送';

  @override
  String get inboxErrManageUnsupported => '此会话暂不支持管理';

  @override
  String get inboxComposerImageReadFailed => '无法读取图片，请重新选择';

  @override
  String get inboxComposerTooLong => '私信最多输入 1000 个字符';

  @override
  String get inboxEmotesTitle => '私信表情';

  @override
  String get inboxPickImageTooltip => '选择私信图片';

  @override
  String get inboxImageSendSeparately => '图片将单独发送';

  @override
  String get inboxImageRemove => '移除图片';

  @override
  String get inboxImageSend => '发送图片';

  @override
  String get inboxComposerHint => '输入私信消息';

  @override
  String get inboxSending => '发送中';

  @override
  String get inboxSend => '发送';

  @override
  String get inboxImageNoPreview => '无法预览';

  @override
  String get inboxEmotesDialogEmpty => '暂无可用私信表情';

  @override
  String get inboxVoiceMessage => '语音消息';

  @override
  String inboxVoiceSeconds(int seconds) {
    return '语音 $seconds 秒';
  }

  @override
  String get inboxViewPrivateImage => '查看私信图片';

  @override
  String get inboxViewMessageImage => '查看消息图片';

  @override
  String get inboxViewDetails => '查看详情';

  @override
  String get inboxViewSharedContent => '查看分享内容';

  @override
  String get inboxViewContent => '查看内容';

  @override
  String get inboxImageLoadFailed => '图片暂时无法加载';

  @override
  String inboxReplyTo(String author) {
    return '回复 @$author';
  }

  @override
  String get inboxReplyClose => '关闭回复';

  @override
  String get inboxReplyViewOriginal => '查看原视频或内容';

  @override
  String get inboxSectionPrivate => '私信';

  @override
  String get inboxSectionReplies => '回复我的';

  @override
  String get inboxSectionMentions => '@我的';

  @override
  String get inboxSectionLikes => '收到的赞';

  @override
  String get inboxSectionSystem => '系统通知';

  @override
  String get inboxSettingNotification => '消息提醒';

  @override
  String get inboxSettingReceiveUnfollowed => '接收未关注人消息';

  @override
  String get inboxSettingFoldUnfollowed => '收起未关注人消息';

  @override
  String get inboxSettingReply => '回复我的消息提醒';

  @override
  String get inboxSettingMention => '@我的消息提醒';

  @override
  String get inboxSettingLike => '收到的赞消息提醒';

  @override
  String get inboxSettingSmartIntercept => '私信智能拦截';

  @override
  String get inboxOptionOn => '开启';

  @override
  String get inboxOptionOff => '关闭';

  @override
  String get inboxOptionEveryone => '所有人';

  @override
  String get inboxOptionFollowing => '关注的人';

  @override
  String get inboxOptionNone => '不接收';

  @override
  String get inboxPeopleFans => '新增粉丝';

  @override
  String get inboxReadAllTooltip => '已加载私信一键已读';

  @override
  String get inboxReadAllNone => '已加载的私信中没有待确认的未读会话';

  @override
  String get inboxReadAllConfirmTitle => '将已加载的私信标为已读？';

  @override
  String inboxReadAllConfirmBody(int count) {
    return '将确认 $count 个已加载会话的最后已知消息，尚未加载的新消息与其他消息分类不在此次范围内。';
  }

  @override
  String get inboxMoreTooltip => '更多消息操作';

  @override
  String get inboxMenuSettings => '消息设置';

  @override
  String get inboxMenuContacts => '通讯录';

  @override
  String get inboxMenuUpAssistant => 'UP 助手';

  @override
  String get inboxMenuFanGroups => '粉丝团助手';

  @override
  String get inboxMenuReload => '重新加载消息';

  @override
  String get inboxMenuClear => '清空已加载的私信会话';

  @override
  String get inboxClearNone => '请先在私信列表加载要移除的会话';

  @override
  String get inboxClearConfirmTitle => '清空已加载的私信会话？';

  @override
  String inboxClearConfirmBody(int count) {
    return '将移除已加载的 $count 个单人会话，不会撤回已发送的消息。尚未加载的会话不受影响。';
  }

  @override
  String get inboxChatSettingsTitle => '聊天设置';

  @override
  String get inboxClose => '关闭';

  @override
  String get inboxBlacklist => '黑名单';

  @override
  String get inboxBlockedWords => '屏蔽词';

  @override
  String get inboxBlockedWordsTitle => '私信屏蔽词';

  @override
  String get inboxBlockedWordAdd => '添加屏蔽词';

  @override
  String get inboxAdd => '添加';

  @override
  String get inboxBlockedWordDelete => '删除屏蔽词';

  @override
  String get inboxPeopleEmpty => '暂无记录';

  @override
  String get inboxUnblockConfirmTitle => '移出黑名单？';

  @override
  String get inboxUnblockConfirmBody => '将允许该用户按你的消息设置联系你。';

  @override
  String get inboxUnblock => '移出黑名单';

  @override
  String get inboxSendMessage => '发私信';

  @override
  String get inboxLoadMore => '加载更多';

  @override
  String get inboxAssistantsEmpty => '当前账号没有可用会话';

  @override
  String get inboxReload => '重新加载';

  @override
  String get inboxChatPin => '置顶会话';

  @override
  String get inboxChatMute => '消息免打扰';

  @override
  String get inboxChatContentPush => '接收内容推送';

  @override
  String get inboxChatBlock => '加入黑名单';

  @override
  String get inboxBlockConfirmTitle => '加入黑名单？';

  @override
  String get inboxBlockConfirmBody => '将解除关注和合集订阅关系，并限制该用户与你互动或查看你的空间。';

  @override
  String get inboxChatMarkRead => '标为已读';

  @override
  String get inboxChatReload => '重新加载会话';

  @override
  String get inboxChatReport => '举报会话';

  @override
  String get inboxChatRemove => '移除当前会话';

  @override
  String get inboxChatRemoveSubtitle => '从会话列表移除，不撤回已发送消息';

  @override
  String get inboxChatRemoveConfirmTitle => '移除当前会话？';

  @override
  String get inboxChatRemoveConfirmBody => '此操作不会撤回已发送的消息。';

  @override
  String get inboxReportReasonPorn => '色情低俗';

  @override
  String get inboxReportReasonPolitical => '政治敏感';

  @override
  String get inboxReportReasonIllegal => '违法有害';

  @override
  String get inboxReportReasonSpam => '广告骚扰';

  @override
  String get inboxReportReasonAbuse => '人身攻击';

  @override
  String get inboxReportReasonFraud => '诈骗';

  @override
  String get inboxReportReasonOther => '其他';

  @override
  String get inboxReportDetails => '补充说明';

  @override
  String get inboxReportOtherRequired => '选择“其他”时请补充说明';

  @override
  String get inboxReportSubmit => '提交举报';

  @override
  String get inboxRetry => '重试';

  @override
  String get inboxConfirm => '确认';

  @override
  String get inboxMyMessages => '我的消息';

  @override
  String get inboxLogin => '登录';

  @override
  String get inboxSelectConversation => '选择一个会话查看消息';

  @override
  String get inboxTabReplies => '回复';

  @override
  String get inboxTabMentions => '我的';

  @override
  String get inboxTabMentionsShort => '@我';

  @override
  String get inboxBackToHome => '返回消息首页';

  @override
  String get inboxEmpty => '暂时没有消息';

  @override
  String get inboxNoMatches => '已加载的会话中没有匹配结果';

  @override
  String get inboxSearchClose => '关闭会话搜索';

  @override
  String get inboxSearch => '搜索会话';

  @override
  String get inboxUnread => '未读';

  @override
  String get inboxSearchHint => '搜索已加载的会话';

  @override
  String get inboxConvPin => '置顶会话';

  @override
  String get inboxConvUnpin => '取消置顶';

  @override
  String get inboxConvMute => '消息免打扰';

  @override
  String get inboxConvUnmute => '关闭免打扰';

  @override
  String get inboxConvRemove => '移除会话';

  @override
  String get inboxConvRemoveTitle => '移除会话？';

  @override
  String inboxConvRemoveBody(String title) {
    return '将“$title”从会话列表中移除，此操作不会撤回已发送的消息。';
  }

  @override
  String get inboxConvRemoveConfirm => '移除';

  @override
  String get inboxConvPinnedTooltip => '已置顶';

  @override
  String get inboxConvMutedTooltip => '免打扰';

  @override
  String get inboxConvManage => '管理会话';

  @override
  String get inboxNotificationReply => '回复';

  @override
  String get inboxViewOriginal => '查看原内容';

  @override
  String get inboxEndSystem => '当前显示最近 20 条系统通知，更多请打开官方消息页';

  @override
  String get inboxEndLoaded500 => '已加载 500 条消息';

  @override
  String get inboxEndNoMore => '没有更多消息';

  @override
  String get inboxBackToList => '返回会话列表';

  @override
  String get inboxViewOnly => '此会话仅支持查看';

  @override
  String get inboxThreadEmpty => '暂无会话消息';

  @override
  String get inboxMe => '我';

  @override
  String get inboxLoadEarlier => '加载更早的消息';

  @override
  String get inboxEndNoEarlier => '没有更早的消息';

  @override
  String get searchHistoryTitle => '搜索历史';

  @override
  String get searchHistoryClear => '清空';

  @override
  String get searchHistoryRecord => '记录搜索历史';

  @override
  String get searchHistoryDisabledNote => '已关闭历史记录，新搜索不会保存';

  @override
  String get searchHistorySettingFailed => '搜索历史设置保存失败，请重试';

  @override
  String get searchHistoryAccessFailed => '搜索历史读写失败，请稍后重试';

  @override
  String get searchHistoryEmpty => '暂无搜索历史';

  @override
  String searchHistoryDelete(String query) {
    return '删除历史记录：$query';
  }

  @override
  String get searchCollapse => '收起';

  @override
  String get searchExpandMore => '展开更多';

  @override
  String get searchTrendingTitle => '热搜';

  @override
  String get searchTrendingFailed => '热搜暂时无法加载';

  @override
  String get searchTrendingEmpty => '暂无热搜';

  @override
  String get searchRetry => '重试';

  @override
  String get searchSuggestionsTitle => '搜索联想';

  @override
  String get searchSuggestionsFailed => '搜索联想暂时无法加载';

  @override
  String get searchSuggestionsEmpty => '暂无联想词，可直接提交搜索';

  @override
  String get searchHint => '搜索视频、UP 主、番剧';

  @override
  String get searchClearInput => '清空输入';

  @override
  String get searchAction => '搜索';

  @override
  String get searchSortTitle => '排序方式';

  @override
  String get searchSortClose => '关闭排序';

  @override
  String get searchFilterButton => '筛选';

  @override
  String searchFilterRemove(String label) {
    return '移除筛选：$label';
  }

  @override
  String get searchDatePickHelp => '选择发布日期';

  @override
  String get searchDateConfirm => '确定';

  @override
  String get searchFilterTitle => '搜索筛选';

  @override
  String get searchFilterClose => '关闭筛选';

  @override
  String get searchFilterGroupSort => '排序';

  @override
  String get searchFilterGroupDuration => '内容时长';

  @override
  String get searchFilterGroupPublished => '发布时间';

  @override
  String get searchFilterGroupVideoZone => '内容分区';

  @override
  String get searchFilterGroupArticleZone => '专栏分区';

  @override
  String get searchFilterGroupUserType => '用户类型';

  @override
  String get searchFilterReset => '重置';

  @override
  String get searchFilterApply => '应用筛选';

  @override
  String searchSeeMore(String category) {
    return '查看更多$category ›';
  }

  @override
  String get searchEnterProfile => '进入主页 ›';

  @override
  String searchUserStats(String fans, String videos) {
    return '粉丝：$fans  ·  视频：$videos';
  }

  @override
  String get searchSeeAllUploads => '查看TA的所有稿件 ›';

  @override
  String searchScore(String score) {
    return '$score 分';
  }

  @override
  String searchArticleStats(String views, String likes, String replies) {
    return '$views阅读 · $likes喜欢 · $replies评论';
  }

  @override
  String get searchReadArticle => '阅读专栏';

  @override
  String get searchRefreshTooltip => '刷新搜索结果';

  @override
  String get searchPromptEmpty => '输入关键词开始搜索';

  @override
  String get searchFailed => '搜索失败，请重试';

  @override
  String get searchNoResultsAll => '没有找到相关内容，试试其他关键词或筛选';

  @override
  String searchNoResultsCategory(String category) {
    return '没有找到相关$category，试试其他关键词或筛选';
  }

  @override
  String get searchNextPageFailed => '下一页加载失败';

  @override
  String get searchLoadMore => '加载更多';

  @override
  String get searchEndReached => '已经到底了';

  @override
  String get searchCategoryAll => '综合';

  @override
  String get searchCategoryVideo => '视频';

  @override
  String get searchCategoryAnime => '番剧';

  @override
  String get searchCategoryFilm => '影视';

  @override
  String get searchCategoryLive => '直播';

  @override
  String get searchCategoryArticle => '专栏';

  @override
  String get searchCategoryUser => '用户';

  @override
  String get searchOrderRelevance => '综合排序';

  @override
  String get searchOrderViews => '最多点击';

  @override
  String get searchOrderLatest => '最新发布';

  @override
  String get searchOrderDanmaku => '最多弹幕';

  @override
  String get searchOrderFavorites => '最多收藏';

  @override
  String get searchOrderReads => '最多阅读';

  @override
  String get searchOrderLikes => '最多喜欢';

  @override
  String get searchOrderComments => '最多评论';

  @override
  String get searchOrderFansDescending => '粉丝数由高到低';

  @override
  String get searchOrderFansAscending => '粉丝数由低到高';

  @override
  String get searchOrderLevelDescending => '等级由高到低';

  @override
  String get searchOrderLevelAscending => '等级由低到高';

  @override
  String get searchDurationAny => '全部时长';

  @override
  String get searchDurationUnderTen => '10分钟以下';

  @override
  String get searchDurationTenToThirty => '10–30分钟';

  @override
  String get searchDurationThirtyToSixty => '30–60分钟';

  @override
  String get searchDurationOverSixty => '60分钟以上';

  @override
  String get searchUserTypeAny => '全部用户';

  @override
  String get searchUserTypeUploader => 'UP主';

  @override
  String get searchUserTypeOrdinary => '普通用户';

  @override
  String get searchUserTypeVerified => '认证用户';

  @override
  String get searchZoneAny => '全部分区';

  @override
  String get searchZoneAnimation => '动画';

  @override
  String get searchZoneAnime => '番剧';

  @override
  String get searchZoneChineseAnimation => '国创';

  @override
  String get searchZoneMusic => '音乐';

  @override
  String get searchZoneDance => '舞蹈';

  @override
  String get searchZoneGaming => '游戏';

  @override
  String get searchZoneKnowledge => '知识';

  @override
  String get searchZoneTechnology => '科技';

  @override
  String get searchZoneSports => '运动';

  @override
  String get searchZoneCars => '汽车';

  @override
  String get searchZoneLife => '生活';

  @override
  String get searchZoneFood => '美食';

  @override
  String get searchZoneAnimals => '动物';

  @override
  String get searchZoneRemix => '鬼畜';

  @override
  String get searchZoneFashion => '时尚';

  @override
  String get searchZoneNews => '资讯';

  @override
  String get searchZoneEntertainment => '娱乐';

  @override
  String get searchZoneFilmAndTv => '影视';

  @override
  String get searchZoneDocumentary => '纪录片';

  @override
  String get searchZoneMovies => '电影';

  @override
  String get searchZoneTelevision => '电视';

  @override
  String get searchZoneInterests => '兴趣';

  @override
  String get searchZoneLightNovels => '轻小说';

  @override
  String get searchZoneNotes => '笔记';

  @override
  String get searchPeriodAny => '不限';

  @override
  String get searchPeriodDay => '最近一天';

  @override
  String get searchPeriodWeek => '最近一周';

  @override
  String get searchPeriodHalfYear => '最近半年';

  @override
  String get searchPeriodCustomRange => '自定义日期';

  @override
  String get imageViewerSessionChanged => '账号会话已变化，请重新加载图片';

  @override
  String get imageViewerOriginalUnknown => '原图大小未知或超过自动加载上限，请手动查看';

  @override
  String get imageViewerLoadCancelled => '图片加载已取消';

  @override
  String get imageViewerOriginalTooLarge =>
      '原图超过安全加载上限（32 MiB／约 6711 万像素），请在官方页面查看';

  @override
  String get imageViewerPreviewTooLarge =>
      '预览图超过安全加载上限（32 MiB／约 6711 万像素），请在官方页面查看';

  @override
  String get imageViewerOriginalTimeout => '原图加载超时，请重试';

  @override
  String get imageViewerPreviewTimeout => '预览图加载超时，请重试';

  @override
  String get imageViewerOriginalDownloadFailed => '原图下载失败，请重试';

  @override
  String get imageViewerPreviewDownloadFailed => '预览图下载失败，请重试';

  @override
  String get imageViewerOriginalUnreadable => '原图无法读取，请重试';

  @override
  String get imageViewerPreviewUnreadable => '预览图无法读取，请重试';

  @override
  String imageViewerSaved(String path) {
    return '已保存到 $path';
  }

  @override
  String get imageViewerCopied => '图片已复制到剪贴板';

  @override
  String get imageViewerSaveTimeout => '保存操作超时，请先检查系统图片目录';

  @override
  String get imageViewerCopyTimeout => '复制操作超时，请先尝试粘贴确认结果';

  @override
  String get imageViewerSaveFailed => '图片保存失败，请检查目录权限和剩余空间后重试';

  @override
  String get imageViewerCopyFailed => '图片复制失败，请重试';

  @override
  String get miscPageNotFound => '找不到这个页面';

  @override
  String get miscSidebarSaveFailed => '侧栏设置保存失败，请重试';

  @override
  String get miscOpenLinkFailed => '无法打开链接，请稍后重试';

  @override
  String get miscFeaturedUnavailable => '精选服务暂不可用';

  @override
  String get miscVideoAddressInvalid => '视频地址无效';

  @override
  String get miscHistoryLoginPrompt => '登录后可查看历史记录';

  @override
  String get miscSignInAction => '登录账号';

  @override
  String get miscOfflineServiceMissing => '离线播放服务未配置';

  @override
  String get miscCourseAddressInvalid => '课程地址无效';

  @override
  String get miscCinemaAddressInvalid => '影视地址无效';

  @override
  String get miscCoursePlaybackMissing => '课程播放服务未配置';

  @override
  String get miscCinemaPlaybackMissing => '影视播放服务未配置';

  @override
  String get miscLivePlaybackMissing => '直播播放服务未配置';

  @override
  String get miscUserAddressInvalid => '用户地址无效';

  @override
  String get miscLiveRoomTitle => '直播间';

  @override
  String get miscDynamicImagesLabel => '动态图片';

  @override
  String get miscImagesLabel => '图片';

  @override
  String get miscWatchLaterIncomplete => '稍后再看列表不完整，请刷新';

  @override
  String get miscErrConnectionTimeout => '连接超时，请稍后重试';

  @override
  String get miscErrNetworkUnreachable => '暂时无法连接哔哩哔哩，请检查网络后重试';

  @override
  String get miscErrContentNotFound => '请求的内容不存在';

  @override
  String get miscErrServiceUnavailable => '服务暂时不可用，请稍后重试';

  @override
  String get miscErrUnsupportedStatus => '服务返回了暂不支持的状态，请稍后重试';

  @override
  String get miscErrLoginRequired => '需要登录，或当前登录已失效';

  @override
  String get miscErrChargingExclusive =>
      '这是充电专属视频，当前账号未取得完整播放内容。请登录已开通对应充电档位的账号，或在哔哩哔哩官网开通后重试；试看请前往官网。';

  @override
  String get miscErrPaidVideo =>
      '这是付费视频，当前账号未取得完整播放内容。请登录已购买的账号，或在哔哩哔哩官网购买后重试；试看请前往官网。';

  @override
  String get miscErrNoWatchPermission => '当前账号没有观看权限，或内容存在地区限制';

  @override
  String get miscErrCoinVerification => '暂时无法完成投币安全验证，请稍后重试';

  @override
  String get miscErrVerificationRequired => '请求需要安全验证，请前往哔哩哔哩官网完成验证后重试';

  @override
  String miscErrRateLimitedRetry(int seconds) {
    return '请求触发了限流或风控，请等待 $seconds 秒后重试；若持续出现，请前往哔哩哔哩官网检查登录和验证状态';
  }

  @override
  String get miscErrRateLimited => '请求触发了限流或风控，请稍后重试；若持续出现，请前往哔哩哔哩官网检查登录和验证状态';

  @override
  String get miscErrVideoNotFound => '视频不存在或已被删除';

  @override
  String get miscErrUnsupportedData => '服务返回了暂不支持的数据，请稍后重试';

  @override
  String get miscErrCoinBanned => '账号已被封停，无法投币';

  @override
  String get miscErrCoinInsufficient => '硬币余额不足';

  @override
  String get miscErrCoinVideoMissing => '稿件不存在，无法投币';

  @override
  String get miscErrCoinSelf => '不能给自己的稿件投币';

  @override
  String get miscErrCoinLimitInvalid => '所选硬币数量不符合稿件的投币限制';

  @override
  String get miscErrCoinTooFast => '投币间隔太短，请稍后再试';

  @override
  String get miscErrCoinMaxed => '已达到该稿件的投币上限';

  @override
  String miscErrCoinFailedCode(int code) {
    return '投币失败（哔哩哔哩错误码 $code）';
  }

  @override
  String get miscErrCoinUnavailable => '投币暂不可用，请稍后重试';

  @override
  String get miscErrContentUnavailable => '当前内容暂不可用，请稍后重试';

  @override
  String get miscWindowMinimize => '最小化';

  @override
  String get miscWindowRestore => '还原';

  @override
  String get miscWindowMaximize => '最大化';

  @override
  String get miscWindowClose => '关闭窗口';

  @override
  String get miscWindowPin => '置顶';

  @override
  String get miscWindowUnpin => '取消置顶';

  @override
  String get miscWindowMiniPlayer => '迷你小窗';

  @override
  String get miscMediaChannelName => '视频播放';

  @override
  String get miscMediaChannelDescription => '播放状态与媒体控制';

  @override
  String get miscMediaRewind10 => '后退 10 秒';

  @override
  String get miscMediaForward10 => '前进 10 秒';

  @override
  String get miscMediaPlaybackFailed => '视频播放失败';

  @override
  String get miscDownloadDirMissing => '下载目录已不存在';

  @override
  String get miscDownloadDirOpenFailed => '无法打开下载目录';

  @override
  String get miscDownloadDirAccessFailed => '无法访问下载目录';

  @override
  String miscPickerTooMany(int limit) {
    return '本次最多可添加 $limit 张图片，请重新选择';
  }

  @override
  String get miscPickerTooBig => '每张图片不能超过 10 MB';

  @override
  String get miscPickerEmptyOrTooBig => '图片为空或超过 10 MB';

  @override
  String get miscPickerBadFormat => '请选择 JPG、PNG 或 GIF 图片';

  @override
  String get miscPickerDimensionsTooLarge => '图片尺寸过大，请缩小后添加';

  @override
  String get miscPickerWindowUnknown => '无法确定图片选择窗口，请重新打开页面';

  @override
  String get miscPickerReadFailed => '无法读取所选图片';

  @override
  String get miscLogNameInvalid => '日志文件名无效';

  @override
  String get miscLogLocationMissing => '未取得日志保存位置';

  @override
  String get miscCaptchaExpired => '验证已超时，请关闭后重试';

  @override
  String get miscCaptchaLoadTimeout => '验证码加载超时，请关闭后重试';

  @override
  String get miscCaptchaLoadFailed => '无法加载人机验证，请关闭后重试';

  @override
  String get miscCaptchaTitle => '安全验证';

  @override
  String get miscCaptchaClose => '关闭安全验证';

  @override
  String get miscWebLoginTimeout => '登录页面已超时，请关闭后重试';

  @override
  String get miscWebLoginWebViewIncomplete =>
      '当前系统 WebView 无法读取完整会话信息，请更新后重试或使用扫码登录';

  @override
  String get miscWebLoginWindowFailedWindows =>
      '无法创建网页登录窗口，请安装或更新 Microsoft Edge WebView2 Runtime，或使用扫码登录。';

  @override
  String get miscWebLoginOpenFailed => '无法打开网页登录，请重试或使用扫码登录';

  @override
  String get miscWebLoginSessionFailed => '无法读取网页登录会话，请重试或使用扫码登录';

  @override
  String get miscWebLoginPageFailed => '登录页面加载失败，请检查网络后重试';

  @override
  String get miscWebLoginTitle => '哔哩哔哩官网登录';

  @override
  String get miscWebLoginClose => '关闭网页登录';

  @override
  String get miscWebLoginReopen => '重新打开登录页';

  @override
  String get miscMouseBackButton => '鼠标侧键（后退）';

  @override
  String get miscMouseForwardButton => '鼠标侧键（前进）';

  @override
  String get playbackYes => '是';

  @override
  String get playbackNo => '否';

  @override
  String get playbackPlay => '播放';

  @override
  String get playbackPause => '暂停';

  @override
  String get playbackLive => '直播';

  @override
  String get playbackListenVideo => '听视频';

  @override
  String get playbackAudioVideo => '音视频';

  @override
  String get playbackPlayMode => '播放模式';

  @override
  String get playbackInfoCopied => '播放信息已复制';

  @override
  String get playbackInfoCopyFailed => '复制失败，请重试';

  @override
  String get playbackInfoNoSession => '当前没有播放会话';

  @override
  String get playbackInfoWaiting => '等待播放信息…';

  @override
  String get playbackInfoSummaryLoaded => '约每秒刷新 · 未提供的参数显示为 —';

  @override
  String get playbackInfoSummaryEmpty => '当前没有已加载的媒体';

  @override
  String get playbackInfoNotes =>
      '帧率为播放器估算值；缓存速度不是总网速。音画差为音频时钟减视频时钟，正值表示音频领先。丢帧计数随媒体源重建而重置。';

  @override
  String get playbackInfoTitle => '实时播放信息';

  @override
  String get playbackInfoCopyAll => '复制全部信息';

  @override
  String playbackInfoCopyRow(String label, String value) {
    return '$label：$value';
  }

  @override
  String get playbackInfoSectionPlayback => '播放状态';

  @override
  String get playbackInfoBackend => '播放后端';

  @override
  String get playbackInfoStatus => '状态';

  @override
  String get playbackInfoIntent => '播放意图';

  @override
  String get playbackInfoMediaType => '媒体类型';

  @override
  String get playbackInfoCurrentQuality => '当前清晰度';

  @override
  String get playbackInfoPosition => '播放位置';

  @override
  String get playbackInfoDuration => '媒体时长';

  @override
  String get playbackInfoRate => '播放倍速';

  @override
  String get playbackInfoVolume => '播放器音量';

  @override
  String get playbackInfoBufferSeek => '缓冲 / 跳转';

  @override
  String get playbackInfoSectionVideo => '视频与输出';

  @override
  String get playbackInfoVideoCodec => '视频编码';

  @override
  String get playbackInfoHwDecoder => '实际硬解';

  @override
  String get playbackInfoSoftwareDecode => '软件解码';

  @override
  String get playbackInfoDecodedSize => '解码尺寸';

  @override
  String get playbackInfoDisplaySize => '显示尺寸';

  @override
  String get playbackInfoOutputSize => '输出尺寸';

  @override
  String get playbackInfoSourceFps => '源帧率';

  @override
  String get playbackInfoFilterFps => '滤镜输出帧率（估算）';

  @override
  String get playbackInfoVideoBitrateLive => '视频码率（实时）';

  @override
  String get playbackInfoVideoBitrateNominal => '视频码率（标称）';

  @override
  String get playbackInfoPixelFormat => '像素格式';

  @override
  String get playbackInfoHwPixelFormat => '硬解底层像素格式';

  @override
  String get playbackInfoColorMatrix => '色彩矩阵';

  @override
  String get playbackInfoColorLevels => '色彩范围';

  @override
  String get playbackInfoColorPrimaries => '色域原色';

  @override
  String get playbackInfoTransfer => '传递函数';

  @override
  String get playbackInfoVideoOutput => '视频输出';

  @override
  String get playbackInfoVideoDecodedOutput => '视频已解码 / 已输出';

  @override
  String get playbackInfoSectionAudio => '音频';

  @override
  String get playbackInfoAudioCodec => '音频编码';

  @override
  String get playbackInfoAudioBitrateLive => '音频码率（实时）';

  @override
  String get playbackInfoAudioBitrateNominal => '音频码率（标称）';

  @override
  String get playbackInfoSampleRate => '采样率';

  @override
  String get playbackInfoChannels => '声道数';

  @override
  String get playbackInfoEqGain => '均衡增益';

  @override
  String get playbackInfoRequestedAudioOutput => '请求音频输出';

  @override
  String get playbackInfoAudioOutput => '音频输出';

  @override
  String get playbackInfoOpenSlRequested => 'OpenSL ES 请求模式';

  @override
  String get playbackInfoOpenSlActual => 'OpenSL ES 实际模式';

  @override
  String get playbackInfoNotApplicable => '不适用';

  @override
  String get playbackInfoAudioProcessor => '音频处理器';

  @override
  String get playbackInfoAudioDecoder => '音频解码器';

  @override
  String get playbackInfoTrackFormat => '音轨格式';

  @override
  String get playbackInfoAudioOutputFormat => '音频输出格式';

  @override
  String get playbackInfoAudioTransport => '音频传输';

  @override
  String get playbackInfoAppleJoc => 'Apple 系统渲染 JOC';

  @override
  String get playbackInfoPassthrough => '压缩码流透传';

  @override
  String get playbackInfoAudioDecoded => '音频已解码';

  @override
  String get playbackInfoSectionCache => '缓存与同步';

  @override
  String get playbackInfoBufferedTo => '缓冲至';

  @override
  String get playbackInfoBufferAhead => '前向缓冲（播放进度）';

  @override
  String get playbackInfoCacheDuration => '原生缓存时长';

  @override
  String get playbackInfoCacheSize => '前向缓存大小';

  @override
  String get playbackInfoCacheSpeed => '缓存读取速度';

  @override
  String get playbackInfoAvSync => '音画差（A−V）';

  @override
  String get playbackInfoAudioClock => '音频时钟';

  @override
  String get playbackInfoVideoClock => '视频时钟';

  @override
  String get playbackInfoFrameDrops => '输出丢帧（累计）';

  @override
  String get playbackInfoDecoderDrops => '解码丢帧（累计）';

  @override
  String get playbackPhaseIdle => '空闲';

  @override
  String get playbackPhaseOpening => '加载中';

  @override
  String get playbackPhaseReady => '就绪';

  @override
  String get playbackPhasePlaying => '播放中';

  @override
  String get playbackPhasePaused => '已暂停';

  @override
  String get playbackPhaseBuffering => '缓冲中';

  @override
  String get playbackPhaseEnded => '已结束';

  @override
  String get playbackPhaseFailed => '播放失败';

  @override
  String get playbackPhaseClosed => '已关闭';

  @override
  String get playbackClose => '关闭';

  @override
  String get playbackOff => '关闭';

  @override
  String get playbackRestoreAuto => '恢复自动';

  @override
  String get playbackQualityTitle => '画质';

  @override
  String get playbackQualityDolbyVision => '杜比视界';

  @override
  String playbackLabelAiTranslated(String label) {
    return '$label · AI 翻译';
  }

  @override
  String get playbackAudioLossless => 'Hi-Res / FLAC 无损';

  @override
  String get playbackAudioDolby => '杜比音频';

  @override
  String playbackAudioDefaultSuffix(String label) {
    return '$label（默认）';
  }

  @override
  String get playbackModePause => '播完暂停';

  @override
  String get playbackModeContinuous => '连续播放';

  @override
  String get playbackModeListLoop => '列表循环';

  @override
  String get playbackModeSingleLoop => '单集循环';

  @override
  String get playbackNormStandard => '标准';

  @override
  String get playbackNormHighDynamic => '高动态';

  @override
  String get playbackLiveStreamAuto => '自动（按接口顺序）';

  @override
  String get playbackLiveQualityNetwork => '随网络（默认）';

  @override
  String get playbackLiveQualitySmooth => '流畅';

  @override
  String get playbackLiveQualityHd => '高清';

  @override
  String get playbackLiveQualityUhd => '超清';

  @override
  String get playbackLiveQualityBluRay => '蓝光';

  @override
  String get playbackLiveQualityOriginal => '原画';

  @override
  String get playbackLiveQualityDolby => '杜比';

  @override
  String get playbackLiveLineMain => '主线';

  @override
  String playbackLiveLineBackup(int line) {
    return '备线$line';
  }

  @override
  String get playbackSponsorAd => '赞助广告';

  @override
  String get playbackSponsorIntro => '片头';

  @override
  String get playbackSponsorOutro => '片尾';

  @override
  String get playbackSponsorSelfPromo => '自我推广';

  @override
  String get playbackSponsorInteraction => '互动提醒';

  @override
  String get playbackSponsorPreview => '预告';

  @override
  String get playbackFontInterface => '跟随界面字体';

  @override
  String get playbackFontSystem => '系统默认';

  @override
  String get playbackFontDouyin => '抖音美好体';

  @override
  String get playbackFontInstalled => '已安装字体';

  @override
  String get playbackSettingsSaveFailed => '设置保存失败，请重试';

  @override
  String get playbackSettingsTitle => '播放器设置';

  @override
  String get playbackSettingsTabPlayback => '播放';

  @override
  String get playbackSettingsTabDanmaku => '弹幕';

  @override
  String get playbackSettingsTabSubtitle => '字幕';

  @override
  String get playbackSettingsTabSponsor => '空降助手';

  @override
  String get playbackSettingsAutoPlay => '自动播放';

  @override
  String get playbackSettingsSkipOfficial => '自动跳过官方片头／片尾';

  @override
  String get playbackSettingsSkipOfficialHint =>
      '适用于番剧、国创和剧集。空降助手自动跳过片头／片尾时优先采用官方区间，缺失时使用空降数据。';

  @override
  String get playbackSettingsFeaturedLoop => '精选页始终单集循环。';

  @override
  String get playbackSettingsPinchShrink => '双指缩小视频（0.75–2 倍）';

  @override
  String get playbackSettingsFullscreenSwipe => '中部滑动切换全屏';

  @override
  String get playbackSettingsGestureReverse => '全屏手势反向';

  @override
  String get playbackSettingsSwipeControls => '滑动调节亮度和音量（左侧亮度，右侧音量）';

  @override
  String get playbackSettingsCollapsedProgress => '隐藏控件时显示底部进度条';

  @override
  String get playbackSettingsResume => '记住播放进度（本地优先，云端补充）';

  @override
  String get playbackSettingsHighEnergy => '高能进度条（有章节时不显示）';

  @override
  String get playbackSettingsDefaultQuality => '视频默认清晰度';

  @override
  String get playbackSettingsDefaultLiveQuality => '直播默认清晰度';

  @override
  String get playbackSettingsLiveQualityHint =>
      '用于新打开的直播间；自动由服务端选择清晰度，权限和直播源限制仍适用。当前直播间的手动选择保持不变。';

  @override
  String get playbackSettingsLiveStream => '直播流偏好';

  @override
  String get playbackSettingsAudioQuality => '优先音质';

  @override
  String get playbackSettingsDefaultRate => '默认倍速';

  @override
  String get playbackSettingsNormalization => '音量均衡';

  @override
  String get playbackSettingsNormalizationHint =>
      '适用于普通视频和影视，切换后立即生效。标准适合日常观看，高动态音量较低，适合安静环境；没有有效响度数据时保持原声。';

  @override
  String get playbackSettingsDefaultVolume => '默认音量';

  @override
  String get playbackSettingsDefaultsHint =>
      '默认清晰度、自动播放和续播用于新打开的点播内容。进入新直播间时会自动起播。播放页调整的倍速和音量由本次运行中的后续播放继承，重启后使用默认值。未在播放页调整时，修改默认值也会应用到当前播放。';

  @override
  String get playbackSettingsSubtitlesDefault => '默认开启字幕';

  @override
  String get playbackSettingsSubtitleFont => '字幕字体';

  @override
  String get playbackSettingsSubtitleSize => '字幕字号';

  @override
  String get playbackSettingsBackgroundOpacity => '背景透明度';

  @override
  String get playbackSettingsBottomPadding => '底部距离';

  @override
  String get playbackSettingsSubtitleHint => '有可用字幕时自动选择第一条；控制栏可切换语言或关闭。';

  @override
  String get playbackSettingsSkipMode => '跳过方式';

  @override
  String get playbackSettingsSkipManual => '提示并手动跳过';

  @override
  String get playbackSettingsSkipAuto => '自动跳过';

  @override
  String get playbackSettingsSkipButtonPadding => '跳过按钮底部距离';

  @override
  String get playbackSettingsSponsorHint =>
      '开启后向 bsbsb.top 查询当前 BV / CID 的社区片段。不会传递账号 Cookie，不上报跳过次数，也不提交片段。手动回看已跳过片段时不会反复自动跳过。';

  @override
  String get playbackApply => '应用';

  @override
  String get playbackSaving => '保存中…';

  @override
  String get playbackRetry => '重试';

  @override
  String get playbackBack => '返回';

  @override
  String get playbackReload => '重新加载';

  @override
  String get playbackReloadLive => '重新加载直播';

  @override
  String get playbackSpeed => '播放速度';

  @override
  String get playbackVolume => '音量';

  @override
  String playbackVolumePercent(int value) {
    return '音量 $value%';
  }

  @override
  String playbackBrightnessPercent(int value) {
    return '亮度 $value%';
  }

  @override
  String get playbackBrightnessFailed => '亮度调节失败';

  @override
  String get playbackVolumeFailed => '音量调节失败';

  @override
  String playbackSeconds(int seconds) {
    return '$seconds 秒';
  }

  @override
  String playbackMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get playbackCustom => '自定义';

  @override
  String get playbackFullscreen => '全屏';

  @override
  String get playbackExitFullscreen => '退出全屏';

  @override
  String get playbackFullscreenPlayer => '全屏播放器';

  @override
  String get playbackVideoPlayer => '视频播放器';

  @override
  String get playbackReturnExpandInfo => '返回播放页并展开信息';

  @override
  String get playbackReturnVideo => '返回视频';

  @override
  String get playbackGoHome => '回到主页';

  @override
  String get playbackOpenDetails => '进入视频详情';

  @override
  String get playbackHideOverlays => '隐藏视频信息和互动按钮';

  @override
  String get playbackShowOverlays => '显示视频信息和互动按钮';

  @override
  String get playbackLiveNow => '直播中';

  @override
  String get playbackPlayerTitle => '播放器';

  @override
  String get playbackRestorePicture => '还原画面';

  @override
  String playbackRateHolding(String rate) {
    return '长按倍速 ${rate}x';
  }

  @override
  String playbackRateFixed(String rate) {
    return '固定倍速 ${rate}x';
  }

  @override
  String playbackRateCurrent(String rate) {
    return '播放速度 ${rate}x';
  }

  @override
  String get playbackErrorOptions => '播放错误选项';

  @override
  String playbackSkipSponsor(String label) {
    return '跳过$label';
  }

  @override
  String get playbackSponsorMarked => '标记片段';

  @override
  String get playbackSubtitleLoading => '字幕加载中…';

  @override
  String get playbackSubtitles => '字幕';

  @override
  String get playbackSubtitlesOff => '关闭字幕';

  @override
  String get playbackNoSubtitle => '暂无字幕';

  @override
  String get playbackNoSubtitleAvailable => '暂无可用字幕';

  @override
  String get playbackSubtitleOffHint => '字幕已关闭，可在听视频选项中开启';

  @override
  String playbackJumpTo(String time, String text) {
    return '跳转到 $time，$text';
  }

  @override
  String get playbackDanmakuOff => '关闭弹幕';

  @override
  String get playbackDanmakuOn => '开启弹幕';

  @override
  String get playbackSendDanmaku => '发送弹幕';

  @override
  String get playbackCloseSendWindow => '关闭发送窗口';

  @override
  String get playbackCollapseDanmakuInput => '收起弹幕输入';

  @override
  String get playbackAudioQuality => '音质';

  @override
  String get playbackVideoQuality => '清晰度';

  @override
  String get playbackVoiceTranslation => '语音翻译';

  @override
  String get playbackVoiceOriginal => '原声';

  @override
  String get playbackMoreOptions => '更多播放选项';

  @override
  String get playbackCloseMoreOptions => '关闭更多播放选项';

  @override
  String playbackMoreQuality(String label) {
    return '清晰度 $label';
  }

  @override
  String get playbackMoreQualityAuto => '清晰度 自动';

  @override
  String playbackMoreAudioQuality(String label) {
    return '音质 $label';
  }

  @override
  String playbackMoreLiveLine(String label) {
    return '直播线路 $label';
  }

  @override
  String playbackMoreVoice(String label) {
    return '语音 $label';
  }

  @override
  String get playbackLiveLines => '直播线路';

  @override
  String get playbackSleepTimer => '定时关闭';

  @override
  String get playbackPreviousPart => '上一分 P';

  @override
  String get playbackPreviousEpisode => '上一集';

  @override
  String get playbackNextEpisode => '下一集';

  @override
  String get playbackConfigPlayback => '播放配置';

  @override
  String get playbackConfigDanmaku => '弹幕配置';

  @override
  String get playbackConfigSubtitle => '字幕样式';

  @override
  String get playbackBackward10 => '后退 10 秒';

  @override
  String get playbackForward10 => '前进 10 秒';

  @override
  String get playbackListenOptions => '听视频选项';

  @override
  String get playbackAudioSwitching => '正在切换音频…';

  @override
  String get playbackAudioBuffering => '音频缓冲中…';

  @override
  String get playbackAudioListening => '正在听 · 仅加载音频';

  @override
  String get playbackAudioPaused => '已暂停 · 仅加载音频';

  @override
  String playbackViewersWatching(String viewers) {
    return '$viewers 人正在看';
  }

  @override
  String get playbackPin => '置顶';

  @override
  String get playbackUnpin => '取消置顶';

  @override
  String get playbackMiniPlayer => '迷你小窗';

  @override
  String get playbackRestorePlayer => '还原播放页';

  @override
  String get playbackCloseMini => '关闭小窗';

  @override
  String get playbackResizeMini => '调整小窗大小';

  @override
  String get playbackExitListenFirst => '请先退出听视频，再打开小窗';

  @override
  String get playbackPipDenied => '系统未允许进入画中画，请检查应用的小窗权限';

  @override
  String playbackMiniOpenFailed(String error) {
    return '无法打开小窗：$error';
  }

  @override
  String playbackMiniRestoreFailed(String error) {
    return '还原窗口失败：$error';
  }

  @override
  String get playbackChapters => '视频章节';

  @override
  String get playbackPreviewLoading => '加载预览…';

  @override
  String get playbackRecovering => '正在恢复播放…';

  @override
  String get playbackPreparing => '正在准备音视频…';

  @override
  String get playbackBuffering => '播放缓冲中…';

  @override
  String get playbackLiveQualityAndLine => '直播清晰度与线路';

  @override
  String get playbackLiveStreamAndLine => '直播流与线路';

  @override
  String get playbackLiveContentChanged => '播放内容已变化，请关闭后重新选择';

  @override
  String get playbackLivePreferenceSaveFailed => '偏好保存失败，请重试';

  @override
  String playbackLiveCurrent(String quality, String stream) {
    return '当前 $quality · $stream';
  }

  @override
  String get playbackLiveStream => '直播流';

  @override
  String get playbackLiveStreamHint =>
      'H.264 兼容性较好；HEVC / AV1 可尝试节省带宽，实际解码效果取决于设备。';

  @override
  String get playbackLiveCdn => 'CDN 线路';

  @override
  String get playbackLiveRemember => '记住直播流偏好';

  @override
  String get playbackLiveRememberHint => '新房间优先使用所选组合；缺少时自动回退';

  @override
  String playbackLiveSaved(String label) {
    return '已保存：$label';
  }

  @override
  String get playbackLiveRememberNote =>
      '仅保存协议、格式和编码。清晰度沿用独立默认设置，CDN 线路由每个房间实时提供。';

  @override
  String playbackSleepTimerTooltipActive(String time) {
    return '定时关闭：$time 后暂停';
  }

  @override
  String playbackSleepTimerPausesAfter(String time) {
    return '$time 后暂停';
  }

  @override
  String get playbackSleepTimerEndedTooltip => '定时已结束，播放已暂停';

  @override
  String get playbackSleepTimerEndedPaused => '定时已结束，播放已暂停。';

  @override
  String get playbackSleepTimerActiveHint => '已开启定时，重新设置将从现在开始计时。';

  @override
  String get playbackSleepTimerIdleHint => '到时暂停播放。';

  @override
  String get playbackSleepTimerInvalid => '请输入 1–1440 分钟';

  @override
  String get playbackSleepTimerDuration => '时长（分钟）';

  @override
  String get playbackSleepTimerNote =>
      '本次播放共用定时，连续播放、暂停和缓冲时继续计时，切换视频或听视频保留。关闭全部播放页或退出应用后取消。';

  @override
  String get playbackSleepTimerCancel => '取消定时';

  @override
  String get playbackSleepTimerStart => '开始计时';

  @override
  String get playbackCast => '投屏';

  @override
  String get playbackCastUnsupported => '当前内容暂不支持投屏';

  @override
  String get playbackCastResearch => '重新搜索';

  @override
  String get playbackCastHint => '请让电视与本机连接同一局域网，并打开电视的 DLNA 投屏功能。';

  @override
  String get playbackCastTvDanmaku => '电视弹幕（实验）';

  @override
  String get playbackCastTvDanmakuHint => '由电视获取视频、弹幕并接管连播，切换后需重新投屏。';

  @override
  String get playbackCastReconnect => '按当前设置重新投屏';

  @override
  String get playbackCastPaused => '投屏已暂停';

  @override
  String get playbackCastCasting => '正在投屏';

  @override
  String get playbackCastResume => '继续';

  @override
  String get playbackCastStop => '停止投屏';

  @override
  String get playbackCastSearching => '正在搜索设备…';

  @override
  String get playbackCastAvailable => '可用设备';

  @override
  String get playbackCastLooking => '正在寻找附近的电视或播放器';

  @override
  String get playbackCastNoDevice => '未发现设备，可检查电视投屏开关后重新搜索';

  @override
  String get playbackCastFooter => '默认使用兼容播放。连接成功后本机暂停；关闭面板后电视继续播放，可使用电视遥控器控制。';

  @override
  String get playbackCastContentChanged => '播放内容或账号已变化，请关闭后重新打开投屏';

  @override
  String get playbackCastSearchFailed => '搜索设备失败，请检查网络后重试';

  @override
  String get playbackCastDanmakuUnconfirmed => '投屏已开始，电视弹幕设置未确认，请使用电视遥控器调整';

  @override
  String get playbackCastControlFailed => '投屏操作失败，请在电视上检查播放状态后重试';

  @override
  String get playbackHoldUnpinned => '已解除固定';

  @override
  String get playbackHoldSwipeUnpin => '上滑解除固定';

  @override
  String get playbackHoldRestored => '已恢复 1.0x';

  @override
  String get playbackHoldSwipeRestore => '上滑恢复 1.0x';

  @override
  String get playbackHoldPinned => '已固定倍速';

  @override
  String get playbackHoldSwipePin => '上滑固定倍速';

  @override
  String get playbackInfoSourceOffline => '本地离线';

  @override
  String get playbackInfoSourceDash => 'DASH 音视频分轨';

  @override
  String get playbackInfoSourceProgressive => '渐进式媒体';

  @override
  String get playbackInfoSourceHls => '直播 HLS';

  @override
  String get playbackInfoSourceFlv => '直播 FLV';

  @override
  String get playbackCloudReportFailed => '云端进度上报失败，本地进度仍会保存';

  @override
  String get playbackErrLocalPlayback => '本地视频播放失败，文件可能无法解码或已不可访问';

  @override
  String get playbackErrLiveInterrupted => '直播连接反复中断，请重新加载或切换线路。';

  @override
  String get playbackErrLiveStatusUnknown => '无法确认直播状态，请重新加载。';

  @override
  String get playbackErrMediaInterrupted => '音视频加载中断，请重新加载或切换线路。';

  @override
  String get playbackErrOfflineDolbyVision => '当前设备无法正确显示此离线视频的杜比视界格式';

  @override
  String get playbackErrVideoFormat => '当前设备无法正确显示此视频格式，未取得兼容视频流';

  @override
  String get playbackErrLocalCannotPlay => '无法播放本地视频，文件可能无法解码或已不可访问';

  @override
  String get playbackErrLocalCannotOpen => '无法打开本地视频，请确认文件存在且格式受支持';

  @override
  String get playbackErrPrepareFailed => '播放准备失败，请检查网络后重试';

  @override
  String get playbackMsgAudioFallback => '所选音质当前不可用，已使用可用音轨';

  @override
  String get playbackMsgLiveStreamFallback => '当前房间未提供偏好的直播流，已使用可用组合';

  @override
  String playbackMsgQualityFallback(String quality) {
    return '该清晰度当前不可用，已切换到$quality';
  }

  @override
  String playbackMsgLineFallback(String line) {
    return '所选直播线路不可用，已切换到$line';
  }

  @override
  String get playbackMsgCompatibleStream => '当前设备无法正确显示所选视频格式，已使用兼容视频流';

  @override
  String get playbackMsgLocalProgressFailed => '本地进度保存失败，本次仍可继续播放';

  @override
  String get playbackMsgCloudReadFailed => '云端进度读取失败，本次从头播放';

  @override
  String get playbackMsgCloudSeekFailed => '云端续播定位失败，继续当前播放';

  @override
  String get playbackMsgNoSponsorSegments => '当前视频没有可跳过片段';

  @override
  String get playbackMsgSponsorUnavailable => '空降助手暂时不可用，视频播放不受影响';

  @override
  String playbackMsgSkipped(String label) {
    return '已跳过$label';
  }

  @override
  String get playbackMsgSkipFailed => '跳过失败，可手动调整进度';

  @override
  String get playbackMsgDanmakuUnavailable => '弹幕暂时不可用，视频播放不受影响';

  @override
  String get playbackMsgThumbnailUnavailable => '缩略图暂时不可用';

  @override
  String get playbackMsgSubtitleEmpty => '这条字幕没有可显示的内容';

  @override
  String get playbackMsgSubtitleFailed => '字幕加载失败，请重新选择重试';

  @override
  String get playbackFailRequestCancelled => '请求已取消';

  @override
  String get playbackFailLoginRequired => '请先登录';

  @override
  String get playbackFailPreloadCancelled => '预加载已取消';

  @override
  String get playbackFailAdjacentMediaExpired => '相邻媒体地址已失效';

  @override
  String get playbackFailVoiceUnavailable => '所选语音暂不可用，请切回原声';

  @override
  String get playbackFailOfflineNotConfigured => '离线播放服务未配置';

  @override
  String get playbackFailNotLive => '主播当前未开播';

  @override
  String get playbackFailNoLiveStream => '未取得可用的直播流';

  @override
  String get playbackFailNoCastLiveStream => '未取得可投屏的 H.264 直播流';

  @override
  String get playbackFailCastMissingId => '当前内容缺少投屏所需的视频标识';

  @override
  String get playbackFailCastNoFullMedia => '当前内容没有可投屏的完整音视频地址，请尝试其他视频';

  @override
  String get playbackFailCastNoBiliInfo => '当前内容缺少有效的 B站投屏信息';

  @override
  String get playbackFailNoPreviewTrack => '未取得可用的预览视频轨道';

  @override
  String get playbackFailNoMediaTracks => '未取得可用的视频和音频轨道';

  @override
  String get playbackFailSourceNoVoice => '当前播放源不支持语音选择';

  @override
  String get playbackFailSourceSwitched => '播放源已切换';

  @override
  String get playbackFailOfflineIncomplete => '离线音视频不完整，请重新下载';

  @override
  String get playbackFailOfflineIndexInvalid => '离线文件索引无效';

  @override
  String get playbackFailOfflineMergedIndexInvalid => '离线合并文件索引无效';

  @override
  String get playbackFailOfflineSubtitleIndexInvalid => '离线字幕索引无效';

  @override
  String get playbackFailOfflineFileCorrupt => '离线字幕或弹幕文件损坏';

  @override
  String get playbackFailOfflineReadFailed => '无法读取离线字幕或弹幕';

  @override
  String get playbackFailDlnaSearch => '无法搜索投屏设备，请检查局域网权限和网络连接';

  @override
  String get playbackFailDlnaInterfaces => '无法读取局域网接口，请检查网络连接';

  @override
  String get playbackFailDlnaNoTvDanmaku => '投屏设备不支持电视弹幕模式';

  @override
  String get playbackFailDlnaNoMediaUri => '未取得可投屏的媒体地址';

  @override
  String get playbackFailDlnaNoDanmakuControl => '投屏设备不支持弹幕控制';

  @override
  String get playbackFailDlnaConnect => '无法连接投屏设备，请重新搜索后重试';

  @override
  String get playbackFailDlnaProtocol => '投屏设备协议不受支持';

  @override
  String get playbackFailDlnaRejected => '设备未接受投屏操作，请在电视上检查播放状态后重试';

  @override
  String get playbackFailDlnaUnrecognized => '投屏设备返回了无法识别的数据';

  @override
  String get playbackFailDlnaBadAddress => '投屏设备地址无效';

  @override
  String get playbackFailDlnaTooLarge => '投屏设备响应过大';

  @override
  String get playbackFailDlnaRefused => '投屏设备拒绝了操作，请检查设备状态后重试';

  @override
  String get playbackFailDlnaTimeout => '投屏设备响应超时，请检查电视播放状态后重试';

  @override
  String get playbackFailDlnaUnreachable => '无法连接投屏设备，请确认设备与本机在同一局域网';

  @override
  String get playbackFailDlnaCancelled => '投屏操作已取消';

  @override
  String get playbackFailCloudReport => '云端进度上报失败';

  @override
  String get playbackFailPreviewClosing => '视频预览仍在关闭，请稍后重试';

  @override
  String get playbackFailPreviewRelease => '视频预览未能释放，请重启应用后重试';

  @override
  String get playbackFailDolbyAfterSwitch => '杜比音频在切换后打开';

  @override
  String get playbackFailNoSeparateAudio => '当前内容没有独立音轨，请返回视频播放';

  @override
  String get playbackFailNoVideoUrl => '未取得视频播放地址';

  @override
  String get playbackFailNoAudioTrack => '未取得点播音频轨道';

  @override
  String get playbackFailContentServiceMissing => '内容播放服务未配置';

  @override
  String get playbackFailMissingContent => '缺少播放内容';

  @override
  String get playbackFailOpenTimeout => '打开媒体超时';

  @override
  String get settingsActionSave => '保存';

  @override
  String get settingsActionClose => '关闭';

  @override
  String get settingsActionDone => '完成';

  @override
  String get settingsActionRestoreDefault => '恢复默认';

  @override
  String get settingsSaving => '保存中…';

  @override
  String get settingsAppIconTitle => '应用图标';

  @override
  String get settingsAppIconSwitchFailed => '应用图标切换失败，请重试';

  @override
  String get settingsAppIconBiliSail => '哔帆';

  @override
  String get settingsAppIconBilibili => '粉红小电视';

  @override
  String get settingsAppIconLauncherHint => '切换桌面启动图标。系统可能显示提示，桌面刷新可能需要稍等片刻。';

  @override
  String get settingsAppIconWindowsHint =>
      '切换窗口图标；EXE/MSI 同步运行中的任务栏和已有开始菜单入口。MSIX 任务栏显示由系统决定，开始菜单及已有固定图标保持原样。其他快捷方式不变。';

  @override
  String get settingsAppIconWindowHint =>
      '切换运行中的窗口图标，任务栏显示由系统决定。安装包、已有快捷方式和固定图标保持原样。';

  @override
  String get settingsAppIconDockHint => '切换运行中的 Dock 图标，重启后会重新应用。访达与启动台图标保持原样。';

  @override
  String get settingsAppIconRestoreFailed => '上次图标恢复失败，请重新选择图标。';

  @override
  String get settingsLogExportedTitle => '日志已导出';

  @override
  String settingsLogExportedPath(String path) {
    return '压缩包已保存到：\n$path';
  }

  @override
  String get settingsLogLocationCopied => '已复制保存位置';

  @override
  String get settingsLogCopyLocation => '复制位置';

  @override
  String get settingsLogExporting => '正在导出…';

  @override
  String get settingsLogExport => '导出日志';

  @override
  String get settingsLogExportFailedRetry => '日志导出失败，请稍后重试';

  @override
  String get settingsLogExportFailedLocation => '日志导出失败，请检查保存位置或存储权限后重试';

  @override
  String get settingsLogExportFailedSpace => '日志导出失败，请检查存储空间和目录权限后重试';

  @override
  String get settingsCdnTileTitle => '视频 CDN';

  @override
  String settingsCdnTileCurrent(String name) {
    return '当前：$name · 点击选择并测速';
  }

  @override
  String get settingsCdnDialogTitle => 'CDN 线路与测速';

  @override
  String get settingsCdnDialogHint =>
      '展开后自动测速，会消耗少量流量。每个地址最多读取 1 MiB，结果仅供参考；选择后在下次加载播放源时生效。';

  @override
  String settingsCdnTestingProgress(int completed, int total) {
    return '正在测速 $completed/$total';
  }

  @override
  String get settingsCdnWaiting => '等待测速';

  @override
  String get settingsCdnStopTest => '停止测速';

  @override
  String get settingsCdnRetest => '重新测速';

  @override
  String get settingsCdnStopped => '已停止';

  @override
  String get settingsCdnTestStopped => '测速已停止';

  @override
  String get settingsCdnFetchingSample => '正在获取测速视频…';

  @override
  String get settingsCdnUnsupportedRoute => '此视频不支持该线路';

  @override
  String get settingsCdnTesting => '正在测速…';

  @override
  String get settingsCdnDone => '测速完成';

  @override
  String get settingsCdnAccountChanged => '账号已变化，请重新测速';

  @override
  String get settingsCdnFailed => '测速失败，请重试';

  @override
  String get settingsCdnNotTested => '未测速';

  @override
  String get settingsCdnSampleFailed => '无法获取测速视频，请重试';

  @override
  String get settingsCdnCancelled => '测速已取消';

  @override
  String get settingsCdnUnsupportedUrl => '不支持此测速地址';

  @override
  String settingsCdnHttpUnavailable(int status) {
    return '不可用（HTTP $status）';
  }

  @override
  String get settingsCdnNoVideoDataRoute => '此线路未返回视频数据';

  @override
  String get settingsCdnInvalidSegment => '测速分段响应无效';

  @override
  String get settingsCdnNoVideoData => '未收到视频数据';

  @override
  String get settingsCdnRedirectFailed => '测速重定向失败';

  @override
  String get settingsCdnTimeout => '连接超时';

  @override
  String get settingsCdnConnectFailed => '连接失败';

  @override
  String get settingsCdnAutomatic => '自动（默认）';

  @override
  String get settingsCdnPreferRegular => '优先常规 CDN';

  @override
  String get settingsCdnPreferTencent => '优先腾讯云';

  @override
  String get settingsCdnPreferHuawei => '优先华为云';

  @override
  String get settingsCdnPreferAlibaba => '优先阿里云';

  @override
  String get settingsCdnPreferBaidu => '优先百度云';

  @override
  String settingsCdnNodeAlibaba(String node) {
    return '$node（阿里云）';
  }

  @override
  String settingsCdnNodeTencent(String node) {
    return '$node（腾讯云）';
  }

  @override
  String settingsCdnNodeTencentVod(String node) {
    return '$node（腾讯云 VOD）';
  }

  @override
  String settingsCdnNodeHuawei(String node) {
    return '$node（华为云）';
  }

  @override
  String settingsCdnNodeOverseas(String node) {
    return '$node（海外）';
  }

  @override
  String settingsCdnNodeAlibabaOverseas(String node) {
    return '$node（阿里云海外）';
  }

  @override
  String settingsCdnNodeTencentOverseas(String node) {
    return '$node（腾讯云海外）';
  }

  @override
  String settingsCdnNodeHuaweiOverseas(String node) {
    return '$node（华为云海外）';
  }

  @override
  String settingsCdnNodeBilibiliOverseas(String node) {
    return '$node（Bilibili 海外）';
  }

  @override
  String get settingsPlaybackCacheTitle => '播放缓存大小';

  @override
  String settingsPlaybackCacheSummary(
    int videoForward,
    int videoBackward,
    int liveForward,
  ) {
    return '点播前向 $videoForward MiB · 后向 $videoBackward MiB\n直播前向 $liveForward MiB';
  }

  @override
  String get settingsPlaybackCacheVideoForward => '点播前向缓存';

  @override
  String get settingsPlaybackCacheVideoBackward => '点播后向缓存';

  @override
  String get settingsPlaybackCacheLiveForward => '直播前向缓存';

  @override
  String settingsPlaybackCacheRange(int min, int max) {
    return '请输入 $min～$max 的整数';
  }

  @override
  String get settingsPlaybackModePause => '播完暂停';

  @override
  String get settingsPlaybackModeContinuous => '连续播放';

  @override
  String get settingsPlaybackModeListLoop => '列表循环';

  @override
  String get settingsPlaybackModeSingleLoop => '单集循环';

  @override
  String get settingsAudioLossless => 'Hi-Res / FLAC 无损';

  @override
  String get settingsAudioDolby => '杜比音频';

  @override
  String settingsAudioDefaultLabel(String label) {
    return '$label（默认）';
  }

  @override
  String get settingsLiveStreamAutomatic => '自动（按接口顺序）';

  @override
  String get settingsDolbyVision => '杜比视界';

  @override
  String get settingsDolby => '杜比';

  @override
  String get settingsLiveQualityNetwork => '随网络（默认）';

  @override
  String get settingsLiveQualityAuto => '自动';

  @override
  String get settingsLiveQualitySmooth => '流畅';

  @override
  String get settingsLiveQualityHd => '高清';

  @override
  String get settingsLiveQualityUhd => '超清';

  @override
  String get settingsLiveQualityBluRay => '蓝光';

  @override
  String get settingsLiveQualityOriginal => '原画';

  @override
  String get settingsAudioDriverHintAuto => '依次尝试 OpenSL ES、AAudio、AudioTrack。';

  @override
  String get settingsAudioDriverHintOpenSl => '固定使用 OpenSL ES，可调整下方性能模式。';

  @override
  String get settingsAudioDriverHintAAudio => '固定使用 Android 原生 AAudio 输出。';

  @override
  String get settingsAudioDriverHintAudioTrack => '固定使用系统 AudioTrack 输出。';

  @override
  String get settingsAudioModeHintLatency => '优先低延迟，系统音效可能受限。';

  @override
  String get settingsAudioModeHintNone => '允许设备音效，外放低频偏少时可尝试。';

  @override
  String get settingsAudioModeHintLatencyEffects => '兼顾低延迟和系统音效，取决于设备支持。';

  @override
  String get settingsAudioModeHintPowerSaving => '优先省电，允许系统音效。';

  @override
  String get settingsAudioModeHintInactive => '仅在实际使用 OpenSL ES 时生效。';

  @override
  String get settingsShortcutActionPlayPause => '播放 / 暂停';

  @override
  String get settingsShortcutActionFullscreen => '切换全屏';

  @override
  String get settingsShortcutActionExitFullscreen => '退出全屏';

  @override
  String get settingsShortcutActionFullWindow => '收起 / 展开视频信息';

  @override
  String get settingsShortcutActionSeekBack => '后退';

  @override
  String get settingsShortcutActionSeekForward => '前进（长按临时倍速）';

  @override
  String get settingsShortcutActionSeekLarge => '前进 90 秒';

  @override
  String get settingsShortcutActionVolumeUp => '提高音量';

  @override
  String get settingsShortcutActionVolumeDown => '降低音量';

  @override
  String get settingsShortcutActionVolumeUpTen => '提高音量 10%';

  @override
  String get settingsShortcutActionVolumeDownTen => '降低音量 10%';

  @override
  String get settingsShortcutActionMute => '静音 / 恢复音量';

  @override
  String get settingsShortcutActionDanmaku => '显示 / 隐藏弹幕';

  @override
  String get settingsShortcutActionComposeDanmaku => '输入 / 发送弹幕';

  @override
  String get settingsShortcutActionSubtitles => '开启 / 关闭字幕';

  @override
  String get settingsShortcutActionSlower => '降低播放速度';

  @override
  String get settingsShortcutActionFaster => '提高播放速度';

  @override
  String get settingsShortcutActionToggleRate => '切换 1 / 2 倍速';

  @override
  String get settingsShortcutActionNormalRate => '设为 1 倍速';

  @override
  String get settingsShortcutActionDoubleRate => '设为 2 倍速';

  @override
  String get settingsShortcutActionPreviousPart => '上一分 P';

  @override
  String get settingsShortcutActionNextPart => '下一分 P';

  @override
  String get settingsShortcutActionLikeVideo => '点赞 / 取消点赞视频';

  @override
  String get settingsShortcutActionCoinVideo => '为视频投币';

  @override
  String get settingsShortcutActionFavoriteVideo => '收藏视频';

  @override
  String get settingsShortcutActionShareVideo => '分享视频（复制链接）';

  @override
  String get settingsShortcutActionToggleVideoDescription => '展开 / 收起视频简介';

  @override
  String get settingsShortcutActionToggleVideoComments => '打开 / 关闭视频评论';

  @override
  String get settingsShortcutActionPreviousPlayback => '播放历史上一项';

  @override
  String get settingsShortcutActionNextPlayback => '播放历史下一项';

  @override
  String get settingsShortcutActionReturnToBrowser => '从播放返回主界面';

  @override
  String get settingsShortcutActionSwitchPlaybackWindow => '在浏览窗和播放窗间切换';

  @override
  String get settingsShortcutActionToggleMaximized => '最大化 / 还原窗口';

  @override
  String get settingsShortcutActionToggleMiniPlayer => '进入 / 退出迷你小窗';

  @override
  String get settingsShortcutActionToggleSidebar => '收起 / 展开侧边栏';

  @override
  String get settingsShortcutActionBossKey => '老板键';

  @override
  String get settingsShortcutActionNewTab => '新建浏览标签';

  @override
  String get settingsShortcutActionCloseTab => '关闭当前标签页';

  @override
  String get settingsShortcutActionNextTab => '切换到下一个标签页';

  @override
  String get settingsShortcutActionPreviousTab => '切换到上一个标签页';

  @override
  String get settingsShortcutActionRefresh => '刷新当前页面';

  @override
  String get settingsUpdateTimeout => '检查更新超时，请稍后重试';

  @override
  String get settingsUpdateFailedRetry => '检查更新失败，请稍后重试';

  @override
  String get settingsUpdateFailedNetwork => '检查更新失败，请检查网络连接';

  @override
  String get settingsUpdateCancelled => '更新检查已取消';

  @override
  String get settingsUpdateRateLimited => 'GitHub 请求受限，请稍后重试';

  @override
  String get settingsUpdateInfoUnavailable => '无法获取 GitHub 更新信息';

  @override
  String get settingsUpdateInfoTooLarge => '更新信息超过容量限制';

  @override
  String get settingsUpdateInfoInvalid => '更新信息格式异常';

  @override
  String get settingsUpdateGithubInfoInvalid => 'GitHub 更新信息格式异常';

  @override
  String settingsUpdateNotesTruncated(String notes) {
    return '$notes\n…完整说明请查看 Release 页面';
  }

  @override
  String get settingsUpdateBuildVersionInvalid => '构建版本格式无效';

  @override
  String get settingsUpdateVersionUnreadable => '无法读取当前应用版本';

  @override
  String get settingsUpdateSaveDateFailed => '无法保存更新检查日期';

  @override
  String get settingsUpdatePromptSaveFailed => '无法保存更新提醒记录';

  @override
  String settingsUpdateNewVersion(String version) {
    return '发现新版本 $version';
  }

  @override
  String get settingsUpdateNoRelease => '暂无已发布的版本';

  @override
  String get settingsUpdateNoStableRelease => '暂无已发布的正式版本';

  @override
  String settingsUpdateLatest(String version) {
    return '当前已是最新版本（$version）';
  }

  @override
  String get settingsUpdatePreview => '这是预览版本，功能仍在完善中。';

  @override
  String get settingsUpdateNotesEmpty => '新版本已发布，可前往 Release 页面查看详情并下载。';

  @override
  String get settingsUpdateImageFailed => '图片加载失败';

  @override
  String get settingsUpdateLater => '稍后再说';

  @override
  String get settingsUpdateOpenRelease => '前往 Release';

  @override
  String get settingsUpdateBrowserFailed => '无法打开浏览器，请稍后重试';

  @override
  String get settingsUpdateBrowserFailedAbout => '无法打开浏览器，请在关于页查看 GitHub 地址';

  @override
  String get settingsListSeparator => '、';

  @override
  String get settingsSecondsSuffix => ' 秒';

  @override
  String get settingsRecommendSource => '推荐来源';

  @override
  String get settingsRecommendSourceWeb => 'Web 推荐';

  @override
  String get settingsRecommendSourceApp => 'App 推荐';

  @override
  String get settingsRecommendSourceDesktop => '桌面端 / PC';

  @override
  String get settingsRecommendFeaturedSource => '精选视频流来源';

  @override
  String get settingsRecommendFeaturedAuto => '跟随平台';

  @override
  String get settingsRecommendFeaturedDesktop => '桌面端精选接口';

  @override
  String get settingsRecommendFeaturedMobile => '移动端 Story 接口';

  @override
  String get settingsRecommendStoryTitle => '首页 Story 卡进入上下滑模式';

  @override
  String get settingsRecommendStoryDescription =>
      '在 Android 和 iOS 上，关闭后点击首页 Story 卡会打开普通视频详情。';

  @override
  String get settingsRecommendReportTitle => '上报推荐卡片曝光和点击';

  @override
  String get settingsRecommendReportDescription =>
      '向哔哩哔哩发送首页推荐中实际看到和点击的卡片，用于推荐反馈。';

  @override
  String get settingsRecommendKeepTitle => '保留首页推荐刷新';

  @override
  String get settingsRecommendKeepDescription => '刷新后新内容在前，保留最多 200 条上次内容。';

  @override
  String get settingsRecommendMarkerTitle => '显示上次看到位置提示';

  @override
  String get settingsRecommendMarkerDescription => '在本次新推荐与保留内容之间显示提示。';

  @override
  String get settingsRecommendLikeRatio => '最低点赞率';

  @override
  String get settingsRecommendLikeRatioHint =>
      '用于推荐、热门、排行、分区及启用过滤的相关视频；未提供点赞数或播放量时不按点赞率过滤。';

  @override
  String get settingsRecommendTitleKeywords => '标题关键词过滤';

  @override
  String get settingsRecommendNotSet => '未设置';

  @override
  String get settingsRecommendCategoryKeywords => '分区关键词过滤';

  @override
  String get settingsRecommendCategoryKeywordsEmpty => '未设置；仅过滤提供分区名称的视频';

  @override
  String get settingsRecommendMinDuration => '最短视频时长';

  @override
  String get settingsRecommendDurationHint => '仅用于推荐及启用过滤的相关视频；未知时长不参与过滤。';

  @override
  String get settingsRecommendMinPlays => '最低播放量';

  @override
  String get settingsRecommendFollowedExempt => '已关注 UP 豁免推荐过滤';

  @override
  String get settingsRecommendFollowedExemptDescription =>
      '首页推荐明确标注已关注的 UP 主时，保留其视频；其他列表仍按规则过滤。';

  @override
  String get settingsRecommendFilterRelated => '过滤器也应用于详情页相关视频';

  @override
  String get settingsRecommendFilterRelatedDescription =>
      '只影响相关视频列表；搜索、动态、历史、收藏和下载保留原内容。';

  @override
  String get settingsRecommendFilterHint =>
      '修改过滤条件立即筛选已加载的视频，无需重新获取。关键词按普通文本匹配，忽略大小写。';

  @override
  String get settingsRecommendRestoreDefaults => '恢复推荐流默认设置';

  @override
  String get settingsRecommendUnlimited => '不限';

  @override
  String get settingsRecommendCustom => '自定义';

  @override
  String settingsRecommendCustomTitle(String title) {
    return '自定义$title';
  }

  @override
  String settingsRecommendCustomHelper(int maximum) {
    return '0 表示不限，最大 $maximum';
  }

  @override
  String settingsRecommendCustomInvalid(int maximum) {
    return '请输入 0 到 $maximum 的整数';
  }

  @override
  String get settingsRecommendKeywordsHelper =>
      '每行一个普通文本关键词，最多 32 个\n每个最多 64 字符；清空后关闭此项过滤';

  @override
  String get settingsRecommendKeywordsTooMany => '最多设置 32 个关键词';

  @override
  String get settingsRecommendKeywordTooLong => '每个关键词最多 64 字符';

  @override
  String get settingsLayoutUnit => '逻辑像素';

  @override
  String settingsLayoutRange(int min, int max) {
    return '范围 $min–$max';
  }

  @override
  String settingsLayoutEnterInteger(int min, int max) {
    return '请输入 $min–$max 之间的整数';
  }

  @override
  String get settingsLayoutGridTitle => '视频卡片列数阈值';

  @override
  String get settingsLayoutGridDefaultSummary =>
      '默认规则：2 列 300、3 列 492、4 列 1100 起';

  @override
  String settingsLayoutGridCustomSummary(int two, int three, int four) {
    return '自定义：2 列 $two、3 列 $three、4 列 $four 起';
  }

  @override
  String get settingsLayoutGridDescription =>
      '拖动滑块设置进入 2–12 列的最小宽度，以扣除侧栏和边距后的网格宽度为准。首页、搜索和历史同步生效；放大标题字号时阈值同比提高，恢复默认则沿用原有规则。';

  @override
  String settingsLayoutColumnsFrom(int count) {
    return '$count 列起';
  }

  @override
  String get settingsLayoutNavTitle => '导航栏自动切换阈值';

  @override
  String settingsLayoutNavSummary(int sidebar, int expanded) {
    return '侧边栏 $sidebar、完整侧栏 $expanded 逻辑像素起';
  }

  @override
  String get settingsLayoutNavDescription =>
      '按安全区内窗口可用宽度调整。第一个阈值在导航栏模式为“自动”时控制底栏与侧边栏切换；第二个阈值在侧栏样式为“随窗口宽度”时控制完整侧栏展开。手机的小屏底栏保护仍生效。';

  @override
  String get settingsLayoutNavLabelBottomToSidebar => '底栏 → 侧边栏';

  @override
  String get settingsLayoutNavLabelSidebarToFull => '侧边栏 → 完整侧栏';

  @override
  String get settingsLayoutPlaybackTitle => '播放页左右布局阈值';

  @override
  String settingsLayoutPlaybackSummary(int width) {
    return '$width 逻辑像素（视频、影视和直播间共用）';
  }

  @override
  String get settingsLayoutPlaybackDescription =>
      '播放页自身可用宽度达到此值时使用左右布局，否则使用上下布局。';

  @override
  String get settingsLayoutPlaybackLabel => '左右布局宽度';

  @override
  String get settingsLayoutGridOrderError => '列数越多，切换阈值必须越大';

  @override
  String get settingsGridEditorTitle => '列数切换宽度';

  @override
  String settingsGridEditorScale(int maximum) {
    return '刻度 $maximum';
  }

  @override
  String settingsGridEditorThresholdLabel(int columns) {
    return '$columns 列起阈值';
  }

  @override
  String settingsGridEditorValue(int width) {
    return '$width 逻辑像素';
  }

  @override
  String settingsGridEditorColumns(int columns) {
    return '$columns 列';
  }

  @override
  String settingsGridEditorTooltip(int columns, int width) {
    return '$columns 列：$width 逻辑像素起';
  }

  @override
  String settingsGridEditorExactLabel(int columns) {
    return '$columns 列起的精确宽度';
  }

  @override
  String settingsGridEditorHelper(int lower, int upper) {
    return '范围 $lower–$upper；滑块按从左到右递增';
  }

  @override
  String get settingsGridEditorHint => '拖动滑块调整，也可先点选列数。方向键微调 1，Shift＋方向键调整 10。';

  @override
  String get settingsShortcutUnbound => '未绑定';

  @override
  String settingsShortcutMacLogoutHint(String keys) {
    return '$keys\n与 macOS 注销快捷键相同，可改绑';
  }

  @override
  String get settingsShortcutEdit => '编辑快捷键';

  @override
  String get settingsShortcutEnable => '启用快捷键';

  @override
  String get settingsShortcutEnableDescription =>
      '快捷键在应用窗口内生效。输入时保留编辑；明确绑定的标签切换组合键、侧键或 Ctrl / Command 关闭组合仍可操作标签。弹窗隔离底层；图片操作不受总开关影响。';

  @override
  String settingsShortcutIssueInvalid(String action) {
    return '$action：无效键位已停用';
  }

  @override
  String settingsShortcutIssueConflict(String key) {
    return '$key：冲突键位已停用，请重新设置';
  }

  @override
  String get settingsShortcutTabsAndPages => '标签页与页面';

  @override
  String get settingsShortcutPlaybackControls => '播放控制';

  @override
  String get settingsShortcutSeekStep => '前进 / 后退步长（秒）';

  @override
  String get settingsShortcutHoldDelay => '长按触发延迟（毫秒）';

  @override
  String settingsShortcutSliderValue(String label, String value) {
    return '$label：$value';
  }

  @override
  String get settingsShortcutHoldRate => '长按临时倍速';

  @override
  String get settingsShortcutHoldRateDescription => '触摸长按视频画面或长按快进键，松开恢复原倍速。';

  @override
  String get settingsShortcutRestoreDefaults => '恢复默认快捷键';

  @override
  String get settingsShortcutInvalidKeyName =>
      '键名无效，例如 Space、Ctrl+K、Command+K、MouseBack';

  @override
  String settingsShortcutConflictInvalidName(String key) {
    return '$key 键名无效';
  }

  @override
  String settingsShortcutConflictInUse(String key, String action) {
    return '$key 已用于$action';
  }

  @override
  String get settingsShortcutSaveFailedInactive => '设置保存失败，请重试；当前键位尚未生效';

  @override
  String get settingsShortcutEditorHint =>
      '输入键名，以逗号分隔多个键位；留空解除绑定。鼠标侧键为 MouseBack / MouseForward，也可使用录制按钮。';

  @override
  String get settingsShortcutFieldLabel => '快捷键';

  @override
  String get settingsShortcutHintApple => '例如 Command+W, MouseBack';

  @override
  String get settingsShortcutHintDefault => '例如 Ctrl+W, MouseBack';

  @override
  String get settingsShortcutRecord => '录制组合键';

  @override
  String get settingsShortcutRecorderTitle => '按下键盘或鼠标侧键';

  @override
  String get settingsShortcutRecorderPrompt =>
      '按下键盘按键或鼠标侧键。支持 Ctrl / Alt / Shift / Meta 组合键；侧键在整个应用客户区均可录制。';

  @override
  String settingsShortcutRecorderRecognized(String key) {
    return '已识别 $key，释放按键后完成录制。';
  }

  @override
  String get settingsShortcutDiagnosticsTitle => '快捷键诊断（本次运行）';

  @override
  String get settingsShortcutDiagnosticsDescription =>
      '最多保留 256 条输入与分发结果。输入框只记录保护原因，关闭后清空。';

  @override
  String settingsShortcutDiagnosticsCaptured(int count) {
    return '已捕获 $count 条';
  }

  @override
  String get settingsShortcutDiagnosticsInputProtected => '输入保护';

  @override
  String get settingsShortcutDiagnosticsFallback => '物理回退';

  @override
  String get settingsShortcutDiagnosticsLogical => '逻辑匹配';

  @override
  String get settingsUsageNoticeThirdParty =>
      '本应用是哔哩哔哩第三方客户端，视频、影视、直播、课程及相关内容均来自哔哩哔哩，与官方无隶属关系。';

  @override
  String get settingsUsageNoticeLearning => '本程序仅供学习交流与编程技术研究使用。';

  @override
  String get settingsUsageNoticeContact =>
      '如果侵犯了您的合法权益，请及时联系开发者，我们会第一时间处理并删除相关内容。';

  @override
  String get settingsRecommendSection => '推荐流设置';

  @override
  String get settingsCacheImagesTitle => '缓存图片';

  @override
  String get settingsCacheImagesDescription =>
      '共享封面和头像缓存，减少切换页面时的重复加载。关闭后停止读取和写入图片缓存，当前已显示的图片保留。';

  @override
  String get settingsPlaybackPinchShrinkTitle => '双指缩小视频';

  @override
  String get settingsPlaybackPinchShrinkDescription =>
      '双指缩放和移动画面，允许缩小至 0.75 倍，最大放大至 2 倍';

  @override
  String get settingsPlaybackSwipeFullscreenTitle => '中部滑动切换全屏';

  @override
  String get settingsPlaybackSwipeFullscreenDescription =>
      '触摸视频中间三分之一区域，上滑进入全屏，下滑退出';

  @override
  String get settingsPlaybackGestureReverseTitle => '全屏手势反向';

  @override
  String get settingsPlaybackGestureReverseDescription => '开启后中部下滑进入全屏，上滑退出';

  @override
  String get settingsPlaybackSwipeAdjustTitle => '滑动调节亮度和音量';

  @override
  String get settingsPlaybackSwipeAdjustDescription =>
      '普通和全屏画面均可用，触摸左侧三分之一调亮度，右侧三分之一调音量';

  @override
  String get settingsPlaybackFeaturedOpacityTitle => '精选／上下滑背景不透明度';

  @override
  String get settingsPlaybackCollapsedProgressTitle => '隐藏控件时显示底部进度条';

  @override
  String get settingsPlaybackCollapsedProgressDescription =>
      '视频和影视播放时，在画面底部显示细进度条';

  @override
  String get settingsPlaybackDefaultCommentsTitle => '进入播放页默认显示评论区';

  @override
  String get settingsPlaybackDefaultCommentsDescription =>
      '打开视频、影视或课程时优先显示评论区，关闭时默认显示简介';

  @override
  String get settingsPlaybackAutoCollapseTitle => '自动收起播放页侧边栏';

  @override
  String get settingsPlaybackAutoCollapseDescription =>
      '进入播放页时默认收起右侧或画面下方的信息，可手动展开';

  @override
  String get settingsPlaybackAutoPlayTitle => '自动播放';

  @override
  String get settingsPlaybackAutoPlayDescription => '打开点播内容后开始播放；进入新直播间时会自动起播';

  @override
  String get settingsPlaybackAutoSkipTitle => '自动跳过官方片头／片尾';

  @override
  String get settingsPlaybackAutoSkipDescription =>
      '适用于番剧、国创和剧集，使用 B站提供的区间。空降助手自动跳过片头／片尾时也优先使用官方区间，缺失时使用空降数据。';

  @override
  String get settingsPlaybackBackgroundTitle => '后台播放';

  @override
  String get settingsPlaybackBackgroundDescription =>
      '允许移动端在后台继续播放；关闭后切到后台自动暂停，回到前台后需手动继续';

  @override
  String get settingsPlaybackHoverTitle => '卡片悬停播放';

  @override
  String get settingsPlaybackHoverDescription =>
      '鼠标停留在视频卡或直播卡上时静音播放预览，关闭可减少资源和流量占用';

  @override
  String get settingsPlaybackAudioOutput => '音频输出';

  @override
  String get settingsPlaybackOpenSlMode => 'OpenSL ES 性能模式';

  @override
  String get settingsPlaybackHighEnergyTitle => '高能进度条';

  @override
  String get settingsPlaybackHighEnergyDescription => '显示视频热度曲线；有章节时优先显示章节';

  @override
  String get settingsPlaybackModeTitle => '播放模式';

  @override
  String get settingsPlaybackModeDescription =>
      '列表循环按分 P、播放队列、合集或当前影视分组的原始顺序播放。精选页始终单集循环。';

  @override
  String get settingsPlaybackContinuousRelatedTitle => '连续播放相关视频';

  @override
  String get settingsPlaybackContinuousRelatedDescription =>
      '连续播放模式下，分 P／合集播完后继续播放相关视频；播放队列和影视仍在末尾停止';

  @override
  String get settingsPlaybackConcurrentTitle => '允许多个标签页同时播放';

  @override
  String get settingsPlaybackConcurrentDescription =>
      '仅在多标签页模式下生效；关闭后切换播放标签会暂停其他标签';

  @override
  String get settingsPlaybackResumeTitle => '记住播放进度';

  @override
  String get settingsPlaybackResumeDescription => '优先从本地记录继续观看，没有本地记录时使用云端进度';

  @override
  String get settingsPlaybackDefaultQuality => '视频默认清晰度';

  @override
  String get settingsPlaybackDefaultQualityHint => '按接口返回的可用清晰度选择；权限和片源限制仍适用';

  @override
  String get settingsPlaybackDefaultLiveQuality => '直播默认清晰度';

  @override
  String get settingsPlaybackLiveStream => '直播流偏好';

  @override
  String settingsPlaybackLiveStreamSubtitle(String preference) {
    return '$preference；可在直播播放页选择并记住组合';
  }

  @override
  String get settingsPlaybackLiveStreamReset => '恢复自动';

  @override
  String get settingsPlaybackLiveStreamHint =>
      '用于新打开的直播间；自动由服务端选择清晰度，权限和直播源限制仍适用。当前直播间的手动选择保持不变。';

  @override
  String get settingsPlaybackDefaultRate => '默认播放倍速';

  @override
  String get settingsPlaybackDefaultRateHint =>
      '启动时使用默认倍速；关闭倍速记忆后，每个新视频、分 P 和剧集都使用此倍速';

  @override
  String get settingsPlaybackRememberRateTitle => '记忆播放倍速';

  @override
  String get settingsPlaybackRememberRateDescription =>
      '开启后，本次运行中的后续视频继承最近手动选择的倍速；重启应用使用默认倍速';

  @override
  String get settingsPlaybackRememberVolumeTitle => '全局音量记忆';

  @override
  String get settingsPlaybackRememberVolumeDescription =>
      '开启后忽略默认音量，记住最近使用的音量，重启应用后继续使用';

  @override
  String get settingsPlaybackDefaultVolume => '默认音量';

  @override
  String get settingsPlaybackVolumeGlobalHint =>
      '全局音量记忆已开启，默认音量暂不生效；关闭后，应用下次启动使用默认音量';

  @override
  String get settingsPlaybackVolumeDefaultHint =>
      '启动时使用默认音量；播放页修改后，本次运行中的后续播放继承修改后的音量';

  @override
  String get settingsCdnSection => 'CDN 线路';

  @override
  String get settingsCdnSectionHint =>
      '自动沿用接口调度；运营商偏好优先使用返回线路，也可选择具体 CDN 节点。连接失败时尝试原始备用地址。';

  @override
  String get settingsCdnSectionScope => '适用于视频、影视、课程和悬停预览，下次加载播放源时生效。';

  @override
  String get settingsCodecSection => '视频编解码';

  @override
  String get settingsCodecDecoding => '视频解码方式';

  @override
  String get settingsCodecSoftware => '软件解码';

  @override
  String get settingsCodecHardware => '硬件解码（优先）';

  @override
  String get settingsCodecHardwareHint => '优先使用硬件解码，不支持当前编码时回退软件解码。';

  @override
  String get settingsCodecSoftwareHint => '使用 media_kit 进行软件解码，可能增加 CPU 占用和耗电。';

  @override
  String get settingsCodecAndroidOutput => 'Android 视频输出';

  @override
  String get settingsCodecRendered => '兼容渲染（默认）';

  @override
  String get settingsCodecDirect => '解码直出纹理（实验）';

  @override
  String get settingsCodecSoftwareOutputHint => '软件解码使用兼容渲染；切回硬件解码后恢复已保存的输出偏好。';

  @override
  String get settingsCodecDirectHint =>
      '保留弹幕、字幕和控件。解码直出需要设备硬解支持；HDR／杜比视界自动使用兼容渲染，其他画面异常时也可切回。';

  @override
  String get settingsCodecScopeHint =>
      '解码设置适用于视频、影视、直播、课程、离线播放和悬停预览，下次打开或重新加载播放源时生效。';

  @override
  String get settingsCodecPreferredVideo => '优先视频编码';

  @override
  String get settingsCodecH264 => 'H.264 / AVC（默认）';

  @override
  String get settingsCodecDolbyVision => '杜比视界 / dvh1';

  @override
  String get settingsCodecPreferredVideoHint =>
      '用于视频和影视：先选择可用清晰度，再选择编码。直播在播放页独立选择协议、格式与编码；杜比实际显示效果取决于设备和输出。';

  @override
  String get settingsCodecPreferredAudio => '优先音质';

  @override
  String get settingsCodecPreferredAudioHint =>
      '适用于视频和影视；优先所选音质，缺少时回退到普通 AAC。下次加载播放源时生效。';

  @override
  String get settingsSubtitlesDefaultTitle => '默认显示字幕';

  @override
  String get settingsSubtitlesDefaultDescription => '存在可用字幕时自动选择';

  @override
  String get settingsSubtitleFontSize => '字幕字号';

  @override
  String get settingsSubtitleBackgroundOpacity => '字幕背景不透明度';

  @override
  String get settingsSubtitleBottomPadding => '字幕底部距离';

  @override
  String get settingsSponsorIntro =>
      '开启后向第三方 bsbsb.top 查询当前视频片段，不传账号。默认手动提示并选中全部类别，也可关闭或改为自动跳过。';

  @override
  String get settingsSponsorMode => '工作模式';

  @override
  String get settingsSponsorModeDisabled => '关闭';

  @override
  String get settingsSponsorModeManual => '手动提示';

  @override
  String get settingsSponsorModeAutomatic => '自动跳过';

  @override
  String get settingsSponsorBottomPadding => '跳过按钮底部距离';

  @override
  String get settingsSponsorCategorySponsor => '赞助广告';

  @override
  String get settingsSponsorCategoryIntro => '片头';

  @override
  String get settingsSponsorCategoryOutro => '片尾';

  @override
  String get settingsSponsorCategorySelfPromo => '自我推广';

  @override
  String get settingsSponsorCategoryInteraction => '互动提醒';

  @override
  String get settingsSponsorCategoryPreview => '预告';

  @override
  String get settingsAboutPrerelease => '检查预发布更新';

  @override
  String get settingsAboutPrereleaseDescription =>
      '开启后，手动和自动检查更新都会包含预发布版本（pre-release）。';

  @override
  String get settingsAboutTagline => '一个专注观看体验的跨平台 Bilibili 第三方客户端';

  @override
  String get settingsAboutVersionUnavailable => '版本信息暂不可用';

  @override
  String get settingsAboutVersionLoading => '正在读取版本…';

  @override
  String get settingsAboutBrowserFailed => '无法打开浏览器，请复制 GitHub 地址访问';

  @override
  String get settingsAboutChecking => '正在检查更新…';

  @override
  String get settingsAboutCheckUpdates => '检查更新';

  @override
  String get settingsAboutAutoCheckHint =>
      '每天首次打开应用时会自动检查更新，每个新版本（含构建号）仅自动提醒一次。';

  @override
  String get sharedAudioDriverAutoHint => '依次尝试 OpenSL ES、AAudio、AudioTrack。';

  @override
  String get sharedAudioDriverOpenSlHint => '固定使用 OpenSL ES，可调整下方性能模式。';

  @override
  String get sharedAudioDriverAAudioHint => '固定使用 Android 原生 AAudio 输出。';

  @override
  String get sharedAudioDriverAudioTrackHint => '固定使用系统 AudioTrack 输出。';

  @override
  String get sharedAudioModeLatencyHint => '优先低延迟，系统音效可能受限。';

  @override
  String get sharedAudioModeNoneHint => '允许设备音效，外放低频偏少时可尝试。';

  @override
  String get sharedAudioModeLatencyEffectsHint => '兼顾低延迟和系统音效，取决于设备支持。';

  @override
  String get sharedAudioModePowerSavingHint => '优先省电，允许系统音效。';

  @override
  String get sharedAudioModeOpenSlOnlyHint => '仅在实际使用 OpenSL ES 时生效。';

  @override
  String get sharedAudioOutputTitle => '音频输出';

  @override
  String get sharedAudioOpenSlModeTitle => 'OpenSL ES 性能模式';

  @override
  String sharedLevelBadge(int level) {
    return '等级 $level';
  }

  @override
  String get sharedVerifyPersonal => '个人认证';

  @override
  String get sharedVerifyOrganization => '机构认证';

  @override
  String get sharedUploaderBadge => 'UP主';

  @override
  String get sharedActionInProgress => '操作中';

  @override
  String get sharedMoreActions => '更多操作';

  @override
  String get sharedPlaybackPlayNow => '立即播放';

  @override
  String get sharedPlaybackResume => '继续播放';

  @override
  String get sharedPlaybackReplay => '重新播放';

  @override
  String get sharedBack => '返回';

  @override
  String get sharedBackToHome => '回到主页';

  @override
  String get sharedMorePlaybackOptions => '更多播放选项';

  @override
  String get sharedCommentUnlike => '取消点赞评论';

  @override
  String get sharedCommentLike => '点赞评论';

  @override
  String get sharedReply => '回复';

  @override
  String get sharedReplyToComment => '回复评论';

  @override
  String get sharedMoreCommentActions => '更多评论操作';

  @override
  String get sharedMentionSearchFailed => '暂时无法搜索用户';

  @override
  String get sharedMentionUser => '@用户';

  @override
  String get sharedMentionClose => '关闭用户选择';

  @override
  String get sharedMentionSearchHint => '搜索用户名';

  @override
  String sharedErrorTapToRetry(String error) {
    return '$error，点击重试';
  }

  @override
  String get sharedMentionNoUsers => '没有找到用户，试试搜索用户名';

  @override
  String get sharedConfirm => '确定';

  @override
  String get sharedSaving => '保存中…';

  @override
  String get sharedSaveImage => '保存图片';

  @override
  String get sharedCommentUnpin => '取消置顶';

  @override
  String get sharedCommentPin => '置顶';

  @override
  String get sharedCommentCopyAll => '复制全部';

  @override
  String get sharedCommentSave => '保存评论';

  @override
  String get sharedCommentReport => '举报';

  @override
  String get sharedCommentDelete => '删除';

  @override
  String get sharedCommentCopied => '已复制评论';

  @override
  String get sharedCommentCopyFailed => '复制失败，请重试';

  @override
  String get sharedCommentReportSubmitted => '举报已提交';

  @override
  String get sharedCommentPinTitle => '置顶评论';

  @override
  String get sharedCommentPinConfirm => '置顶这条评论？已有的 UP 主置顶将被替换。';

  @override
  String get sharedCommentUnpinned => '已取消置顶';

  @override
  String get sharedCommentPinned => '已置顶';

  @override
  String get sharedCommentDeleteTitle => '删除评论';

  @override
  String sharedCommentDeleteConfirm(String author, String message) {
    return '确定删除 @$author 的这条评论？\n\n$message';
  }

  @override
  String get sharedCommentDeleted => '评论已删除';

  @override
  String get sharedReportReasonSpam => '垃圾广告';

  @override
  String get sharedReportReasonFlooding => '刷屏';

  @override
  String get sharedReportReasonProvoking => '引战';

  @override
  String get sharedReportReasonPersonalAttack => '人身攻击';

  @override
  String get sharedReportReasonPrivacy => '侵犯隐私';

  @override
  String get sharedReportReasonIllegal => '违法违规';

  @override
  String get sharedReportReasonPornography => '色情';

  @override
  String get sharedReportReasonVulgar => '低俗';

  @override
  String get sharedReportReasonGamblingFraud => '赌博诈骗';

  @override
  String get sharedReportReasonIllegalLinks => '违法信息外链';

  @override
  String get sharedReportReasonPoliticalRumor => '涉政谣言';

  @override
  String get sharedReportReasonSocialRumor => '涉社会事件谣言';

  @override
  String get sharedReportReasonFalseInfo => '虚假不实信息';

  @override
  String get sharedReportReasonSpoiler => '剧透';

  @override
  String get sharedReportReasonIrrelevant => '视频不相关';

  @override
  String get sharedReportReasonRaffle => '违规抽奖';

  @override
  String get sharedReportReasonMinors => '青少年不良信息';

  @override
  String get sharedReportReasonOther => '其他';

  @override
  String get sharedCommentReportTitle => '举报评论';

  @override
  String get sharedReportReasonLabel => '举报理由';

  @override
  String get sharedReportDescriptionRequired => '补充说明（必填）';

  @override
  String get sharedReportDescriptionOptional => '补充说明（选填）';

  @override
  String get sharedReportSubmit => '提交举报';

  @override
  String sharedCommentImageSaved(String path) {
    return '评论图片已保存至 $path';
  }

  @override
  String get sharedCommentImageSaveFailed => '无法保存评论图片，请稍后重试';

  @override
  String sharedCommentVideoLink(String title) {
    return '视频：$title';
  }

  @override
  String get sharedCommentViewImage => '查看评论图片';

  @override
  String get sharedImageLoadFailed => '图片加载失败';

  @override
  String get sharedCommentUploaderLiked => 'UP 主觉得很赞';

  @override
  String get sharedCommentUploaderReplied => 'UP 主回复过';

  @override
  String get sharedCommentPinnedBadge => '置顶';

  @override
  String get sharedCommentDecoration => '评论装扮';

  @override
  String sharedCommentDecorationFan(String name, String number) {
    return '$name，粉丝编号 $number';
  }

  @override
  String get sharedLoginFirst => '请先登录后操作';

  @override
  String get sharedCannotOpenBrowser => '无法打开浏览器，请稍后重试';

  @override
  String get sharedCommentImageReadFailed => '无法读取图片，请重新选择 JPG、PNG 或 GIF 图片';

  @override
  String get sharedPlayerNotReady => '播放器尚未就绪';

  @override
  String get sharedCommentsUnavailable => '暂无评论信息';

  @override
  String get sharedCommentSortHot => '最热';

  @override
  String get sharedCommentSortLatest => '最新';

  @override
  String sharedCommentCount(String count) {
    return '$count 条';
  }

  @override
  String get sharedCommentsRefresh => '刷新评论';

  @override
  String get sharedBackToComments => '返回评论';

  @override
  String get sharedCommentDetail => '评论详情';

  @override
  String get sharedCommentAcknowledgeSend => '我已核对结果，允许再次发送';

  @override
  String sharedReplyToUser(String author) {
    return '回复 @$author';
  }

  @override
  String get sharedCancelReply => '取消回复';

  @override
  String get sharedCommentHintTop => '发一条友善的评论';

  @override
  String get sharedCommentHintReply => '发一条友善的回复';

  @override
  String get sharedCommentHintSignedOut => '登录后参与评论';

  @override
  String sharedRemoveImage(int number) {
    return '移除图片 $number';
  }

  @override
  String get sharedCommentImagesRootOnly => '图片仅支持主评论，请取消回复后发布';

  @override
  String get sharedChooseEmoticon => '选择表情';

  @override
  String get sharedCommentAddImages => '添加图片（最多9张，每张10MB）';

  @override
  String get sharedInsertPlaybackTime => '插入当前播放时间';

  @override
  String get sharedSyncToFeed => '同步到动态';

  @override
  String get sharedPublish => '发布';

  @override
  String get sharedSyncToFeedOnPublish => '发布时同步到动态';

  @override
  String get sharedCommentsLoadFailed => '暂时无法加载评论';

  @override
  String get sharedCommentsNoneDisplayable => '当前会话未返回可展示的评论';

  @override
  String get sharedCommentsEmpty => '还没有评论，来聊聊吧';

  @override
  String get sharedCommentsLimitReached => '已显示 500 条评论';

  @override
  String get sharedNoMore => '没有更多了';

  @override
  String get sharedOriginalComment => '原评论';

  @override
  String sharedAllReplies(int count) {
    return '全部回复 $count';
  }

  @override
  String get sharedRetryLoad => '重试加载';

  @override
  String get sharedLoadMore => '加载更多';

  @override
  String get sharedCommentEmoticons => '评论表情包';

  @override
  String get sharedNoEmoticons => '暂无可用表情';

  @override
  String get sharedNotPublic => '暂未公开';

  @override
  String sharedViewAllReplies(int count) {
    return '共 $count 条回复 ›';
  }

  @override
  String get sharedColorWhite => '白色';

  @override
  String get sharedColorRed => '红色';

  @override
  String get sharedColorOrange => '橙色';

  @override
  String get sharedColorAmber => '琥珀色';

  @override
  String get sharedColorGoldenYellow => '金黄色';

  @override
  String get sharedColorYellow => '黄色';

  @override
  String get sharedColorYellowGreen => '黄绿色';

  @override
  String get sharedColorGreen => '绿色';

  @override
  String get sharedColorCyan => '青色';

  @override
  String get sharedColorIndigo => '靛蓝色';

  @override
  String get sharedColorLightBlue => '浅蓝色';

  @override
  String get sharedColorMagenta => '玫红色';

  @override
  String get sharedColorDarkGray => '深灰色';

  @override
  String get sharedColorGray => '灰色';

  @override
  String get sharedColorPink => '粉色';

  @override
  String get sharedColorGold => '金色';

  @override
  String get sharedColorBlue => '蓝色';

  @override
  String get sharedDanmakuModeBottom => '底部';

  @override
  String get sharedDanmakuModeTop => '顶部';

  @override
  String get sharedDanmakuModeScroll => '滚动';

  @override
  String sharedColorSemantics(String label, String hex) {
    return '$label，#$hex';
  }

  @override
  String get sharedDanmakuColorful => '会员彩色';

  @override
  String get sharedDanmakuColorfulVipOnly => '会员彩色（大会员专属）';

  @override
  String get sharedDanmakuSendStyle => '发送弹幕样式';

  @override
  String get sharedDanmakuCloseStylePanel => '关闭样式面板';

  @override
  String get sharedDanmakuPosition => '弹幕位置';

  @override
  String get sharedDanmakuColor => '弹幕颜色';

  @override
  String get sharedDanmakuCustomColor => '自定义颜色';

  @override
  String get sharedDanmakuColorCode => '颜色代码';

  @override
  String get sharedDanmakuColorCodeInvalid => '请输入完整的 6 位颜色代码';

  @override
  String sharedDanmakuPreviewSummary(String mode, String color) {
    return '预览 · $mode · $color';
  }

  @override
  String get sharedDanmakuPreview => '弹幕预览';

  @override
  String get sharedDanmakuColorfulRequiresVip => '会员彩色弹幕需要有效的大会员权益，请选择普通颜色';

  @override
  String get sharedDone => '完成';

  @override
  String get sharedDanmakuStyleSaveFailed => '弹幕样式保存失败，请重试';

  @override
  String sharedDanmakuStyleSemantics(String mode, String color) {
    return '$mode，$color';
  }

  @override
  String get sharedDanmakuOffsetRange => '弹幕偏移请输入 -60 到 60 秒';

  @override
  String get sharedDanmakuShow => '显示弹幕';

  @override
  String get sharedDanmakuHideScrolling => '隐藏滚动弹幕';

  @override
  String get sharedDanmakuArea => '显示区域';

  @override
  String get sharedDanmakuAreaHint => '从顶部向下使用的最大区域，弹幕较少时不会铺满。';

  @override
  String get sharedDanmakuFontScale => '字号缩放';

  @override
  String get sharedDanmakuSpeed => '滚动速度';

  @override
  String get sharedDanmakuLineSpacing => '弹幕行距';

  @override
  String get sharedDanmakuLineSpacingHint => '上一行文字底部到下一行文字顶部的距离，0 时两行紧挨着。';

  @override
  String get sharedDanmakuOpacity => '不透明度';

  @override
  String get sharedDanmakuTopMargin => '顶部距离';

  @override
  String get sharedDanmakuMaxOnScreen => '同屏数量（0 为自动）';

  @override
  String get sharedDanmakuUnitItems => ' 条';

  @override
  String get sharedDanmakuMaxOnScreenHint =>
      '同屏最多 120 条；实际数量还受每秒数量、显示区域和防重叠轨道限制。';

  @override
  String get sharedDanmakuMaxPerSecond => '每秒最大数量（0 为不限）';

  @override
  String get sharedDanmakuFont => '弹幕字体';

  @override
  String sharedSystemFontNamed(String family) {
    return '系统字体：$family';
  }

  @override
  String get sharedDanmakuOffsetSeconds => '弹幕偏移（秒）';

  @override
  String get sharedDanmakuOffsetHint => '正数延后，负数提前；直播仅支持延后';

  @override
  String get sharedUnitSeconds => '秒';

  @override
  String get sharedDanmakuApplyOffset => '应用弹幕偏移';

  @override
  String get sharedDanmakuOffsetMinusOne => '-1 秒';

  @override
  String get sharedDanmakuOffsetPlusOne => '+1 秒';

  @override
  String get sharedDanmakuOffsetReset => '重置偏移';

  @override
  String get sharedDanmakuBold => '字体加粗';

  @override
  String get sharedDanmakuStyle => '弹幕样式';

  @override
  String get sharedDanmakuStyleShadow => '阴影';

  @override
  String get sharedDanmakuStyleStroke => '描边';

  @override
  String get sharedDanmakuStylePlain => '无效果';

  @override
  String get sharedDanmakuMergeDuplicates => '合并重复弹幕';

  @override
  String get sharedDanmakuBlockLevel => '屏蔽等级（0 为不屏蔽，仅点播）';

  @override
  String get sharedDanmakuUnitLevel => ' 级';

  @override
  String get sharedDanmakuShowVipColor => '显示会员彩色弹幕';

  @override
  String get sharedDanmakuBlockColored => '屏蔽彩色弹幕';

  @override
  String get sharedDanmakuTop => '顶部弹幕';

  @override
  String get sharedDanmakuBottom => '底部弹幕';

  @override
  String get sharedDanmakuKeywordBlockTitle => '关键词屏蔽（最多 200 项，每项 100 字）';

  @override
  String get sharedDanmakuKeywordBlockHint => '输入要屏蔽的关键词';

  @override
  String get sharedDanmakuAddKeyword => '添加关键词';

  @override
  String get sharedCollapseBottomBar => '收起底栏';

  @override
  String get sharedExpandBottomBar => '展开底栏';

  @override
  String get sharedCollapseSidebar => '收起侧栏';

  @override
  String get sharedExpandSidebar => '展开侧栏';

  @override
  String get sharedBackToList => '返回列表';

  @override
  String get sharedFavoriteOrderRecentlySaved => '最近收藏';

  @override
  String get sharedFavoriteOrderMostPlayed => '最多播放';

  @override
  String get sharedFavoriteOrderRecentlyPublished => '最近投稿';

  @override
  String get sharedSearchScope => '搜索范围';

  @override
  String get sharedFavoriteScopeCurrent => '当前收藏夹';

  @override
  String get sharedFavoriteScopeAll => '我的全部收藏';

  @override
  String get sharedFavoriteSearchAllHint => '搜索我的全部收藏';

  @override
  String get sharedFavoriteSearchFolderHint => '搜索夹内视频';

  @override
  String get sharedFavoriteSearchTooltip => '搜索收藏';

  @override
  String sharedSortBy(String order) {
    return '排序方式（$order）';
  }

  @override
  String get sharedImageLoadingOriginal => '正在加载原图…';

  @override
  String get sharedImageLoadingPreview => '正在加载预览图…';

  @override
  String get sharedImageViewOriginal => '查看原图';

  @override
  String get sharedRetry => '重试';

  @override
  String sharedImageOriginalIndexed(int number) {
    return '原图 $number';
  }

  @override
  String sharedImagePreviewIndexed(int number) {
    return '预览图 $number';
  }

  @override
  String get sharedImageDecodeFailed => '图片解码失败';

  @override
  String get sharedImageSave => '保存图片';

  @override
  String get sharedImageSavePreview => '保存预览图';

  @override
  String get sharedImageCopy => '复制图片';

  @override
  String get sharedImageCopyPreview => '复制预览图';

  @override
  String get sharedImageFitWindow => '适应窗口';

  @override
  String get sharedImageActualSize => '实际大小';

  @override
  String get sharedImageZoomOut => '缩小';

  @override
  String get sharedImageZoomIn => '放大';

  @override
  String get sharedImagePrevious => '上一张';

  @override
  String get sharedImageNext => '下一张';

  @override
  String get sharedImageClose => '关闭图片';

  @override
  String get sharedImageDownscaledNotice => '大图采用缩小预览，保存和复制使用原图';

  @override
  String get sharedStateLoading => '正在加载…';

  @override
  String get sharedStateLoadFailed => '加载失败，请稍后再试';

  @override
  String get sharedRefreshList => '刷新列表';

  @override
  String get sharedBackToTop => '回到顶部';

  @override
  String get sharedTop => '顶部';

  @override
  String get sharedCollapseInfoPanel => '收起右侧信息栏';

  @override
  String get sharedExpandInfoPanel => '展开右侧信息栏';

  @override
  String get sharedKeySpace => '空格';

  @override
  String sharedShortcutHint(String label, String key) {
    return '$label（$key）';
  }

  @override
  String get sharedLiveBadgeLive => '直播中';

  @override
  String get sharedLiveBadgeOffline => '未开播';

  @override
  String get sharedLiveBadgeGeneric => '直播';

  @override
  String get sharedUserAvatar => '用户头像';

  @override
  String sharedUserAvatarNamed(String name) {
    return '$name 的头像';
  }

  @override
  String sharedRateOptionsTitle(int count, int max) {
    return '倍速选项（$count/$max）';
  }

  @override
  String sharedRateDelete(String rate) {
    return '删除 $rate';
  }

  @override
  String get sharedRateAdd => '添加倍速';

  @override
  String get sharedRateOptionsHint =>
      '最多 9 项，0.5x、1.0x、2.0x 固定保留。删除默认倍速后回到 1.0x。';

  @override
  String get sharedRateInvalid => '请输入 0.25～5.0，最多两位小数';

  @override
  String get sharedRateExists => '该倍速已存在';

  @override
  String get sharedRateFieldLabel => '播放倍速';

  @override
  String get sharedRateFieldHint => '例如 1.75';

  @override
  String get sharedRateFieldHelper => '0.25～5.0，最多两位小数';

  @override
  String get sharedAdd => '添加';

  @override
  String get sharedControlsModeTitle => '播放器控件交互';

  @override
  String get sharedControlsModeClick => '点击';

  @override
  String get sharedControlsModeDynamic => '动态';

  @override
  String get sharedControlsModeClickHint =>
      '点击画面切换控件显示与隐藏，鼠标在播放器内移动或操作控件后重新计时，静止 5 秒自动淡出。悬停在控件上、拖动、输入或打开菜单时保持显示，结束后重新计时。';

  @override
  String get sharedControlsModeDynamicHint =>
      '鼠标移入或移动时淡入控件，静止 2.5 秒或移出画面时淡出。悬停在控件上时保持显示，移开控件后重新计时。点击视频画面播放／暂停；点击直播画面不暂停，也不切换控件。';

  @override
  String get sharedFontListUnsupported => '此平台暂不提供已安装字体列表，可使用内置字体或系统默认';

  @override
  String get sharedFontPick => '选择系统字体';

  @override
  String get sharedFontPickSubtitle => '从已安装字体中搜索并预览';

  @override
  String get sharedFontSearch => '搜索字体';

  @override
  String get sharedFontReadFailed => '读取系统字体失败，请刷新重试';

  @override
  String get sharedFontSelectedUnavailable => '已选字体当前不可用，文字由系统回退显示；可重新选择';

  @override
  String get sharedFontNoMatch => '没有匹配的系统字体';

  @override
  String get sharedFontRefreshList => '刷新字体列表';

  @override
  String get sharedFollowSetGroups => '设置分组';

  @override
  String get sharedUnfollow => '取消关注';

  @override
  String get sharedFollowActions => '关注操作';

  @override
  String get sharedProcessing => '处理中';

  @override
  String get sharedFollowing => '已关注';

  @override
  String get sharedFollowRefreshStatus => '刷新关注状态';

  @override
  String get sharedFollow => '关注';

  @override
  String get sharedRefreshStatus => '刷新状态';

  @override
  String get sharedFollowLoadingStatus => '加载关注状态';

  @override
  String get sharedFollowGroupsLoadFailed => '分组加载失败，请重试';

  @override
  String get sharedFollowGroupsEmpty => '暂无可设置的分组';

  @override
  String get sharedSavingShort => '保存中';

  @override
  String get sharedSave => '保存';

  @override
  String sharedCountHundredMillion(String value) {
    return '$value亿';
  }

  @override
  String sharedCountTenThousand(String value) {
    return '$value万';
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
    return '观看 $views，弹幕 $danmaku，时长 $duration';
  }

  @override
  String get sharedWatchLaterStatusUnavailable => '无法读取稍后再看状态，请稍后重试';

  @override
  String get sharedNotInterested => '不感兴趣';

  @override
  String get sharedCancelWatchLater => '取消稍后再看';

  @override
  String get sharedDeleteRecord => '删除记录';

  @override
  String get sharedRemoveFavorite => '取消收藏';

  @override
  String get sharedWatchLaterAdded => '已加入稍后再看';

  @override
  String get sharedAddWatchLater => '添加稍后再看';

  @override
  String get sharedFeedbackNotInterested => '内容不感兴趣';

  @override
  String get sharedFeedbackFewerRecommendations => '将减少此类内容推荐';

  @override
  String get sharedUndoing => '撤销中';

  @override
  String get sharedUndo => '撤销';

  @override
  String get sharedWatchLaterRemoved => '已取消稍后再看';

  @override
  String get sharedWatchLaterSignIn => '请先登录后再操作稍后再看';

  @override
  String get sharedWatchLaterUncertain => '操作结果暂时无法确认，可刷新稍后再看列表核对或重试';

  @override
  String get sharedWatchLaterRemoveFailed => '取消失败，请稍后重试';

  @override
  String get sharedWatchLaterAddFailed => '添加失败，请稍后重试';

  @override
  String get translateContentTitle => '翻译视频标题';

  @override
  String get translateContentDescription =>
      '在标题显示到屏幕上时，将中文视频标题翻译为应用语言。文本会发送到所选翻译服务，结果仅在本次运行内缓存，失败时保留原标题。默认关闭。';

  @override
  String get translateProviderTitle => '翻译服务';

  @override
  String get translateProviderGoogleFree => 'Google 翻译（无需密钥）';

  @override
  String get translateProviderGoogleCloud => 'Google Cloud Translation（API 密钥）';

  @override
  String get translateProviderDeepl => 'DeepL（API 密钥）';

  @override
  String get translateProviderHint =>
      '免费的 Google 选项使用非官方接口，可能被限制或失效。Google Cloud 和 DeepL 更稳定，但需要自己的 API 密钥，密钥保存在系统安全存储中。';

  @override
  String get translateKeyLabel => 'API 密钥';

  @override
  String get translateKeySave => '保存密钥';

  @override
  String get translateKeyRemove => '删除密钥';

  @override
  String get translateKeySaved => '已保存 API 密钥';

  @override
  String get translateKeyRemoved => '已删除 API 密钥';

  @override
  String get translateKeySaveFailed => '无法保存 API 密钥';

  @override
  String get translateKeyStored => '已保存密钥。输入新密钥可替换。';

  @override
  String get translateKeyMissing => '请先添加 API 密钥以使用此服务。';

  @override
  String get translateAction => '翻译';

  @override
  String get translateShowOriginal => '显示原文';

  @override
  String get translateLoading => '正在翻译…';

  @override
  String get translateFailed => '翻译失败，点按重试';

  @override
  String get translateMachineBadge => '机器翻译';

  @override
  String get translateConsentTitle => '发送文本进行翻译？';

  @override
  String translateConsentMessage(String provider) {
    return '你选择翻译的文本会发送到 $provider。点按“翻译”之前不会发送任何内容。';
  }

  @override
  String get translateConsentConfirm => '翻译';
}
