// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '鸥伴';

  @override
  String get home => '首页';

  @override
  String get homeExitHint => '再按一次返回桌面';

  @override
  String get devices => '设备';

  @override
  String get messages => '消息';

  @override
  String get me => '我的';

  @override
  String get scan => '扫码';

  @override
  String get scanGuidance => '将二维码放入框内，自动识别并录入';

  @override
  String get flashlight => '手电筒';

  @override
  String get settings => '设置';

  @override
  String get login => '登录';

  @override
  String get logout => '退出登录';

  @override
  String get username => '用户名';

  @override
  String get loginAccount => '账号';

  @override
  String get password => '密码';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get privacyPolicyOpenFailed => '无法打开隐私政策';

  @override
  String get loginError => '登录失败';

  @override
  String get loginInvalidCredentials => '账号或密码错误';

  @override
  String get loginDisabled => '账号已停用，请联系平台';

  @override
  String get sessionExpired => '会话已失效，请重新登录';

  @override
  String get messageDetail => '消息详情';

  @override
  String messagePlaceholder(String id) {
    return '消息 $id';
  }

  @override
  String get retry => '重试';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确认';

  @override
  String get save => '保存';

  @override
  String get submit => '提交';

  @override
  String get query => '查询';

  @override
  String get reset => '重置';

  @override
  String get all => '全部';

  @override
  String get noData => '暂无数据';

  @override
  String get copy => '复制';

  @override
  String get copied => '已复制';

  @override
  String get back => '返回';

  @override
  String get close => '关闭';

  @override
  String get loadMore => '加载更多';

  @override
  String get noMore => '没有更多了';

  @override
  String get loadFailed => '加载失败';

  @override
  String get tryAgain => '请重试';

  @override
  String get unknownError => '操作失败，请稍后重试';

  @override
  String get partnerOwner => '机主';

  @override
  String get partnerAgent => '代理商';

  @override
  String get partnerCode => '合作方编号';

  @override
  String get phone => '电话';

  @override
  String get homeWelcome => '欢迎回来';

  @override
  String get homeTodayIncome => '今日收入';

  @override
  String get homeTodayWater => '今日打水';

  @override
  String get homeSettling => '结算中';

  @override
  String get homeWithdrawable => '可提现金额';

  @override
  String get homeSettled => '已结算';

  @override
  String get homeDevices => '名下设备';

  @override
  String get homeOnlineDevices => '在线设备';

  @override
  String get homeOfflineDevices => '离线设备';

  @override
  String get homeAbnormalDevices => '异常设备';

  @override
  String get deviceFilterAbnormal => '异常';

  @override
  String get homeMonthOrders => '本月订单';

  @override
  String get homeMaintenance => '维护中';

  @override
  String get homeQuickOrders => '取水订单';

  @override
  String get homeQuickProfit => '分润订单';

  @override
  String get homeQuickIcCard => 'IC 卡';

  @override
  String get homeQuickRepair => '发起报修';

  @override
  String get homeQuickRepairRecords => '工单列表';

  @override
  String homeSettlingHint(String amount) {
    return '有 $amount 结算中，点击查看';
  }

  @override
  String get deviceSearchHint => '设备编码或名称';

  @override
  String get deviceOwnership => '设备归属';

  @override
  String get ownershipAll => '全部归属';

  @override
  String get ownershipSelf => '自营';

  @override
  String get ownershipRental => '租赁';

  @override
  String get todayVolume => '今日售水';

  @override
  String get tenureVolume => '累计售水';

  @override
  String get networkOnline => '在线';

  @override
  String get networkOffline => '离线';

  @override
  String get runStandby => '待机';

  @override
  String get runDispensing => '忙碌';

  @override
  String get runMaintenance => '维护中';

  @override
  String get runPoweredOff => '已关机';

  @override
  String get noDevices => '暂无设备';

  @override
  String get deviceDetail => '设备详情';

  @override
  String get deviceInfo => '设备信息';

  @override
  String get deviceLocation => '投放位置';

  @override
  String get deviceWaterLevel => '水位';

  @override
  String get deviceTds => 'TDS';

  @override
  String get deviceTdsRaw => '原水 TDS';

  @override
  String get deviceTdsPure => '纯水 TDS';

  @override
  String get deviceTdsMineral => '矿化水 TDS';

  @override
  String get waterLevelHigh => '高';

  @override
  String get waterLevelMedium => '中';

  @override
  String get waterLevelLow => '低';

  @override
  String deviceRecentOrders(String count) {
    return '取水订单（最近 $count 条）';
  }

  @override
  String get deviceActiveWorkOrders => '进行中报修';

  @override
  String deviceHistoryWorkOrders(String count) {
    return '历史工单（最近 $count 条）';
  }

  @override
  String get startRepair => '发起报修';

  @override
  String get viewAll => '查看全部';

  @override
  String get orders => '取水订单';

  @override
  String get orderSearchHint => '设备编码或名称';

  @override
  String get orderDateAll => '全部时间';

  @override
  String get orderDateFilter => '时间范围';

  @override
  String get orderDateToday => '今天';

  @override
  String get orderDateWeek => '本周';

  @override
  String get orderDateMonth => '本月';

  @override
  String get orderDateCustom => '自定义';

  @override
  String get orderStartDate => '开始日期';

  @override
  String get orderEndDate => '结束日期';

  @override
  String get orderNo => '订单号';

  @override
  String get waterType => '水类型';

  @override
  String get waterTypePure => '纯水';

  @override
  String get waterTypeMineral => '矿化水';

  @override
  String get waterTypePureShort => '纯';

  @override
  String get waterTypeMineralShort => '矿';

  @override
  String get volumeLabel => '水量';

  @override
  String get amountLabel => '金额';

  @override
  String get timeLabel => '时间';

  @override
  String get noOrders => '暂无取水订单';

  @override
  String get profitOrders => '分润订单';

  @override
  String get profitApplyWithdraw => '申请提现';

  @override
  String profitBelowMin(String available, String threshold) {
    return '可提现 $available，低于提现门槛 $threshold';
  }

  @override
  String get profitPayoutNotRegistered => '请先填写收款信息后再申请提现';

  @override
  String get profitPayoutNotReady => '收款账户未就绪，请前往收款账户查看原因';

  @override
  String get profitNoWithdrawable => '暂无可提现金额';

  @override
  String get profitActiveWithdrawal => '已有未结清的提现申请';

  @override
  String get profitPartnerDisabled => '账号已停用，暂不能提现';

  @override
  String get profitBlockedGeneric => '当前暂不能申请提现';

  @override
  String get profitNoBills => '暂无分润订单';

  @override
  String profitMinWithdrawHint(String amount) {
    return '最低提现金额 $amount';
  }

  @override
  String get withdrawApplyTitle => '申请提现';

  @override
  String get withdrawCurrentAmount => '本次申请金额';

  @override
  String withdrawConfirmTitle(String amount) {
    return '确认申请提现 $amount？';
  }

  @override
  String get withdrawConfirmNote => '提交后进入待审批流程，审批结果可在提现记录中查看。';

  @override
  String get withdrawSubmit => '确认申请';

  @override
  String get withdrawSubmitted => '提现申请已提交';

  @override
  String get viewWithdrawalRecords => '查看提现记录';

  @override
  String get billDetail => '账单明细';

  @override
  String get billSummary => '账单摘要';

  @override
  String get billPureProfit => '纯水分润';

  @override
  String get billMineralProfit => '矿化水分润';

  @override
  String get billTotalProfit => '分润总额';

  @override
  String get billTotal => '总计';

  @override
  String get billOrderDetails => '取水订单明细';

  @override
  String get billDeviceCount => '设备数';

  @override
  String get billOrderCount => '订单数';

  @override
  String get billTotalVolume => '总水量';

  @override
  String get withdrawalRecords => '提现记录';

  @override
  String get withdrawalNo => '审批单号';

  @override
  String get withdrawalAppliedAmount => '申请金额';

  @override
  String get withdrawalPayAmount => '打款金额';

  @override
  String get withdrawalStatus => '状态';

  @override
  String get withdrawalStatusPendingApproval => '待审批';

  @override
  String get withdrawalStatusPaying => '打款中';

  @override
  String get withdrawalStatusFailed => '打款失败';

  @override
  String get withdrawalStatusPaid => '已打款';

  @override
  String get withdrawalStatusRejected => '已驳回';

  @override
  String get withdrawalDetail => '提现详情';

  @override
  String get withdrawalInfo => '提现信息';

  @override
  String get withdrawalTimeline => '进度';

  @override
  String get withdrawalTransferNo => '三方单号';

  @override
  String get withdrawalPayoutAccount => '收款账户';

  @override
  String get withdrawalAdjustReason => '改额原因';

  @override
  String get withdrawalRejectReason => '驳回原因';

  @override
  String get withdrawalFailureReason => '失败原因';

  @override
  String get noWithdrawals => '暂无提现记录';

  @override
  String get withdrawalAll => '全部';

  @override
  String get withdrawalSearchHint => '审批单号';

  @override
  String get myProfile => '我的';

  @override
  String get payoutAccountTitle => '收款账户';

  @override
  String get menuRepair => '工单列表';

  @override
  String get menuIcCard => 'IC 卡';

  @override
  String get menuRechargeRecords => '充值记录';

  @override
  String get menuPayoutAccount => '收款账户';

  @override
  String get logoutConfirmTitle => '退出登录';

  @override
  String get logoutConfirmMessage => '确认退出当前账号？';

  @override
  String get payoutNotRegistered => '未登记';

  @override
  String get payoutReady => '已就绪';

  @override
  String get payoutNotReady => '未就绪';

  @override
  String get repairOrders => '工单列表';

  @override
  String get repairTabActive => '进行中';

  @override
  String get repairTabHistory => '历史';

  @override
  String get createRepair => '发起报修';

  @override
  String get repairDeviceMissing => '缺少设备信息';

  @override
  String get repairProblemType => '问题类型';

  @override
  String get repairProblemDeviceFault => '设备故障';

  @override
  String get repairProblemFilterExpired => '滤芯到期';

  @override
  String get repairProblemNoExternalWater => '外部停水';

  @override
  String get repairProblemOther => '其他';

  @override
  String deviceActiveAlarms(String count) {
    return '未处理告警（最近 $count 条）';
  }

  @override
  String get problemOffline => '设备离线';

  @override
  String get problemFlowMeterFault => '流量计故障';

  @override
  String get problemLowWaterLevel => '长时间水位过低';

  @override
  String get problemBoardOffline => '水机板断连';

  @override
  String get problemTdsExceeds => '纯水口TDS过高';

  @override
  String get problemTdsMineralExceeds => '矿化水口TDS过高';

  @override
  String get problemWaterLevelAbnormal => '水位异常';

  @override
  String get problemWaterMeterReadFailure => '水表读取失败';

  @override
  String get problemElectricityMeterReadFailure => '电表读取失败';

  @override
  String get problemIccardSyncFailure => 'IC卡余额同步失败';

  @override
  String get problemFilterExpiring => '滤芯即将到期';

  @override
  String get problemDeviceInstallation => '设备安装';

  @override
  String get problemDeviceTransfer => '设备转移';

  @override
  String get repairDescription => '问题描述';

  @override
  String get repairDescriptionHint => '请描述遇到的问题';

  @override
  String get repairDescriptionRequired => '请输入问题描述';

  @override
  String get repairPhotos => '现场照片';

  @override
  String get repairAddPhoto => '拍摄照片';

  @override
  String get repairPhotosHint => '最多 5 张，仅支持现场拍摄，单张不超过 5MB';

  @override
  String get repairSubmit => '提交报修';

  @override
  String get repairConfirmTitle => '确认提交报修';

  @override
  String repairConfirmMessage(
    String device,
    String sn,
    String type,
    String description,
  ) {
    return '设备：$device\nSN：$sn\n类型：$type\n描述：$description';
  }

  @override
  String get repairSubmitted => '报修已提交';

  @override
  String get repairCancel => '取消报修';

  @override
  String get repairCancelConfirmTitle => '取消报修';

  @override
  String get repairCancelConfirmMessage => '确认取消该报修工单？';

  @override
  String get repairCancelSuccess => '已取消报修';

  @override
  String get workOrderStatus => '工单状态';

  @override
  String get workOrderPendingReceive => '待接收';

  @override
  String get workOrderProcessing => '处理中';

  @override
  String get workOrderCompleted => '已完成';

  @override
  String get workOrderClosed => '已关闭';

  @override
  String get workOrderAssignee => '负责运维';

  @override
  String get workOrderTimeline => '工单进度';

  @override
  String get workOrderDescription => '问题描述';

  @override
  String get workOrderClosedReason => '关闭原因';

  @override
  String get noWorkOrders => '暂无工单';

  @override
  String get msgTypeAll => '全部';

  @override
  String get msgTypeDeviceAlert => '设备异常';

  @override
  String get msgTypeWorkOrder => '工单通知';

  @override
  String get msgTypeAnnouncement => '系统公告';

  @override
  String get msgTypeBusiness => '业务通知';

  @override
  String get markAllRead => '全部已读';

  @override
  String get markAllReadConfirmTitle => '全部已读';

  @override
  String get markAllReadConfirmMessage => '确认将当前全部消息标为已读？';

  @override
  String markAllReadDone(String count) {
    return '已将 $count 条消息标为已读';
  }

  @override
  String get noMessages => '暂无消息';

  @override
  String get messageNotFound => '消息不存在';

  @override
  String get backToMessageCenter => '返回消息中心';

  @override
  String get messageDetailLoadFailed => '消息详情加载失败';

  @override
  String get historyAnnouncement => '历史公告';

  @override
  String get messageResultApproved => '已通过';

  @override
  String get messageResultRejected => '已驳回';

  @override
  String get goHandle => '去处理';

  @override
  String get messagePublisher => '发布者';

  @override
  String get messagePublisherPlatform => '平台';

  @override
  String get messageRelatedDevice => '查看设备';

  @override
  String get messageRelatedWorkOrder => '查看工单';

  @override
  String get messageRelatedBillDetail => '查看账单明细';

  @override
  String get messageRelatedWithdrawal => '查看提现详情';

  @override
  String get messageAnnouncementUnavailable => '公告已下架或不存在';

  @override
  String get icCardQuery => 'IC 卡查询';

  @override
  String get icCardNo => 'IC 卡号';

  @override
  String get icCardHint => '请输入 9 位卡号';

  @override
  String get icCardQueryAction => '查询';

  @override
  String get icCardNormal => '正常';

  @override
  String get icCardDisabled => '已停用';

  @override
  String get icCardPendingMatch => '待匹配';

  @override
  String get icCardBalance => '当前余额';

  @override
  String get icCardNegativeHint => '存在离线超额消费，待人工售后处理';

  @override
  String get icCardRecharge => '充值';

  @override
  String get icCardRechargeAmount => '充值金额';

  @override
  String get icCardCustomAmount => '自定义金额';

  @override
  String get icCardRechargeNow => '立即充值';

  @override
  String icCardRecentLedgers(String count) {
    return '台账记录（最近 $count 条）';
  }

  @override
  String get icCardLedgerTypeConsume => '消费';

  @override
  String get icCardLedgerTypeRecharge => '充值';

  @override
  String get icCardLedgerTypeIssue => '开卡';

  @override
  String get icCardLedgerTypeMatch => '匹配';

  @override
  String get icCardLedgerTypeDeduct => '扣减';

  @override
  String get icCardLedgerTypeRefund => '退款';

  @override
  String get icCardLedgerTypeReverse => '冲正';

  @override
  String get icCardLedgerTypeDisable => '停用';

  @override
  String get icCardLedgerTypeEnable => '启用';

  @override
  String get icCardLedgerTypeSystem => '系统';

  @override
  String get icCardLedgerBalance => '余额';

  @override
  String get icCardNotFound => '卡号不存在';

  @override
  String get icCardInvalid => '请输入 9 位数字卡号';

  @override
  String get checkoutTitle => '收银台';

  @override
  String get checkoutResultTitle => '支付结果';

  @override
  String get checkoutWaitingResult => '正在确认支付结果…';

  @override
  String get checkoutCountdown => '剩余支付时间';

  @override
  String get checkoutChannel => '支付渠道';

  @override
  String get checkoutPaidAt => '支付时间';

  @override
  String get channelLinePay => 'LINE Pay';

  @override
  String get channelAlipay => '支付宝';

  @override
  String get channelWechatPay => '微信支付';

  @override
  String get channelTruemoney => 'TrueMoney';

  @override
  String get channelPromptPay => 'PromptPay';

  @override
  String get channelFpsHkd => '转数快（港币）';

  @override
  String get channelFpsCny => '转数快（人民币）';

  @override
  String get channelCard => '银行卡';

  @override
  String get checkoutConfirmPay => '确认支付';

  @override
  String get checkoutSuccess => '支付成功';

  @override
  String get checkoutFailed => '支付失败';

  @override
  String get checkoutTimeout => '支付超时';

  @override
  String get checkoutTimeoutHint => '充值已取消';

  @override
  String get checkoutSelectChannel => '请选择支付渠道';

  @override
  String get rechargeRecords => '充值记录';

  @override
  String get rechargeTotal => '累计充值金额';

  @override
  String get rechargeOrderNo => '充值单号';

  @override
  String get rechargeStatusPending => '待支付';

  @override
  String get rechargeStatusPaid => '已支付';

  @override
  String get rechargeStatusCancelled => '已取消';

  @override
  String get rechargeAbnormal => '异常';

  @override
  String get noRechargeRecords => '暂无充值记录';

  @override
  String get payoutRecipientType => '收款方类型';

  @override
  String get payoutIndividual => '个人';

  @override
  String get payoutCorporation => '企业';

  @override
  String get payoutRecipientName => '收款方名称';

  @override
  String get payoutBank => '收款银行';

  @override
  String get payoutAccountNo => '银行账号';

  @override
  String get payoutAccountNoHint => '请输入完整银行账号';

  @override
  String get payoutAccountNoKeepHint => '留空保持原账号';

  @override
  String get payoutHolderName => '账户户名';

  @override
  String get payoutEmail => '邮箱';

  @override
  String get payoutEmailHint => '请输入邮箱';

  @override
  String get payoutTaxId => '税号';

  @override
  String get payoutTaxIdHint => '请输入税号';

  @override
  String get payoutTaxIdKeep => '保持原值';

  @override
  String get payoutTaxIdReplace => '替换';

  @override
  String get payoutTaxIdClear => '清除';

  @override
  String get payoutHasTaxId => '已登记税号';

  @override
  String get payoutVerifyStatus => '验证状态';

  @override
  String get payoutVerifyPending => '待验证';

  @override
  String get payoutVerifyVerified => '已验证';

  @override
  String get payoutVerifyFailed => '验证失败';

  @override
  String get payoutProviderActive => '已激活';

  @override
  String get payoutProviderInactive => '未激活';

  @override
  String get payoutSave => '保存收款账户';

  @override
  String get payoutSaved => '收款信息已保存';

  @override
  String get payoutHolderMismatchTitle => '户名不一致';

  @override
  String get payoutHolderMismatchMessage => '账户户名与收款方名称不一致，可能导致银行校验失败，确认继续保存？';

  @override
  String get payoutConditionalFields => '补充资料';

  @override
  String get payoutChangeLog => '变更记录';

  @override
  String get payoutChangeSourcePartner => '合作端';

  @override
  String get payoutChangeSourceWeb => '管理后台';

  @override
  String get payoutChangeNoContent => '无字段变化';

  @override
  String get payoutChangeYes => '是';

  @override
  String get payoutChangeNo => '否';

  @override
  String get payoutVerifyFailedHint => '请检查收款信息并重新保存';

  @override
  String get payoutNotActiveHint => '收款账户待平台与银行完成核验';

  @override
  String get payoutBlockerRecipientMissing => '收款账户尚未同步，请稍后重试';

  @override
  String get payoutBlockerPendingVerification => '收款账户待验证';

  @override
  String get payoutBlockerVerificationFailed => '收款账户验证失败';

  @override
  String get payoutBlockerInactive => '收款账户未激活';

  @override
  String get payoutBlockerProviderError => '收款渠道异常，请稍后重试';

  @override
  String get payoutFailureInsufficientBalance => '余额不足';

  @override
  String get payoutFailureInvalidRecipient => '收款人无效';

  @override
  String get payoutRequiredField => '此项必填';

  @override
  String get payoutAccountLoadFailed => '收款账户加载失败';

  @override
  String get deviceModel => '设备型号';

  @override
  String get deviceStatus => '设备状态';

  @override
  String get billNo => '分润单号';

  @override
  String get workOrderDetail => '工单详情';

  @override
  String get workOrderInfo => '工单信息';

  @override
  String get checkoutRefreshStatus => '刷新支付结果';

  @override
  String get checkoutOpenPay => '去支付';

  @override
  String get eventCreated => '申请提交';

  @override
  String get eventApproved => '审批通过';

  @override
  String get eventRejected => '已驳回';

  @override
  String get eventPaymentSubmitted => '提交打款';

  @override
  String get eventPaid => '已打款';

  @override
  String get eventPayFailed => '打款失败';

  @override
  String get eventRetried => '重新打款';

  @override
  String get deviceName => '设备名称';

  @override
  String get workOrderEventCreated => '创建报修';

  @override
  String get workOrderEventAssigned => '系统派单';

  @override
  String get workOrderEventReceived => '运维接收';

  @override
  String get workOrderEventStarted => '开始处理';

  @override
  String get workOrderEventCompleted => '处理完成';

  @override
  String get workOrderEventClosed => '工单关闭';

  @override
  String get checkoutChannelUnavailable => '该支付渠道暂未开放';

  @override
  String get checkoutChannelError => '支付渠道异常，请稍后重试';

  @override
  String get language => '语言';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get selectDevice => '选择设备';

  @override
  String get allDevices => '全部设备';

  @override
  String get noMatchingOptions => '没有匹配的选项';

  @override
  String get selectRecipientType => '选择收款方类型';

  @override
  String get selectBank => '选择收款银行';

  @override
  String get changePassword => '修改密码';

  @override
  String get currentPassword => '当前密码';

  @override
  String get newPassword => '新密码';

  @override
  String get confirmNewPassword => '确认新密码';

  @override
  String get changePasswordAction => '确认修改';

  @override
  String get changePasswordIncomplete => '请填写当前密码、新密码和确认新密码';

  @override
  String get changePasswordLength => '新密码长度需为 8～64 位';

  @override
  String get changePasswordMismatch => '两次输入的新密码不一致';

  @override
  String get changePasswordSame => '新密码不能与当前密码相同';

  @override
  String get changePasswordIncorrect => '当前密码不正确';

  @override
  String get changePasswordFailed => '修改密码失败，请稍后重试';

  @override
  String get changePasswordTooManyAttempts => '尝试过于频繁，请稍后再试';

  @override
  String get passwordChangedRelogin => '密码已修改，请重新登录';

  @override
  String get deviceRegion => '位置';

  @override
  String get deviceAddress => '详细地址';

  @override
  String get workOrderSource => '来源';

  @override
  String get workOrderSourcePartnerReport => '机主报修';

  @override
  String get workOrderSourceAlarm => '设备告警';

  @override
  String get workOrderSourceManual => '人工建单';

  @override
  String get repairCancelNotAllowed => '工单已进入处理';

  @override
  String repairPhotoCount(String count) {
    return '已添加 $count/5 张';
  }

  @override
  String get icCardNoRequired => '请输入卡号';

  @override
  String icCardOverLimit(String amount) {
    return '单次充值金额不能超过 $amount';
  }

  @override
  String get icCardEstimatedBalance => '充值后余额';

  @override
  String get icCardCannotRecharge => '该卡当前状态不可充值';

  @override
  String get checkoutRetry => '重试';

  @override
  String get checkoutReturnToQuery => '返回查询';

  @override
  String get checkoutPayFailedHint => '支付过程中出现异常，请重试';

  @override
  String get msgBusinessDevice => '设备归属';

  @override
  String get msgBusinessProfit => '分润账单';

  @override
  String get msgBusinessWithdrawal => '提现通知';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');

  @override
  String get appTitle => '鸥伴';

  @override
  String get home => '首页';

  @override
  String get homeExitHint => '再按一次返回桌面';

  @override
  String get devices => '设备';

  @override
  String get messages => '消息';

  @override
  String get me => '我的';

  @override
  String get scan => '扫码';

  @override
  String get scanGuidance => '将二维码放入框内，自动识别并录入';

  @override
  String get flashlight => '手电筒';

  @override
  String get settings => '设置';

  @override
  String get login => '登录';

  @override
  String get logout => '退出登录';

  @override
  String get username => '用户名';

  @override
  String get loginAccount => '账号';

  @override
  String get password => '密码';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get privacyPolicyOpenFailed => '无法打开隐私政策';

  @override
  String get loginError => '登录失败';

  @override
  String get loginInvalidCredentials => '账号或密码错误';

  @override
  String get loginDisabled => '账号已停用，请联系平台';

  @override
  String get sessionExpired => '会话已失效，请重新登录';

  @override
  String get messageDetail => '消息详情';

  @override
  String messagePlaceholder(String id) {
    return '消息 $id';
  }

  @override
  String get retry => '重试';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确认';

  @override
  String get save => '保存';

  @override
  String get submit => '提交';

  @override
  String get query => '查询';

  @override
  String get reset => '重置';

  @override
  String get all => '全部';

  @override
  String get noData => '暂无数据';

  @override
  String get copy => '复制';

  @override
  String get copied => '已复制';

  @override
  String get back => '返回';

  @override
  String get close => '关闭';

  @override
  String get loadMore => '加载更多';

  @override
  String get noMore => '没有更多了';

  @override
  String get loadFailed => '加载失败';

  @override
  String get tryAgain => '请重试';

  @override
  String get unknownError => '操作失败，请稍后重试';

  @override
  String get partnerOwner => '机主';

  @override
  String get partnerAgent => '代理商';

  @override
  String get partnerCode => '合作方编号';

  @override
  String get phone => '电话';

  @override
  String get homeWelcome => '欢迎回来';

  @override
  String get homeTodayIncome => '今日收入';

  @override
  String get homeTodayWater => '今日打水';

  @override
  String get homeSettling => '结算中';

  @override
  String get homeWithdrawable => '可提现金额';

  @override
  String get homeSettled => '已结算';

  @override
  String get homeDevices => '名下设备';

  @override
  String get homeOnlineDevices => '在线设备';

  @override
  String get homeOfflineDevices => '离线设备';

  @override
  String get homeAbnormalDevices => '异常设备';

  @override
  String get deviceFilterAbnormal => '异常';

  @override
  String get homeMonthOrders => '本月订单';

  @override
  String get homeMaintenance => '维护中';

  @override
  String get homeQuickOrders => '取水订单';

  @override
  String get homeQuickProfit => '分润订单';

  @override
  String get homeQuickIcCard => 'IC 卡';

  @override
  String get homeQuickRepair => '发起报修';

  @override
  String get homeQuickRepairRecords => '工单列表';

  @override
  String homeSettlingHint(String amount) {
    return '有 $amount 结算中，点击查看';
  }

  @override
  String get deviceSearchHint => '设备编码或名称';

  @override
  String get deviceOwnership => '设备归属';

  @override
  String get ownershipAll => '全部归属';

  @override
  String get ownershipSelf => '自营';

  @override
  String get ownershipRental => '租赁';

  @override
  String get todayVolume => '今日售水';

  @override
  String get tenureVolume => '累计售水';

  @override
  String get networkOnline => '在线';

  @override
  String get networkOffline => '离线';

  @override
  String get runStandby => '待机';

  @override
  String get runDispensing => '忙碌';

  @override
  String get runMaintenance => '维护中';

  @override
  String get runPoweredOff => '已关机';

  @override
  String get noDevices => '暂无设备';

  @override
  String get deviceDetail => '设备详情';

  @override
  String get deviceInfo => '设备信息';

  @override
  String get deviceLocation => '投放位置';

  @override
  String get deviceWaterLevel => '水位';

  @override
  String get deviceTds => 'TDS';

  @override
  String get deviceTdsRaw => '原水 TDS';

  @override
  String get deviceTdsPure => '纯水 TDS';

  @override
  String get deviceTdsMineral => '矿化水 TDS';

  @override
  String get waterLevelHigh => '高';

  @override
  String get waterLevelMedium => '中';

  @override
  String get waterLevelLow => '低';

  @override
  String deviceRecentOrders(String count) {
    return '取水订单（最近 $count 条）';
  }

  @override
  String get deviceActiveWorkOrders => '进行中报修';

  @override
  String deviceHistoryWorkOrders(String count) {
    return '历史工单（最近 $count 条）';
  }

  @override
  String get startRepair => '发起报修';

  @override
  String get viewAll => '查看全部';

  @override
  String get orders => '取水订单';

  @override
  String get orderSearchHint => '设备编码或名称';

  @override
  String get orderDateAll => '全部时间';

  @override
  String get orderDateFilter => '时间范围';

  @override
  String get orderDateToday => '今天';

  @override
  String get orderDateWeek => '本周';

  @override
  String get orderDateMonth => '本月';

  @override
  String get orderDateCustom => '自定义';

  @override
  String get orderStartDate => '开始日期';

  @override
  String get orderEndDate => '结束日期';

  @override
  String get orderNo => '订单号';

  @override
  String get waterType => '水类型';

  @override
  String get waterTypePure => '纯水';

  @override
  String get waterTypeMineral => '矿化水';

  @override
  String get waterTypePureShort => '纯';

  @override
  String get waterTypeMineralShort => '矿';

  @override
  String get volumeLabel => '水量';

  @override
  String get amountLabel => '金额';

  @override
  String get timeLabel => '时间';

  @override
  String get noOrders => '暂无取水订单';

  @override
  String get profitOrders => '分润订单';

  @override
  String get profitApplyWithdraw => '申请提现';

  @override
  String profitBelowMin(String available, String threshold) {
    return '可提现 $available，低于提现门槛 $threshold';
  }

  @override
  String get profitPayoutNotRegistered => '请先填写收款信息后再申请提现';

  @override
  String get profitPayoutNotReady => '收款账户未就绪，请前往收款账户查看原因';

  @override
  String get profitNoWithdrawable => '暂无可提现金额';

  @override
  String get profitActiveWithdrawal => '已有未结清的提现申请';

  @override
  String get profitPartnerDisabled => '账号已停用，暂不能提现';

  @override
  String get profitBlockedGeneric => '当前暂不能申请提现';

  @override
  String get profitNoBills => '暂无分润订单';

  @override
  String profitMinWithdrawHint(String amount) {
    return '最低提现金额 $amount';
  }

  @override
  String get withdrawApplyTitle => '申请提现';

  @override
  String get withdrawCurrentAmount => '本次申请金额';

  @override
  String withdrawConfirmTitle(String amount) {
    return '确认申请提现 $amount？';
  }

  @override
  String get withdrawConfirmNote => '提交后进入待审批流程，审批结果可在提现记录中查看。';

  @override
  String get withdrawSubmit => '确认申请';

  @override
  String get withdrawSubmitted => '提现申请已提交';

  @override
  String get viewWithdrawalRecords => '查看提现记录';

  @override
  String get billDetail => '账单明细';

  @override
  String get billSummary => '账单摘要';

  @override
  String get billPureProfit => '纯水分润';

  @override
  String get billMineralProfit => '矿化水分润';

  @override
  String get billTotalProfit => '分润总额';

  @override
  String get billTotal => '总计';

  @override
  String get billOrderDetails => '取水订单明细';

  @override
  String get billDeviceCount => '设备数';

  @override
  String get billOrderCount => '订单数';

  @override
  String get billTotalVolume => '总水量';

  @override
  String get withdrawalRecords => '提现记录';

  @override
  String get withdrawalNo => '审批单号';

  @override
  String get withdrawalAppliedAmount => '申请金额';

  @override
  String get withdrawalPayAmount => '打款金额';

  @override
  String get withdrawalStatus => '状态';

  @override
  String get withdrawalStatusPendingApproval => '待审批';

  @override
  String get withdrawalStatusPaying => '打款中';

  @override
  String get withdrawalStatusFailed => '打款失败';

  @override
  String get withdrawalStatusPaid => '已打款';

  @override
  String get withdrawalStatusRejected => '已驳回';

  @override
  String get withdrawalDetail => '提现详情';

  @override
  String get withdrawalInfo => '提现信息';

  @override
  String get withdrawalTimeline => '进度';

  @override
  String get withdrawalTransferNo => '三方单号';

  @override
  String get withdrawalPayoutAccount => '收款账户';

  @override
  String get withdrawalAdjustReason => '改额原因';

  @override
  String get withdrawalRejectReason => '驳回原因';

  @override
  String get withdrawalFailureReason => '失败原因';

  @override
  String get noWithdrawals => '暂无提现记录';

  @override
  String get withdrawalAll => '全部';

  @override
  String get withdrawalSearchHint => '审批单号';

  @override
  String get myProfile => '我的';

  @override
  String get payoutAccountTitle => '收款账户';

  @override
  String get menuRepair => '工单列表';

  @override
  String get menuIcCard => 'IC 卡';

  @override
  String get menuRechargeRecords => '充值记录';

  @override
  String get menuPayoutAccount => '收款账户';

  @override
  String get logoutConfirmTitle => '退出登录';

  @override
  String get logoutConfirmMessage => '确认退出当前账号？';

  @override
  String get payoutNotRegistered => '未登记';

  @override
  String get payoutReady => '已就绪';

  @override
  String get payoutNotReady => '未就绪';

  @override
  String get repairOrders => '工单列表';

  @override
  String get repairTabActive => '进行中';

  @override
  String get repairTabHistory => '历史';

  @override
  String get createRepair => '发起报修';

  @override
  String get repairDeviceMissing => '缺少设备信息';

  @override
  String get repairProblemType => '问题类型';

  @override
  String get repairProblemDeviceFault => '设备故障';

  @override
  String get repairProblemFilterExpired => '滤芯到期';

  @override
  String get repairProblemNoExternalWater => '外部停水';

  @override
  String get repairProblemOther => '其他';

  @override
  String deviceActiveAlarms(String count) {
    return '未处理告警（最近 $count 条）';
  }

  @override
  String get problemOffline => '设备离线';

  @override
  String get problemFlowMeterFault => '流量计故障';

  @override
  String get problemLowWaterLevel => '长时间水位过低';

  @override
  String get problemBoardOffline => '水机板断连';

  @override
  String get problemTdsExceeds => '纯水口TDS过高';

  @override
  String get problemTdsMineralExceeds => '矿化水口TDS过高';

  @override
  String get problemWaterLevelAbnormal => '水位异常';

  @override
  String get problemWaterMeterReadFailure => '水表读取失败';

  @override
  String get problemElectricityMeterReadFailure => '电表读取失败';

  @override
  String get problemIccardSyncFailure => 'IC卡余额同步失败';

  @override
  String get problemFilterExpiring => '滤芯即将到期';

  @override
  String get problemDeviceInstallation => '设备安装';

  @override
  String get problemDeviceTransfer => '设备转移';

  @override
  String get repairDescription => '问题描述';

  @override
  String get repairDescriptionHint => '请描述遇到的问题';

  @override
  String get repairDescriptionRequired => '请输入问题描述';

  @override
  String get repairPhotos => '现场照片';

  @override
  String get repairAddPhoto => '拍摄照片';

  @override
  String get repairPhotosHint => '最多 5 张，仅支持现场拍摄，单张不超过 5MB';

  @override
  String get repairSubmit => '提交报修';

  @override
  String get repairConfirmTitle => '确认提交报修';

  @override
  String repairConfirmMessage(
    String device,
    String sn,
    String type,
    String description,
  ) {
    return '设备：$device\nSN：$sn\n类型：$type\n描述：$description';
  }

  @override
  String get repairSubmitted => '报修已提交';

  @override
  String get repairCancel => '取消报修';

  @override
  String get repairCancelConfirmTitle => '取消报修';

  @override
  String get repairCancelConfirmMessage => '确认取消该报修工单？';

  @override
  String get repairCancelSuccess => '已取消报修';

  @override
  String get workOrderStatus => '工单状态';

  @override
  String get workOrderPendingReceive => '待接收';

  @override
  String get workOrderProcessing => '处理中';

  @override
  String get workOrderCompleted => '已完成';

  @override
  String get workOrderClosed => '已关闭';

  @override
  String get workOrderAssignee => '负责运维';

  @override
  String get workOrderTimeline => '工单进度';

  @override
  String get workOrderDescription => '问题描述';

  @override
  String get workOrderClosedReason => '关闭原因';

  @override
  String get noWorkOrders => '暂无工单';

  @override
  String get msgTypeAll => '全部';

  @override
  String get msgTypeDeviceAlert => '设备异常';

  @override
  String get msgTypeWorkOrder => '工单通知';

  @override
  String get msgTypeAnnouncement => '系统公告';

  @override
  String get msgTypeBusiness => '业务通知';

  @override
  String get markAllRead => '全部已读';

  @override
  String get markAllReadConfirmTitle => '全部已读';

  @override
  String get markAllReadConfirmMessage => '确认将当前全部消息标为已读？';

  @override
  String markAllReadDone(String count) {
    return '已将 $count 条消息标为已读';
  }

  @override
  String get noMessages => '暂无消息';

  @override
  String get messageNotFound => '消息不存在';

  @override
  String get backToMessageCenter => '返回消息中心';

  @override
  String get messageDetailLoadFailed => '消息详情加载失败';

  @override
  String get historyAnnouncement => '历史公告';

  @override
  String get messageResultApproved => '已通过';

  @override
  String get messageResultRejected => '已驳回';

  @override
  String get goHandle => '去处理';

  @override
  String get messagePublisher => '发布者';

  @override
  String get messagePublisherPlatform => '平台';

  @override
  String get messageRelatedDevice => '查看设备';

  @override
  String get messageRelatedWorkOrder => '查看工单';

  @override
  String get messageRelatedBillDetail => '查看账单明细';

  @override
  String get messageRelatedWithdrawal => '查看提现详情';

  @override
  String get messageAnnouncementUnavailable => '公告已下架或不存在';

  @override
  String get icCardQuery => 'IC 卡查询';

  @override
  String get icCardNo => 'IC 卡号';

  @override
  String get icCardHint => '请输入 9 位卡号';

  @override
  String get icCardQueryAction => '查询';

  @override
  String get icCardNormal => '正常';

  @override
  String get icCardDisabled => '已停用';

  @override
  String get icCardPendingMatch => '待匹配';

  @override
  String get icCardBalance => '当前余额';

  @override
  String get icCardNegativeHint => '存在离线超额消费，待人工售后处理';

  @override
  String get icCardRecharge => '充值';

  @override
  String get icCardRechargeAmount => '充值金额';

  @override
  String get icCardCustomAmount => '自定义金额';

  @override
  String get icCardRechargeNow => '立即充值';

  @override
  String icCardRecentLedgers(String count) {
    return '台账记录（最近 $count 条）';
  }

  @override
  String get icCardLedgerTypeConsume => '消费';

  @override
  String get icCardLedgerTypeRecharge => '充值';

  @override
  String get icCardLedgerTypeIssue => '开卡';

  @override
  String get icCardLedgerTypeMatch => '匹配';

  @override
  String get icCardLedgerTypeDeduct => '扣减';

  @override
  String get icCardLedgerTypeRefund => '退款';

  @override
  String get icCardLedgerTypeReverse => '冲正';

  @override
  String get icCardLedgerTypeDisable => '停用';

  @override
  String get icCardLedgerTypeEnable => '启用';

  @override
  String get icCardLedgerTypeSystem => '系统';

  @override
  String get icCardLedgerBalance => '余额';

  @override
  String get icCardNotFound => '卡号不存在';

  @override
  String get icCardInvalid => '请输入 9 位数字卡号';

  @override
  String get checkoutTitle => '收银台';

  @override
  String get checkoutResultTitle => '支付结果';

  @override
  String get checkoutWaitingResult => '正在确认支付结果…';

  @override
  String get checkoutCountdown => '剩余支付时间';

  @override
  String get checkoutChannel => '支付渠道';

  @override
  String get checkoutPaidAt => '支付时间';

  @override
  String get channelLinePay => 'LINE Pay';

  @override
  String get channelAlipay => '支付宝';

  @override
  String get channelWechatPay => '微信支付';

  @override
  String get channelTruemoney => 'TrueMoney';

  @override
  String get channelPromptPay => 'PromptPay';

  @override
  String get channelFpsHkd => '转数快（港币）';

  @override
  String get channelFpsCny => '转数快（人民币）';

  @override
  String get channelCard => '银行卡';

  @override
  String get checkoutConfirmPay => '确认支付';

  @override
  String get checkoutSuccess => '支付成功';

  @override
  String get checkoutFailed => '支付失败';

  @override
  String get checkoutTimeout => '支付超时';

  @override
  String get checkoutTimeoutHint => '充值已取消';

  @override
  String get checkoutSelectChannel => '请选择支付渠道';

  @override
  String get rechargeRecords => '充值记录';

  @override
  String get rechargeTotal => '累计充值金额';

  @override
  String get rechargeOrderNo => '充值单号';

  @override
  String get rechargeStatusPending => '待支付';

  @override
  String get rechargeStatusPaid => '已支付';

  @override
  String get rechargeStatusCancelled => '已取消';

  @override
  String get rechargeAbnormal => '异常';

  @override
  String get noRechargeRecords => '暂无充值记录';

  @override
  String get payoutRecipientType => '收款方类型';

  @override
  String get payoutIndividual => '个人';

  @override
  String get payoutCorporation => '企业';

  @override
  String get payoutRecipientName => '收款方名称';

  @override
  String get payoutBank => '收款银行';

  @override
  String get payoutAccountNo => '银行账号';

  @override
  String get payoutAccountNoHint => '请输入完整银行账号';

  @override
  String get payoutAccountNoKeepHint => '留空保持原账号';

  @override
  String get payoutHolderName => '账户户名';

  @override
  String get payoutEmail => '邮箱';

  @override
  String get payoutEmailHint => '请输入邮箱';

  @override
  String get payoutTaxId => '税号';

  @override
  String get payoutTaxIdHint => '请输入税号';

  @override
  String get payoutTaxIdKeep => '保持原值';

  @override
  String get payoutTaxIdReplace => '替换';

  @override
  String get payoutTaxIdClear => '清除';

  @override
  String get payoutHasTaxId => '已登记税号';

  @override
  String get payoutVerifyStatus => '验证状态';

  @override
  String get payoutVerifyPending => '待验证';

  @override
  String get payoutVerifyVerified => '已验证';

  @override
  String get payoutVerifyFailed => '验证失败';

  @override
  String get payoutProviderActive => '已激活';

  @override
  String get payoutProviderInactive => '未激活';

  @override
  String get payoutSave => '保存收款账户';

  @override
  String get payoutSaved => '收款信息已保存';

  @override
  String get payoutHolderMismatchTitle => '户名不一致';

  @override
  String get payoutHolderMismatchMessage => '账户户名与收款方名称不一致，可能导致银行校验失败，确认继续保存？';

  @override
  String get payoutConditionalFields => '补充资料';

  @override
  String get payoutChangeLog => '变更记录';

  @override
  String get payoutChangeSourcePartner => '合作端';

  @override
  String get payoutChangeSourceWeb => '管理后台';

  @override
  String get payoutChangeNoContent => '无字段变化';

  @override
  String get payoutChangeYes => '是';

  @override
  String get payoutChangeNo => '否';

  @override
  String get payoutVerifyFailedHint => '请检查收款信息并重新保存';

  @override
  String get payoutNotActiveHint => '收款账户待平台与银行完成核验';

  @override
  String get payoutBlockerRecipientMissing => '收款账户尚未同步，请稍后重试';

  @override
  String get payoutBlockerPendingVerification => '收款账户待验证';

  @override
  String get payoutBlockerVerificationFailed => '收款账户验证失败';

  @override
  String get payoutBlockerInactive => '收款账户未激活';

  @override
  String get payoutBlockerProviderError => '收款渠道异常，请稍后重试';

  @override
  String get payoutFailureInsufficientBalance => '余额不足';

  @override
  String get payoutFailureInvalidRecipient => '收款人无效';

  @override
  String get payoutRequiredField => '此项必填';

  @override
  String get payoutAccountLoadFailed => '收款账户加载失败';

  @override
  String get deviceModel => '设备型号';

  @override
  String get deviceStatus => '设备状态';

  @override
  String get billNo => '分润单号';

  @override
  String get workOrderDetail => '工单详情';

  @override
  String get workOrderInfo => '工单信息';

  @override
  String get checkoutRefreshStatus => '刷新支付结果';

  @override
  String get checkoutOpenPay => '去支付';

  @override
  String get eventCreated => '申请提交';

  @override
  String get eventApproved => '审批通过';

  @override
  String get eventRejected => '已驳回';

  @override
  String get eventPaymentSubmitted => '提交打款';

  @override
  String get eventPaid => '已打款';

  @override
  String get eventPayFailed => '打款失败';

  @override
  String get eventRetried => '重新打款';

  @override
  String get deviceName => '设备名称';

  @override
  String get workOrderEventCreated => '创建报修';

  @override
  String get workOrderEventAssigned => '系统派单';

  @override
  String get workOrderEventReceived => '运维接收';

  @override
  String get workOrderEventStarted => '开始处理';

  @override
  String get workOrderEventCompleted => '处理完成';

  @override
  String get workOrderEventClosed => '工单关闭';

  @override
  String get checkoutChannelUnavailable => '该支付渠道暂未开放';

  @override
  String get checkoutChannelError => '支付渠道异常，请稍后重试';

  @override
  String get language => '语言';

  @override
  String get selectLanguage => '选择语言';

  @override
  String get selectDevice => '选择设备';

  @override
  String get allDevices => '全部设备';

  @override
  String get noMatchingOptions => '没有匹配的选项';

  @override
  String get selectRecipientType => '选择收款方类型';

  @override
  String get selectBank => '选择收款银行';

  @override
  String get changePassword => '修改密码';

  @override
  String get currentPassword => '当前密码';

  @override
  String get newPassword => '新密码';

  @override
  String get confirmNewPassword => '确认新密码';

  @override
  String get changePasswordAction => '确认修改';

  @override
  String get changePasswordIncomplete => '请填写当前密码、新密码和确认新密码';

  @override
  String get changePasswordLength => '新密码长度需为 8～64 位';

  @override
  String get changePasswordMismatch => '两次输入的新密码不一致';

  @override
  String get changePasswordSame => '新密码不能与当前密码相同';

  @override
  String get changePasswordIncorrect => '当前密码不正确';

  @override
  String get changePasswordFailed => '修改密码失败，请稍后重试';

  @override
  String get changePasswordTooManyAttempts => '尝试过于频繁，请稍后再试';

  @override
  String get passwordChangedRelogin => '密码已修改，请重新登录';

  @override
  String get deviceRegion => '位置';

  @override
  String get deviceAddress => '详细地址';

  @override
  String get workOrderSource => '来源';

  @override
  String get workOrderSourcePartnerReport => '机主报修';

  @override
  String get workOrderSourceAlarm => '设备告警';

  @override
  String get workOrderSourceManual => '人工建单';

  @override
  String get repairCancelNotAllowed => '工单已进入处理';

  @override
  String repairPhotoCount(String count) {
    return '已添加 $count/5 张';
  }

  @override
  String get icCardNoRequired => '请输入卡号';

  @override
  String icCardOverLimit(String amount) {
    return '单次充值金额不能超过 $amount';
  }

  @override
  String get icCardEstimatedBalance => '充值后余额';

  @override
  String get icCardCannotRecharge => '该卡当前状态不可充值';

  @override
  String get checkoutRetry => '重试';

  @override
  String get checkoutReturnToQuery => '返回查询';

  @override
  String get checkoutPayFailedHint => '支付过程中出现异常，请重试';

  @override
  String get msgBusinessDevice => '设备归属';

  @override
  String get msgBusinessProfit => '分润账单';

  @override
  String get msgBusinessWithdrawal => '提现通知';
}
