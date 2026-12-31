// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'แอปพาร์ทเนอร์';

  @override
  String get home => 'หน้าแรก';

  @override
  String get homeExitHint => 'กดอีกครั้งเพื่อกลับหน้าจอหลัก';

  @override
  String get devices => 'อุปกรณ์';

  @override
  String get messages => 'ข้อความ';

  @override
  String get me => 'ฉัน';

  @override
  String get scan => 'สแกน';

  @override
  String get scanGuidance => 'วางคิวอาร์โค้ดในกรอบเพื่อบันทึกอัตโนมัติ';

  @override
  String get flashlight => 'ไฟฉาย';

  @override
  String get settings => 'ตั้งค่า';

  @override
  String get login => 'เข้าสู่ระบบ';

  @override
  String get logout => 'ออกจากระบบ';

  @override
  String get username => 'ชื่อผู้ใช้';

  @override
  String get loginAccount => 'บัญชี';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get privacyPolicyOpenFailed => 'เปิดนโยบายความเป็นส่วนตัวไม่ได้';

  @override
  String get loginError => 'เข้าสู่ระบบไม่สำเร็จ';

  @override
  String get loginInvalidCredentials => 'บัญชีหรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get loginDisabled => 'บัญชีถูกระงับ กรุณาติดต่อแพลตฟอร์ม';

  @override
  String get sessionExpired => 'เซสชันหมดอายุ กรุณาเข้าสู่ระบบใหม่';

  @override
  String get messageDetail => 'รายละเอียดข้อความ';

  @override
  String messagePlaceholder(String id) {
    return 'ข้อความ $id';
  }

  @override
  String get retry => 'ลองใหม่';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get confirm => 'ยืนยัน';

  @override
  String get save => 'บันทึก';

  @override
  String get submit => 'ส่ง';

  @override
  String get query => 'ค้นหา';

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get all => 'ทั้งหมด';

  @override
  String get noData => 'ไม่มีข้อมูล';

  @override
  String get copy => 'คัดลอก';

  @override
  String get copied => 'คัดลอกแล้ว';

  @override
  String get back => 'ย้อนกลับ';

  @override
  String get close => 'ปิด';

  @override
  String get loadMore => 'โหลดเพิ่มเติม';

  @override
  String get noMore => 'ไม่มีเพิ่มเติม';

  @override
  String get loadFailed => 'โหลดไม่สำเร็จ';

  @override
  String get tryAgain => 'กรุณาลองใหม่';

  @override
  String get unknownError => 'เกิดข้อผิดพลาด กรุณาลองใหม่ภายหลัง';

  @override
  String get partnerOwner => 'เจ้าของเครื่อง';

  @override
  String get partnerAgent => 'ตัวแทนจำหน่าย';

  @override
  String get partnerCode => 'รหัสพาร์ทเนอร์';

  @override
  String get phone => 'เบอร์โทรศัพท์';

  @override
  String get homeWelcome => 'ยินดีต้อนรับกลับมา';

  @override
  String get homeTodayIncome => 'รายได้วันนี้';

  @override
  String get homeTodayWater => 'ปริมาณน้ำวันนี้';

  @override
  String get homeSettling => 'กำลังชำระ';

  @override
  String get homeWithdrawable => 'ยอดถอนได้';

  @override
  String get homeSettled => 'ชำระแล้ว';

  @override
  String get homeDevices => 'อุปกรณ์ในความดูแล';

  @override
  String get homeOnlineDevices => 'อุปกรณ์ออนไลน์';

  @override
  String get homeOfflineDevices => 'อุปกรณ์ออฟไลน์';

  @override
  String get homeAbnormalDevices => 'อุปกรณ์ผิดปกติ';

  @override
  String get deviceFilterAbnormal => 'ผิดปกติ';

  @override
  String get homeMonthOrders => 'คำสั่งซื้อเดือนนี้';

  @override
  String get homeMaintenance => 'อยู่ระหว่างซ่อมบำรุง';

  @override
  String get homeQuickOrders => 'คำสั่งซื้อน้ำ';

  @override
  String get homeQuickProfit => 'คำสั่งซื้อส่วนแบ่ง';

  @override
  String get homeQuickIcCard => 'บัตร IC';

  @override
  String get homeQuickRepair => 'แจ้งซ่อม';

  @override
  String get homeQuickRepairRecords => 'รายการงานซ่อม';

  @override
  String homeSettlingHint(String amount) {
    return 'มียอดกำลังชำระ $amount แตะเพื่อดู';
  }

  @override
  String get deviceSearchHint => 'รหัสหรือชื่ออุปกรณ์';

  @override
  String get deviceOwnership => 'ความเป็นเจ้าของอุปกรณ์';

  @override
  String get ownershipAll => 'ทั้งหมด';

  @override
  String get ownershipSelf => 'ดำเนินการเอง';

  @override
  String get ownershipRental => 'เช่า';

  @override
  String get todayVolume => 'น้ำที่ขายวันนี้';

  @override
  String get tenureVolume => 'น้ำที่ขายสะสม';

  @override
  String get networkOnline => 'ออนไลน์';

  @override
  String get networkOffline => 'ออฟไลน์';

  @override
  String get runStandby => 'สแตนด์บาย';

  @override
  String get runDispensing => 'กำลังจ่ายน้ำ';

  @override
  String get runMaintenance => 'ซ่อมบำรุง';

  @override
  String get runPoweredOff => 'ปิดเครื่อง';

  @override
  String get noDevices => 'ยังไม่มีอุปกรณ์';

  @override
  String get deviceDetail => 'รายละเอียดอุปกรณ์';

  @override
  String get deviceInfo => 'ข้อมูลอุปกรณ์';

  @override
  String get deviceLocation => 'ตำแหน่งที่ตั้ง';

  @override
  String get deviceWaterLevel => 'ระดับน้ำ';

  @override
  String get deviceTds => 'ค่า TDS';

  @override
  String get deviceTdsRaw => 'ค่า TDS น้ำดิบ';

  @override
  String get deviceTdsPure => 'ค่า TDS น้ำบริสุทธิ์';

  @override
  String get deviceTdsMineral => 'ค่า TDS น้ำแร่';

  @override
  String get waterLevelHigh => 'สูง';

  @override
  String get waterLevelMedium => 'ปานกลาง';

  @override
  String get waterLevelLow => 'ต่ำ';

  @override
  String deviceRecentOrders(String count) {
    return 'คำสั่งซื้อน้ำ (ล่าสุด $count รายการ)';
  }

  @override
  String get deviceActiveWorkOrders => 'งานซ่อมที่ดำเนินอยู่';

  @override
  String deviceHistoryWorkOrders(String count) {
    return 'ประวัติงานซ่อม (ล่าสุด $count รายการ)';
  }

  @override
  String get startRepair => 'แจ้งซ่อม';

  @override
  String get viewAll => 'ดูทั้งหมด';

  @override
  String get orders => 'คำสั่งซื้อน้ำ';

  @override
  String get orderSearchHint => 'รหัสหรือชื่ออุปกรณ์';

  @override
  String get orderDateAll => 'ทั้งหมด';

  @override
  String get orderDateFilter => 'ช่วงเวลา';

  @override
  String get orderDateToday => 'วันนี้';

  @override
  String get orderDateWeek => 'สัปดาห์นี้';

  @override
  String get orderDateMonth => 'เดือนนี้';

  @override
  String get orderDateCustom => 'กำหนดเอง';

  @override
  String get orderStartDate => 'วันที่เริ่ม';

  @override
  String get orderEndDate => 'วันที่สิ้นสุด';

  @override
  String get orderNo => 'เลขที่คำสั่งซื้อ';

  @override
  String get waterType => 'ประเภทน้ำ';

  @override
  String get waterTypePure => 'น้ำบริสุทธิ์';

  @override
  String get waterTypeMineral => 'น้ำแร่';

  @override
  String get waterTypePureShort => 'น้ำบริสุทธิ์';

  @override
  String get waterTypeMineralShort => 'น้ำแร่';

  @override
  String get volumeLabel => 'ปริมาณน้ำ';

  @override
  String get amountLabel => 'จำนวนเงิน';

  @override
  String get timeLabel => 'เวลา';

  @override
  String get noOrders => 'ไม่มีคำสั่งซื้อน้ำ';

  @override
  String get profitOrders => 'คำสั่งซื้อส่วนแบ่ง';

  @override
  String get profitApplyWithdraw => 'ขอถอนเงิน';

  @override
  String profitBelowMin(String available, String threshold) {
    return 'ถอนได้ $available ต่ำกว่าขั้นต่ำ $threshold';
  }

  @override
  String get profitPayoutNotRegistered =>
      'กรุณากรอกข้อมูลบัญชีรับเงินก่อนขอถอนเงิน';

  @override
  String get profitPayoutNotReady =>
      'บัญชีรับเงินยังไม่พร้อม กรุณาไปที่บัญชีรับเงินเพื่อดูสาเหตุ';

  @override
  String get profitNoWithdrawable => 'ยังมียอดถอนได้';

  @override
  String get profitActiveWithdrawal => 'มีคำขอถอนเงินที่ยังไม่เสร็จสิ้น';

  @override
  String get profitPartnerDisabled => 'บัญชีถูกระงับ ไม่สามารถถอนเงินได้';

  @override
  String get profitBlockedGeneric => 'ยังไม่สามารถขอถอนเงินได้ในขณะนี้';

  @override
  String get profitNoBills => 'ยังไม่มีคำสั่งซื้อส่วนแบ่ง';

  @override
  String profitMinWithdrawHint(String amount) {
    return 'ยอดถอนขั้นต่ำ $amount';
  }

  @override
  String get withdrawApplyTitle => 'ขอถอนเงิน';

  @override
  String get withdrawCurrentAmount => 'ยอดที่ขอถอนครั้งนี้';

  @override
  String withdrawConfirmTitle(String amount) {
    return 'ยืนยันขอถอนเงิน $amount?';
  }

  @override
  String get withdrawConfirmNote =>
      'หลังส่งคำขอจะเข้าสู่ขั้นตอนรออนุมัติ สามารถดูผลการอนุมัติได้ในบันทึกการถอนเงิน';

  @override
  String get withdrawSubmit => 'ยืนยันคำขอ';

  @override
  String get withdrawSubmitted => 'ส่งคำขอถอนเงินแล้ว';

  @override
  String get viewWithdrawalRecords => 'ดูประวัติการถอนเงิน';

  @override
  String get billDetail => 'รายละเอียดบิล';

  @override
  String get billSummary => 'สรุปบิล';

  @override
  String get billPureProfit => 'ส่วนแบ่งน้ำบริสุทธิ์';

  @override
  String get billMineralProfit => 'ส่วนแบ่งน้ำแร่';

  @override
  String get billTotalProfit => 'รวมส่วนแบ่งทั้งหมด';

  @override
  String get billTotal => 'รวมทั้งหมด';

  @override
  String get billOrderDetails => 'รายละเอียดคำสั่งซื้อน้ำ';

  @override
  String get billDeviceCount => 'จำนวนอุปกรณ์';

  @override
  String get billOrderCount => 'จำนวนคำสั่งซื้อ';

  @override
  String get billTotalVolume => 'ปริมาณน้ำรวม';

  @override
  String get withdrawalRecords => 'ประวัติการถอนเงิน';

  @override
  String get withdrawalNo => 'เลขที่ใบอนุมัติ';

  @override
  String get withdrawalAppliedAmount => 'ยอดที่ขอ';

  @override
  String get withdrawalPayAmount => 'ยอดโอน';

  @override
  String get withdrawalStatus => 'สถานะ';

  @override
  String get withdrawalStatusPendingApproval => 'รออนุมัติ';

  @override
  String get withdrawalStatusPaying => 'กำลังโอน';

  @override
  String get withdrawalStatusFailed => 'โอนไม่สำเร็จ';

  @override
  String get withdrawalStatusPaid => 'โอนแล้ว';

  @override
  String get withdrawalStatusRejected => 'ถูกปฏิเสธ';

  @override
  String get withdrawalDetail => 'รายละเอียดการถอนเงิน';

  @override
  String get withdrawalInfo => 'ข้อมูลการถอนเงิน';

  @override
  String get withdrawalTimeline => 'ความคืบหน้า';

  @override
  String get withdrawalTransferNo => 'เลขที่ธุรกรรม';

  @override
  String get withdrawalPayoutAccount => 'บัญชีรับเงิน';

  @override
  String get withdrawalAdjustReason => 'เหตุผลการปรับยอด';

  @override
  String get withdrawalRejectReason => 'เหตุผลการปฏิเสธ';

  @override
  String get withdrawalFailureReason => 'สาเหตุที่ล้มเหลว';

  @override
  String get noWithdrawals => 'ยังไม่มีประวัติการถอนเงิน';

  @override
  String get withdrawalAll => 'ทั้งหมด';

  @override
  String get withdrawalSearchHint => 'เลขที่ใบอนุมัติ';

  @override
  String get myProfile => 'ฉัน';

  @override
  String get payoutAccountTitle => 'บัญชีรับเงิน';

  @override
  String get menuRepair => 'รายการงานซ่อม';

  @override
  String get menuIcCard => 'บัตร IC';

  @override
  String get menuRechargeRecords => 'ประวัติการเติมเงิน';

  @override
  String get menuPayoutAccount => 'บัญชีรับเงิน';

  @override
  String get logoutConfirmTitle => 'ออกจากระบบ';

  @override
  String get logoutConfirmMessage => 'ยืนยันออกจากบัญชีปัจจุบัน?';

  @override
  String get payoutNotRegistered => 'ยังไม่ลงทะเบียน';

  @override
  String get payoutReady => 'พร้อมแล้ว';

  @override
  String get payoutNotReady => 'ยังไม่พร้อม';

  @override
  String get repairOrders => 'รายการงานซ่อม';

  @override
  String get repairTabActive => 'กำลังดำเนินการ';

  @override
  String get repairTabHistory => 'ประวัติ';

  @override
  String get createRepair => 'แจ้งซ่อม';

  @override
  String get repairDeviceMissing => 'ข้อมูลอุปกรณ์ไม่ครบถ้วน';

  @override
  String get repairProblemType => 'ประเภทปัญหา';

  @override
  String get repairProblemDeviceFault => 'อุปกรณ์ขัดข้อง';

  @override
  String get repairProblemFilterExpired => 'ไส้กรองหมดอายุ';

  @override
  String get repairProblemNoExternalWater => 'น้ำประปาหยุดจ่าย';

  @override
  String get repairProblemOther => 'อื่นๆ';

  @override
  String deviceActiveAlarms(String count) {
    return 'การแจ้งเตือนที่ยังไม่ได้รับการจัดการ (ล่าสุด $count รายการ)';
  }

  @override
  String get problemOffline => 'อุปกรณ์ออฟไลน์';

  @override
  String get problemFlowMeterFault => 'มิเตอร์วัดการไหลเสีย';

  @override
  String get problemLowWaterLevel => 'ระดับน้ำต่ำเป็นเวลานาน';

  @override
  String get problemBoardOffline => 'บอร์ดน้ำขาดการเชื่อมต่อ';

  @override
  String get problemTdsExceeds => 'TDSน้ำ RO สูงเกิน';

  @override
  String get problemTdsMineralExceeds => 'TDSน้ำแร่สูงเกิน';

  @override
  String get problemWaterLevelAbnormal => 'ระดับน้ำผิดปกติ';

  @override
  String get problemWaterMeterReadFailure => 'อ่านมิเตอร์น้ำล้มเหลว';

  @override
  String get problemElectricityMeterReadFailure => 'อ่านมิเตอร์ไฟฟ้าล้มเหลว';

  @override
  String get problemIccardSyncFailure => 'ซิงค์ยอด IC ล้มเหลว';

  @override
  String get problemFilterExpiring => 'ไส้กรองใกล้หมดอายุ';

  @override
  String get problemDeviceInstallation => 'ติดตั้งอุปกรณ์';

  @override
  String get problemDeviceTransfer => 'ย้ายอุปกรณ์';

  @override
  String get repairDescription => 'รายละเอียดปัญหา';

  @override
  String get repairDescriptionHint => 'กรุณาอธิบายปัญหาที่พบ';

  @override
  String get repairDescriptionRequired => 'กรุณากรอกรายละเอียดปัญหา';

  @override
  String get repairPhotos => 'รูปถ่ายหน้างาน';

  @override
  String get repairAddPhoto => 'ถ่ายรูป';

  @override
  String get repairPhotosHint =>
      'สูงสุด 5 รูป ถ่ายหน้างานเท่านั้น รูปละไม่เกิน 5MB';

  @override
  String get repairSubmit => 'ส่งคำแจ้งซ่อม';

  @override
  String get repairConfirmTitle => 'ยืนยันการแจ้งซ่อม';

  @override
  String repairConfirmMessage(
    String device,
    String sn,
    String type,
    String description,
  ) {
    return 'อุปกรณ์: $device\nSN: $sn\nประเภท: $type\nรายละเอียด: $description';
  }

  @override
  String get repairSubmitted => 'ส่งคำแจ้งซ่อมแล้ว';

  @override
  String get repairCancel => 'ยกเลิกการแจ้งซ่อม';

  @override
  String get repairCancelConfirmTitle => 'ยกเลิกการแจ้งซ่อม';

  @override
  String get repairCancelConfirmMessage => 'ยืนยันยกเลิกงานแจ้งซ่อมนี้?';

  @override
  String get repairCancelSuccess => 'ยกเลิกการแจ้งซ่อมแล้ว';

  @override
  String get workOrderStatus => 'สถานะงานซ่อม';

  @override
  String get workOrderPendingReceive => 'รอรับงาน';

  @override
  String get workOrderProcessing => 'กำลังดำเนินการ';

  @override
  String get workOrderCompleted => 'เสร็จสิ้น';

  @override
  String get workOrderClosed => 'ปิดแล้ว';

  @override
  String get workOrderAssignee => 'ช่างผู้รับผิดชอบ';

  @override
  String get workOrderTimeline => 'ความคืบหน้างานซ่อม';

  @override
  String get workOrderDescription => 'รายละเอียดปัญหา';

  @override
  String get workOrderClosedReason => 'เหตุผลการปิด';

  @override
  String get noWorkOrders => 'ยังไม่มีรายการงานซ่อม';

  @override
  String get msgTypeAll => 'ทั้งหมด';

  @override
  String get msgTypeDeviceAlert => 'อุปกรณ์ผิดปกติ';

  @override
  String get msgTypeWorkOrder => 'แจ้งเตือนงานซ่อม';

  @override
  String get msgTypeAnnouncement => 'ประกาศระบบ';

  @override
  String get msgTypeBusiness => 'แจ้งเตือนธุรกิจ';

  @override
  String get markAllRead => 'อ่านทั้งหมด';

  @override
  String get markAllReadConfirmTitle => 'อ่านทั้งหมด';

  @override
  String get markAllReadConfirmMessage =>
      'ยืนยันทำเครื่องหมายข้อความทั้งหมดว่าอ่านแล้ว?';

  @override
  String markAllReadDone(String count) {
    return 'ทำเครื่องหมายอ่านแล้ว $count ข้อความ';
  }

  @override
  String get noMessages => 'ยังไม่มีข้อความ';

  @override
  String get messageNotFound => 'ไม่พบข้อความ';

  @override
  String get backToMessageCenter => 'กลับไปที่ศูนย์ข้อความ';

  @override
  String get messageDetailLoadFailed => 'โหลดรายละเอียดข้อความไม่สำเร็จ';

  @override
  String get historyAnnouncement => 'ประกาศย้อนหลัง';

  @override
  String get messageResultApproved => 'อนุมัติแล้ว';

  @override
  String get messageResultRejected => 'ถูกปฏิเสธ';

  @override
  String get goHandle => 'ไปดำเนินการ';

  @override
  String get messagePublisher => 'ผู้เผยแพร่';

  @override
  String get messagePublisherPlatform => 'แพลตฟอร์ม';

  @override
  String get messageRelatedDevice => 'ดูอุปกรณ์';

  @override
  String get messageRelatedWorkOrder => 'ดูงานซ่อม';

  @override
  String get messageRelatedBillDetail => 'ดูรายละเอียดบิล';

  @override
  String get messageRelatedWithdrawal => 'ดูรายละเอียดการถอนเงิน';

  @override
  String get messageAnnouncementUnavailable => 'ประกาศถูกนำออกหรือไม่มีอยู่';

  @override
  String get icCardQuery => 'ตรวจสอบบัตร IC';

  @override
  String get icCardNo => 'หมายเลขบัตร IC';

  @override
  String get icCardHint => 'กรุณากรอกเลขบัตร 9 หลัก';

  @override
  String get icCardQueryAction => 'ค้นหา';

  @override
  String get icCardNormal => 'ปกติ';

  @override
  String get icCardDisabled => 'ถูกระงับ';

  @override
  String get icCardPendingMatch => 'รอจับคู่';

  @override
  String get icCardBalance => 'ยอดคงเหลือ';

  @override
  String get icCardNegativeHint => 'มียอดใช้เกินแบบออฟไลน์ รอการดูแลหลังการขาย';

  @override
  String get icCardRecharge => 'เติมเงิน';

  @override
  String get icCardRechargeAmount => 'จำนวนเงินเติม';

  @override
  String get icCardCustomAmount => 'กำหนดจำนวนเอง';

  @override
  String get icCardRechargeNow => 'เติมเงินตอนนี้';

  @override
  String icCardRecentLedgers(String count) {
    return 'บันทึกรายการ (ล่าสุด $count รายการ)';
  }

  @override
  String get icCardLedgerTypeConsume => 'ใช้จ่าย';

  @override
  String get icCardLedgerTypeRecharge => 'เติมเงิน';

  @override
  String get icCardLedgerTypeIssue => 'ออกบัตร';

  @override
  String get icCardLedgerTypeMatch => 'จับคู่';

  @override
  String get icCardLedgerTypeDeduct => 'หักยอด';

  @override
  String get icCardLedgerTypeRefund => 'คืนเงิน';

  @override
  String get icCardLedgerTypeReverse => 'กลับรายการ';

  @override
  String get icCardLedgerTypeDisable => 'ระงับการใช้งาน';

  @override
  String get icCardLedgerTypeEnable => 'เปิดใช้งาน';

  @override
  String get icCardLedgerTypeSystem => 'ระบบ';

  @override
  String get icCardLedgerBalance => 'ยอดคงเหลือ';

  @override
  String get icCardNotFound => 'ไม่พบหมายเลขบัตร';

  @override
  String get icCardInvalid => 'กรุณากรอกเลขบัตร 9 หลัก';

  @override
  String get checkoutTitle => 'ชำระเงิน';

  @override
  String get checkoutResultTitle => 'ผลการชำระเงิน';

  @override
  String get checkoutWaitingResult => 'กำลังตรวจสอบผลการชำระเงิน...';

  @override
  String get checkoutCountdown => 'เวลาชำระเงินที่เหลือ';

  @override
  String get checkoutChannel => 'ช่องทางชำระเงิน';

  @override
  String get checkoutPaidAt => 'เวลาชำระเงิน';

  @override
  String get channelLinePay => 'LINE Pay';

  @override
  String get channelAlipay => 'Alipay';

  @override
  String get channelWechatPay => 'WeChat Pay';

  @override
  String get channelTruemoney => 'TrueMoney';

  @override
  String get channelPromptPay => 'PromptPay';

  @override
  String get channelFpsHkd => 'FPS (HKD)';

  @override
  String get channelFpsCny => 'FPS (CNY)';

  @override
  String get channelCard => 'บัตรธนาคาร';

  @override
  String get checkoutConfirmPay => 'ยืนยันการชำระเงิน';

  @override
  String get checkoutSuccess => 'ชำระเงินสำเร็จ';

  @override
  String get checkoutFailed => 'ชำระเงินไม่สำเร็จ';

  @override
  String get checkoutTimeout => 'หมดเวลาชำระเงิน';

  @override
  String get checkoutTimeoutHint => 'การเติมเงินถูกยกเลิก';

  @override
  String get checkoutSelectChannel => 'กรุณาเลือกช่องทางชำระเงิน';

  @override
  String get rechargeRecords => 'ประวัติการเติมเงิน';

  @override
  String get rechargeTotal => 'ยอดเติมเงินสะสม';

  @override
  String get rechargeOrderNo => 'เลขที่รายการเติมเงิน';

  @override
  String get rechargeStatusPending => 'รอชำระเงิน';

  @override
  String get rechargeStatusPaid => 'ชำระแล้ว';

  @override
  String get rechargeStatusCancelled => 'ยกเลิกแล้ว';

  @override
  String get rechargeAbnormal => 'ผิดปกติ';

  @override
  String get noRechargeRecords => 'ยังไม่มีประวัติการเติมเงิน';

  @override
  String get payoutRecipientType => 'ประเภทผู้รับเงิน';

  @override
  String get payoutIndividual => 'บุคคล';

  @override
  String get payoutCorporation => 'นิติบุคคล';

  @override
  String get payoutRecipientName => 'ชื่อผู้รับเงิน';

  @override
  String get payoutBank => 'ธนาคาร';

  @override
  String get payoutAccountNo => 'เลขบัญชีธนาคาร';

  @override
  String get payoutAccountNoHint => 'กรุณากรอกเลขบัญชีให้ครบ';

  @override
  String get payoutAccountNoKeepHint => 'เว้นว่างเพื่อใช้เลขบัญชีเดิม';

  @override
  String get payoutHolderName => 'ชื่อบัญชี';

  @override
  String get payoutEmail => 'อีเมล';

  @override
  String get payoutEmailHint => 'กรุณากรอกอีเมล';

  @override
  String get payoutTaxId => 'เลขประจำตัวผู้เสียภาษี';

  @override
  String get payoutTaxIdHint => 'กรุณากรอกเลขประจำตัวผู้เสียภาษี';

  @override
  String get payoutTaxIdKeep => 'ใช้ค่าเดิม';

  @override
  String get payoutTaxIdReplace => 'เปลี่ยน';

  @override
  String get payoutTaxIdClear => 'ล้าง';

  @override
  String get payoutHasTaxId => 'ลงทะเบียนเลขผู้เสียภาษีแล้ว';

  @override
  String get payoutVerifyStatus => 'สถานะการยืนยัน';

  @override
  String get payoutVerifyPending => 'รอการยืนยัน';

  @override
  String get payoutVerifyVerified => 'ยืนยันแล้ว';

  @override
  String get payoutVerifyFailed => 'ยืนยันไม่สำเร็จ';

  @override
  String get payoutProviderActive => 'เปิดใช้งานแล้ว';

  @override
  String get payoutProviderInactive => 'ยังไม่เปิดใช้งาน';

  @override
  String get payoutSave => 'บันทึกบัญชีรับเงิน';

  @override
  String get payoutSaved => 'บันทึกข้อมูลบัญชีรับเงินแล้ว';

  @override
  String get payoutHolderMismatchTitle => 'ชื่อบัญชีไม่ตรงกัน';

  @override
  String get payoutHolderMismatchMessage =>
      'ชื่อบัญชีกับชื่อผู้รับเงินไม่ตรงกัน อาจทำให้ธนาคารตรวจสอบไม่ผ่าน ยืนยันบันทึกต่อ?';

  @override
  String get payoutConditionalFields => 'ข้อมูลเพิ่มเติม';

  @override
  String get payoutChangeLog => 'ประวัติการเปลี่ยนแปลง';

  @override
  String get payoutChangeSourcePartner => 'แอปพาร์ทเนอร์';

  @override
  String get payoutChangeSourceWeb => 'แพลตฟอร์ม';

  @override
  String get payoutChangeNoContent => 'ไม่มีการเปลี่ยนแปลงข้อมูล';

  @override
  String get payoutChangeYes => 'ใช่';

  @override
  String get payoutChangeNo => 'ไม่ใช่';

  @override
  String get payoutVerifyFailedHint =>
      'กรุณาตรวจสอบข้อมูลบัญชีรับเงินและบันทึกใหม่';

  @override
  String get payoutNotActiveHint =>
      'บัญชีรับเงินรอการตรวจสอบจากแพลตฟอร์มและธนาคาร';

  @override
  String get payoutBlockerRecipientMissing =>
      'บัญชีรับเงินยังไม่ถูกซิงค์ กรุณาลองใหม่ภายหลัง';

  @override
  String get payoutBlockerPendingVerification => 'บัญชีรับเงินรอการยืนยัน';

  @override
  String get payoutBlockerVerificationFailed =>
      'การยืนยันบัญชีรับเงินไม่สำเร็จ';

  @override
  String get payoutBlockerInactive => 'บัญชีรับเงินยังไม่เปิดใช้งาน';

  @override
  String get payoutBlockerProviderError =>
      'ช่องทางรับเงินผิดปกติ กรุณาลองใหม่ภายหลัง';

  @override
  String get payoutFailureInsufficientBalance => 'ยอดเงินไม่เพียงพอ';

  @override
  String get payoutFailureInvalidRecipient => 'ผู้รับเงินไม่ถูกต้อง';

  @override
  String get payoutRequiredField => 'จำเป็นต้องกรอก';

  @override
  String get payoutAccountLoadFailed => 'โหลดบัญชีรับเงินไม่สำเร็จ';

  @override
  String get deviceModel => 'รุ่นอุปกรณ์';

  @override
  String get deviceStatus => 'สถานะอุปกรณ์';

  @override
  String get billNo => 'เลขที่บิลส่วนแบ่ง';

  @override
  String get workOrderDetail => 'รายละเอียดงานซ่อม';

  @override
  String get workOrderInfo => 'ข้อมูลงานซ่อม';

  @override
  String get checkoutRefreshStatus => 'รีเฟรชผลการชำระเงิน';

  @override
  String get checkoutOpenPay => 'ไปชำระเงิน';

  @override
  String get eventCreated => 'ส่งคำขอ';

  @override
  String get eventApproved => 'อนุมัติแล้ว';

  @override
  String get eventRejected => 'ถูกปฏิเสธ';

  @override
  String get eventPaymentSubmitted => 'ส่งคำสั่งโอน';

  @override
  String get eventPaid => 'โอนแล้ว';

  @override
  String get eventPayFailed => 'โอนไม่สำเร็จ';

  @override
  String get eventRetried => 'โอนใหม่';

  @override
  String get deviceName => 'ชื่ออุปกรณ์';

  @override
  String get workOrderEventCreated => 'สร้างงานซ่อม';

  @override
  String get workOrderEventAssigned => 'มอบหมายช่าง';

  @override
  String get workOrderEventReceived => 'ช่างรับงาน';

  @override
  String get workOrderEventStarted => 'เริ่มดำเนินการ';

  @override
  String get workOrderEventCompleted => 'ดำเนินการเสร็จสิ้น';

  @override
  String get workOrderEventClosed => 'ปิดงานซ่อม';

  @override
  String get checkoutChannelUnavailable => 'ยังไม่เปิดให้ใช้ช่องทางชำระเงินนี้';

  @override
  String get checkoutChannelError =>
      'บริการชำระเงินขัดข้อง กรุณาลองใหม่ภายหลัง';

  @override
  String get language => 'ภาษา';

  @override
  String get selectLanguage => 'เลือกภาษา';

  @override
  String get selectDevice => 'เลือกอุปกรณ์';

  @override
  String get allDevices => 'อุปกรณ์ทั้งหมด';

  @override
  String get noMatchingOptions => 'ไม่มีตัวเลือกที่ตรงกัน';

  @override
  String get selectRecipientType => 'เลือกประเภทผู้รับเงิน';

  @override
  String get selectBank => 'เลือกธนาคาร';

  @override
  String get changePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get currentPassword => 'รหัสผ่านปัจจุบัน';

  @override
  String get newPassword => 'รหัสผ่านใหม่';

  @override
  String get confirmNewPassword => 'ยืนยันรหัสผ่านใหม่';

  @override
  String get changePasswordAction => 'ยืนยันการเปลี่ยน';

  @override
  String get changePasswordIncomplete =>
      'กรุณากรอกรหัสผ่านปัจจุบัน รหัสผ่านใหม่ และยืนยันรหัสผ่านใหม่';

  @override
  String get changePasswordLength => 'รหัสผ่านใหม่ต้องมี 8–64 ตัวอักษร';

  @override
  String get changePasswordMismatch => 'รหัสผ่านใหม่ทั้งสองครั้งไม่ตรงกัน';

  @override
  String get changePasswordSame => 'รหัสผ่านใหม่ต้องไม่เหมือนรหัสผ่านปัจจุบัน';

  @override
  String get changePasswordIncorrect => 'รหัสผ่านปัจจุบันไม่ถูกต้อง';

  @override
  String get changePasswordFailed =>
      'เปลี่ยนรหัสผ่านไม่สำเร็จ กรุณาลองใหม่ภายหลัง';

  @override
  String get changePasswordTooManyAttempts =>
      'ลองบ่อยเกินไป กรุณาลองใหม่ภายหลัง';

  @override
  String get passwordChangedRelogin =>
      'เปลี่ยนรหัสผ่านแล้ว กรุณาเข้าสู่ระบบใหม่';

  @override
  String get deviceRegion => 'ตำแหน่ง';

  @override
  String get deviceAddress => 'ที่อยู่โดยละเอียด';

  @override
  String get workOrderSource => 'ที่มา';

  @override
  String get workOrderSourcePartnerReport => 'เจ้าของแจ้งซ่อม';

  @override
  String get workOrderSourceAlarm => 'อุปกรณ์แจ้งเตือน';

  @override
  String get workOrderSourceManual => 'สร้างโดยเจ้าหน้าที่';

  @override
  String get repairCancelNotAllowed => 'งานซ่อมเข้าสู่การดำเนินการแล้ว';

  @override
  String repairPhotoCount(String count) {
    return 'เพิ่มแล้ว $count/5 รูป';
  }

  @override
  String get icCardNoRequired => 'กรุณากรอกเลขบัตร';

  @override
  String icCardOverLimit(String amount) {
    return 'จำนวนเงินเติมต่อครั้งต้องไม่เกิน $amount';
  }

  @override
  String get icCardEstimatedBalance => 'ยอดคงเหลือหลังเติมเงิน';

  @override
  String get icCardCannotRecharge =>
      'บัตรนี้ไม่สามารถเติมเงินได้ในสถานะปัจจุบัน';

  @override
  String get checkoutRetry => 'ลองใหม่';

  @override
  String get checkoutReturnToQuery => 'กลับไปค้นหา';

  @override
  String get checkoutPayFailedHint =>
      'เกิดข้อผิดพลาดระหว่างชำระเงิน กรุณาลองใหม่';

  @override
  String get msgBusinessDevice => 'ความเป็นเจ้าของอุปกรณ์';

  @override
  String get msgBusinessProfit => 'บิลส่วนแบ่งกำไร';

  @override
  String get msgBusinessWithdrawal => 'การถอนเงิน';
}
