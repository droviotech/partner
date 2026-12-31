import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_th.dart';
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
/// import 'generated/app_localizations.dart';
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
    Locale('th'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In th, this message translates to:
  /// **'แอปพาร์ทเนอร์'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In th, this message translates to:
  /// **'หน้าแรก'**
  String get home;

  /// No description provided for @homeExitHint.
  ///
  /// In th, this message translates to:
  /// **'กดอีกครั้งเพื่อกลับหน้าจอหลัก'**
  String get homeExitHint;

  /// No description provided for @devices.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์'**
  String get devices;

  /// No description provided for @messages.
  ///
  /// In th, this message translates to:
  /// **'ข้อความ'**
  String get messages;

  /// No description provided for @me.
  ///
  /// In th, this message translates to:
  /// **'ฉัน'**
  String get me;

  /// No description provided for @scan.
  ///
  /// In th, this message translates to:
  /// **'สแกน'**
  String get scan;

  /// No description provided for @scanGuidance.
  ///
  /// In th, this message translates to:
  /// **'วางคิวอาร์โค้ดในกรอบเพื่อบันทึกอัตโนมัติ'**
  String get scanGuidance;

  /// No description provided for @flashlight.
  ///
  /// In th, this message translates to:
  /// **'ไฟฉาย'**
  String get flashlight;

  /// No description provided for @settings.
  ///
  /// In th, this message translates to:
  /// **'ตั้งค่า'**
  String get settings;

  /// No description provided for @login.
  ///
  /// In th, this message translates to:
  /// **'เข้าสู่ระบบ'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In th, this message translates to:
  /// **'ออกจากระบบ'**
  String get logout;

  /// No description provided for @username.
  ///
  /// In th, this message translates to:
  /// **'ชื่อผู้ใช้'**
  String get username;

  /// No description provided for @loginAccount.
  ///
  /// In th, this message translates to:
  /// **'บัญชี'**
  String get loginAccount;

  /// No description provided for @password.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่าน'**
  String get password;

  /// No description provided for @privacyPolicy.
  ///
  /// In th, this message translates to:
  /// **'นโยบายความเป็นส่วนตัว'**
  String get privacyPolicy;

  /// No description provided for @privacyPolicyOpenFailed.
  ///
  /// In th, this message translates to:
  /// **'เปิดนโยบายความเป็นส่วนตัวไม่ได้'**
  String get privacyPolicyOpenFailed;

  /// No description provided for @loginError.
  ///
  /// In th, this message translates to:
  /// **'เข้าสู่ระบบไม่สำเร็จ'**
  String get loginError;

  /// No description provided for @loginInvalidCredentials.
  ///
  /// In th, this message translates to:
  /// **'บัญชีหรือรหัสผ่านไม่ถูกต้อง'**
  String get loginInvalidCredentials;

  /// No description provided for @loginDisabled.
  ///
  /// In th, this message translates to:
  /// **'บัญชีถูกระงับ กรุณาติดต่อแพลตฟอร์ม'**
  String get loginDisabled;

  /// No description provided for @sessionExpired.
  ///
  /// In th, this message translates to:
  /// **'เซสชันหมดอายุ กรุณาเข้าสู่ระบบใหม่'**
  String get sessionExpired;

  /// No description provided for @messageDetail.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดข้อความ'**
  String get messageDetail;

  /// No description provided for @messagePlaceholder.
  ///
  /// In th, this message translates to:
  /// **'ข้อความ {id}'**
  String messagePlaceholder(String id);

  /// No description provided for @retry.
  ///
  /// In th, this message translates to:
  /// **'ลองใหม่'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In th, this message translates to:
  /// **'ยกเลิก'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In th, this message translates to:
  /// **'ยืนยัน'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In th, this message translates to:
  /// **'บันทึก'**
  String get save;

  /// No description provided for @submit.
  ///
  /// In th, this message translates to:
  /// **'ส่ง'**
  String get submit;

  /// No description provided for @query.
  ///
  /// In th, this message translates to:
  /// **'ค้นหา'**
  String get query;

  /// No description provided for @reset.
  ///
  /// In th, this message translates to:
  /// **'รีเซ็ต'**
  String get reset;

  /// No description provided for @all.
  ///
  /// In th, this message translates to:
  /// **'ทั้งหมด'**
  String get all;

  /// No description provided for @noData.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีข้อมูล'**
  String get noData;

  /// No description provided for @copy.
  ///
  /// In th, this message translates to:
  /// **'คัดลอก'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In th, this message translates to:
  /// **'คัดลอกแล้ว'**
  String get copied;

  /// No description provided for @back.
  ///
  /// In th, this message translates to:
  /// **'ย้อนกลับ'**
  String get back;

  /// No description provided for @close.
  ///
  /// In th, this message translates to:
  /// **'ปิด'**
  String get close;

  /// No description provided for @loadMore.
  ///
  /// In th, this message translates to:
  /// **'โหลดเพิ่มเติม'**
  String get loadMore;

  /// No description provided for @noMore.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีเพิ่มเติม'**
  String get noMore;

  /// No description provided for @loadFailed.
  ///
  /// In th, this message translates to:
  /// **'โหลดไม่สำเร็จ'**
  String get loadFailed;

  /// No description provided for @tryAgain.
  ///
  /// In th, this message translates to:
  /// **'กรุณาลองใหม่'**
  String get tryAgain;

  /// No description provided for @unknownError.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาด กรุณาลองใหม่ภายหลัง'**
  String get unknownError;

  /// No description provided for @partnerOwner.
  ///
  /// In th, this message translates to:
  /// **'เจ้าของเครื่อง'**
  String get partnerOwner;

  /// No description provided for @partnerAgent.
  ///
  /// In th, this message translates to:
  /// **'ตัวแทนจำหน่าย'**
  String get partnerAgent;

  /// No description provided for @partnerCode.
  ///
  /// In th, this message translates to:
  /// **'รหัสพาร์ทเนอร์'**
  String get partnerCode;

  /// No description provided for @phone.
  ///
  /// In th, this message translates to:
  /// **'เบอร์โทรศัพท์'**
  String get phone;

  /// No description provided for @homeWelcome.
  ///
  /// In th, this message translates to:
  /// **'ยินดีต้อนรับกลับมา'**
  String get homeWelcome;

  /// No description provided for @homeTodayIncome.
  ///
  /// In th, this message translates to:
  /// **'รายได้วันนี้'**
  String get homeTodayIncome;

  /// No description provided for @homeTodayWater.
  ///
  /// In th, this message translates to:
  /// **'ปริมาณน้ำวันนี้'**
  String get homeTodayWater;

  /// No description provided for @homeSettling.
  ///
  /// In th, this message translates to:
  /// **'กำลังชำระ'**
  String get homeSettling;

  /// No description provided for @homeWithdrawable.
  ///
  /// In th, this message translates to:
  /// **'ยอดถอนได้'**
  String get homeWithdrawable;

  /// No description provided for @homeSettled.
  ///
  /// In th, this message translates to:
  /// **'ชำระแล้ว'**
  String get homeSettled;

  /// No description provided for @homeDevices.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ในความดูแล'**
  String get homeDevices;

  /// No description provided for @homeOnlineDevices.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ออนไลน์'**
  String get homeOnlineDevices;

  /// No description provided for @homeOfflineDevices.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ออฟไลน์'**
  String get homeOfflineDevices;

  /// No description provided for @homeAbnormalDevices.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ผิดปกติ'**
  String get homeAbnormalDevices;

  /// No description provided for @deviceFilterAbnormal.
  ///
  /// In th, this message translates to:
  /// **'ผิดปกติ'**
  String get deviceFilterAbnormal;

  /// No description provided for @homeMonthOrders.
  ///
  /// In th, this message translates to:
  /// **'คำสั่งซื้อเดือนนี้'**
  String get homeMonthOrders;

  /// No description provided for @homeMaintenance.
  ///
  /// In th, this message translates to:
  /// **'อยู่ระหว่างซ่อมบำรุง'**
  String get homeMaintenance;

  /// No description provided for @homeQuickOrders.
  ///
  /// In th, this message translates to:
  /// **'คำสั่งซื้อน้ำ'**
  String get homeQuickOrders;

  /// No description provided for @homeQuickProfit.
  ///
  /// In th, this message translates to:
  /// **'คำสั่งซื้อส่วนแบ่ง'**
  String get homeQuickProfit;

  /// No description provided for @homeQuickIcCard.
  ///
  /// In th, this message translates to:
  /// **'บัตร IC'**
  String get homeQuickIcCard;

  /// No description provided for @homeQuickRepair.
  ///
  /// In th, this message translates to:
  /// **'แจ้งซ่อม'**
  String get homeQuickRepair;

  /// No description provided for @homeQuickRepairRecords.
  ///
  /// In th, this message translates to:
  /// **'รายการงานซ่อม'**
  String get homeQuickRepairRecords;

  /// No description provided for @homeSettlingHint.
  ///
  /// In th, this message translates to:
  /// **'มียอดกำลังชำระ {amount} แตะเพื่อดู'**
  String homeSettlingHint(String amount);

  /// No description provided for @deviceSearchHint.
  ///
  /// In th, this message translates to:
  /// **'รหัสหรือชื่ออุปกรณ์'**
  String get deviceSearchHint;

  /// No description provided for @deviceOwnership.
  ///
  /// In th, this message translates to:
  /// **'ความเป็นเจ้าของอุปกรณ์'**
  String get deviceOwnership;

  /// No description provided for @ownershipAll.
  ///
  /// In th, this message translates to:
  /// **'ทั้งหมด'**
  String get ownershipAll;

  /// No description provided for @ownershipSelf.
  ///
  /// In th, this message translates to:
  /// **'ดำเนินการเอง'**
  String get ownershipSelf;

  /// No description provided for @ownershipRental.
  ///
  /// In th, this message translates to:
  /// **'เช่า'**
  String get ownershipRental;

  /// No description provided for @todayVolume.
  ///
  /// In th, this message translates to:
  /// **'น้ำที่ขายวันนี้'**
  String get todayVolume;

  /// No description provided for @tenureVolume.
  ///
  /// In th, this message translates to:
  /// **'น้ำที่ขายสะสม'**
  String get tenureVolume;

  /// No description provided for @networkOnline.
  ///
  /// In th, this message translates to:
  /// **'ออนไลน์'**
  String get networkOnline;

  /// No description provided for @networkOffline.
  ///
  /// In th, this message translates to:
  /// **'ออฟไลน์'**
  String get networkOffline;

  /// No description provided for @runStandby.
  ///
  /// In th, this message translates to:
  /// **'สแตนด์บาย'**
  String get runStandby;

  /// No description provided for @runDispensing.
  ///
  /// In th, this message translates to:
  /// **'กำลังจ่ายน้ำ'**
  String get runDispensing;

  /// No description provided for @runMaintenance.
  ///
  /// In th, this message translates to:
  /// **'ซ่อมบำรุง'**
  String get runMaintenance;

  /// No description provided for @runPoweredOff.
  ///
  /// In th, this message translates to:
  /// **'ปิดเครื่อง'**
  String get runPoweredOff;

  /// No description provided for @noDevices.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีอุปกรณ์'**
  String get noDevices;

  /// No description provided for @deviceDetail.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดอุปกรณ์'**
  String get deviceDetail;

  /// No description provided for @deviceInfo.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลอุปกรณ์'**
  String get deviceInfo;

  /// No description provided for @deviceLocation.
  ///
  /// In th, this message translates to:
  /// **'ตำแหน่งที่ตั้ง'**
  String get deviceLocation;

  /// No description provided for @deviceWaterLevel.
  ///
  /// In th, this message translates to:
  /// **'ระดับน้ำ'**
  String get deviceWaterLevel;

  /// No description provided for @deviceTds.
  ///
  /// In th, this message translates to:
  /// **'ค่า TDS'**
  String get deviceTds;

  /// No description provided for @deviceTdsRaw.
  ///
  /// In th, this message translates to:
  /// **'ค่า TDS น้ำดิบ'**
  String get deviceTdsRaw;

  /// No description provided for @deviceTdsPure.
  ///
  /// In th, this message translates to:
  /// **'ค่า TDS น้ำบริสุทธิ์'**
  String get deviceTdsPure;

  /// No description provided for @deviceTdsMineral.
  ///
  /// In th, this message translates to:
  /// **'ค่า TDS น้ำแร่'**
  String get deviceTdsMineral;

  /// No description provided for @waterLevelHigh.
  ///
  /// In th, this message translates to:
  /// **'สูง'**
  String get waterLevelHigh;

  /// No description provided for @waterLevelMedium.
  ///
  /// In th, this message translates to:
  /// **'ปานกลาง'**
  String get waterLevelMedium;

  /// No description provided for @waterLevelLow.
  ///
  /// In th, this message translates to:
  /// **'ต่ำ'**
  String get waterLevelLow;

  /// No description provided for @deviceRecentOrders.
  ///
  /// In th, this message translates to:
  /// **'คำสั่งซื้อน้ำ (ล่าสุด {count} รายการ)'**
  String deviceRecentOrders(String count);

  /// No description provided for @deviceActiveWorkOrders.
  ///
  /// In th, this message translates to:
  /// **'งานซ่อมที่ดำเนินอยู่'**
  String get deviceActiveWorkOrders;

  /// No description provided for @deviceHistoryWorkOrders.
  ///
  /// In th, this message translates to:
  /// **'ประวัติงานซ่อม (ล่าสุด {count} รายการ)'**
  String deviceHistoryWorkOrders(String count);

  /// No description provided for @startRepair.
  ///
  /// In th, this message translates to:
  /// **'แจ้งซ่อม'**
  String get startRepair;

  /// No description provided for @viewAll.
  ///
  /// In th, this message translates to:
  /// **'ดูทั้งหมด'**
  String get viewAll;

  /// No description provided for @orders.
  ///
  /// In th, this message translates to:
  /// **'คำสั่งซื้อน้ำ'**
  String get orders;

  /// No description provided for @orderSearchHint.
  ///
  /// In th, this message translates to:
  /// **'รหัสหรือชื่ออุปกรณ์'**
  String get orderSearchHint;

  /// No description provided for @orderDateAll.
  ///
  /// In th, this message translates to:
  /// **'ทั้งหมด'**
  String get orderDateAll;

  /// No description provided for @orderDateFilter.
  ///
  /// In th, this message translates to:
  /// **'ช่วงเวลา'**
  String get orderDateFilter;

  /// No description provided for @orderDateToday.
  ///
  /// In th, this message translates to:
  /// **'วันนี้'**
  String get orderDateToday;

  /// No description provided for @orderDateWeek.
  ///
  /// In th, this message translates to:
  /// **'สัปดาห์นี้'**
  String get orderDateWeek;

  /// No description provided for @orderDateMonth.
  ///
  /// In th, this message translates to:
  /// **'เดือนนี้'**
  String get orderDateMonth;

  /// No description provided for @orderDateCustom.
  ///
  /// In th, this message translates to:
  /// **'กำหนดเอง'**
  String get orderDateCustom;

  /// No description provided for @orderStartDate.
  ///
  /// In th, this message translates to:
  /// **'วันที่เริ่ม'**
  String get orderStartDate;

  /// No description provided for @orderEndDate.
  ///
  /// In th, this message translates to:
  /// **'วันที่สิ้นสุด'**
  String get orderEndDate;

  /// No description provided for @orderNo.
  ///
  /// In th, this message translates to:
  /// **'เลขที่คำสั่งซื้อ'**
  String get orderNo;

  /// No description provided for @waterType.
  ///
  /// In th, this message translates to:
  /// **'ประเภทน้ำ'**
  String get waterType;

  /// No description provided for @waterTypePure.
  ///
  /// In th, this message translates to:
  /// **'น้ำบริสุทธิ์'**
  String get waterTypePure;

  /// No description provided for @waterTypeMineral.
  ///
  /// In th, this message translates to:
  /// **'น้ำแร่'**
  String get waterTypeMineral;

  /// No description provided for @waterTypePureShort.
  ///
  /// In th, this message translates to:
  /// **'น้ำบริสุทธิ์'**
  String get waterTypePureShort;

  /// No description provided for @waterTypeMineralShort.
  ///
  /// In th, this message translates to:
  /// **'น้ำแร่'**
  String get waterTypeMineralShort;

  /// No description provided for @volumeLabel.
  ///
  /// In th, this message translates to:
  /// **'ปริมาณน้ำ'**
  String get volumeLabel;

  /// No description provided for @amountLabel.
  ///
  /// In th, this message translates to:
  /// **'จำนวนเงิน'**
  String get amountLabel;

  /// No description provided for @timeLabel.
  ///
  /// In th, this message translates to:
  /// **'เวลา'**
  String get timeLabel;

  /// No description provided for @noOrders.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีคำสั่งซื้อน้ำ'**
  String get noOrders;

  /// No description provided for @profitOrders.
  ///
  /// In th, this message translates to:
  /// **'คำสั่งซื้อส่วนแบ่ง'**
  String get profitOrders;

  /// No description provided for @profitApplyWithdraw.
  ///
  /// In th, this message translates to:
  /// **'ขอถอนเงิน'**
  String get profitApplyWithdraw;

  /// No description provided for @profitBelowMin.
  ///
  /// In th, this message translates to:
  /// **'ถอนได้ {available} ต่ำกว่าขั้นต่ำ {threshold}'**
  String profitBelowMin(String available, String threshold);

  /// No description provided for @profitPayoutNotRegistered.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกข้อมูลบัญชีรับเงินก่อนขอถอนเงิน'**
  String get profitPayoutNotRegistered;

  /// No description provided for @profitPayoutNotReady.
  ///
  /// In th, this message translates to:
  /// **'บัญชีรับเงินยังไม่พร้อม กรุณาไปที่บัญชีรับเงินเพื่อดูสาเหตุ'**
  String get profitPayoutNotReady;

  /// No description provided for @profitNoWithdrawable.
  ///
  /// In th, this message translates to:
  /// **'ยังมียอดถอนได้'**
  String get profitNoWithdrawable;

  /// No description provided for @profitActiveWithdrawal.
  ///
  /// In th, this message translates to:
  /// **'มีคำขอถอนเงินที่ยังไม่เสร็จสิ้น'**
  String get profitActiveWithdrawal;

  /// No description provided for @profitPartnerDisabled.
  ///
  /// In th, this message translates to:
  /// **'บัญชีถูกระงับ ไม่สามารถถอนเงินได้'**
  String get profitPartnerDisabled;

  /// No description provided for @profitBlockedGeneric.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่สามารถขอถอนเงินได้ในขณะนี้'**
  String get profitBlockedGeneric;

  /// No description provided for @profitNoBills.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีคำสั่งซื้อส่วนแบ่ง'**
  String get profitNoBills;

  /// No description provided for @profitMinWithdrawHint.
  ///
  /// In th, this message translates to:
  /// **'ยอดถอนขั้นต่ำ {amount}'**
  String profitMinWithdrawHint(String amount);

  /// No description provided for @withdrawApplyTitle.
  ///
  /// In th, this message translates to:
  /// **'ขอถอนเงิน'**
  String get withdrawApplyTitle;

  /// No description provided for @withdrawCurrentAmount.
  ///
  /// In th, this message translates to:
  /// **'ยอดที่ขอถอนครั้งนี้'**
  String get withdrawCurrentAmount;

  /// No description provided for @withdrawConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันขอถอนเงิน {amount}?'**
  String withdrawConfirmTitle(String amount);

  /// No description provided for @withdrawConfirmNote.
  ///
  /// In th, this message translates to:
  /// **'หลังส่งคำขอจะเข้าสู่ขั้นตอนรออนุมัติ สามารถดูผลการอนุมัติได้ในบันทึกการถอนเงิน'**
  String get withdrawConfirmNote;

  /// No description provided for @withdrawSubmit.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันคำขอ'**
  String get withdrawSubmit;

  /// No description provided for @withdrawSubmitted.
  ///
  /// In th, this message translates to:
  /// **'ส่งคำขอถอนเงินแล้ว'**
  String get withdrawSubmitted;

  /// No description provided for @viewWithdrawalRecords.
  ///
  /// In th, this message translates to:
  /// **'ดูประวัติการถอนเงิน'**
  String get viewWithdrawalRecords;

  /// No description provided for @billDetail.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดบิล'**
  String get billDetail;

  /// No description provided for @billSummary.
  ///
  /// In th, this message translates to:
  /// **'สรุปบิล'**
  String get billSummary;

  /// No description provided for @billPureProfit.
  ///
  /// In th, this message translates to:
  /// **'ส่วนแบ่งน้ำบริสุทธิ์'**
  String get billPureProfit;

  /// No description provided for @billMineralProfit.
  ///
  /// In th, this message translates to:
  /// **'ส่วนแบ่งน้ำแร่'**
  String get billMineralProfit;

  /// No description provided for @billTotalProfit.
  ///
  /// In th, this message translates to:
  /// **'รวมส่วนแบ่งทั้งหมด'**
  String get billTotalProfit;

  /// No description provided for @billTotal.
  ///
  /// In th, this message translates to:
  /// **'รวมทั้งหมด'**
  String get billTotal;

  /// No description provided for @billOrderDetails.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดคำสั่งซื้อน้ำ'**
  String get billOrderDetails;

  /// No description provided for @billDeviceCount.
  ///
  /// In th, this message translates to:
  /// **'จำนวนอุปกรณ์'**
  String get billDeviceCount;

  /// No description provided for @billOrderCount.
  ///
  /// In th, this message translates to:
  /// **'จำนวนคำสั่งซื้อ'**
  String get billOrderCount;

  /// No description provided for @billTotalVolume.
  ///
  /// In th, this message translates to:
  /// **'ปริมาณน้ำรวม'**
  String get billTotalVolume;

  /// No description provided for @withdrawalRecords.
  ///
  /// In th, this message translates to:
  /// **'ประวัติการถอนเงิน'**
  String get withdrawalRecords;

  /// No description provided for @withdrawalNo.
  ///
  /// In th, this message translates to:
  /// **'เลขที่ใบอนุมัติ'**
  String get withdrawalNo;

  /// No description provided for @withdrawalAppliedAmount.
  ///
  /// In th, this message translates to:
  /// **'ยอดที่ขอ'**
  String get withdrawalAppliedAmount;

  /// No description provided for @withdrawalPayAmount.
  ///
  /// In th, this message translates to:
  /// **'ยอดโอน'**
  String get withdrawalPayAmount;

  /// No description provided for @withdrawalStatus.
  ///
  /// In th, this message translates to:
  /// **'สถานะ'**
  String get withdrawalStatus;

  /// No description provided for @withdrawalStatusPendingApproval.
  ///
  /// In th, this message translates to:
  /// **'รออนุมัติ'**
  String get withdrawalStatusPendingApproval;

  /// No description provided for @withdrawalStatusPaying.
  ///
  /// In th, this message translates to:
  /// **'กำลังโอน'**
  String get withdrawalStatusPaying;

  /// No description provided for @withdrawalStatusFailed.
  ///
  /// In th, this message translates to:
  /// **'โอนไม่สำเร็จ'**
  String get withdrawalStatusFailed;

  /// No description provided for @withdrawalStatusPaid.
  ///
  /// In th, this message translates to:
  /// **'โอนแล้ว'**
  String get withdrawalStatusPaid;

  /// No description provided for @withdrawalStatusRejected.
  ///
  /// In th, this message translates to:
  /// **'ถูกปฏิเสธ'**
  String get withdrawalStatusRejected;

  /// No description provided for @withdrawalDetail.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดการถอนเงิน'**
  String get withdrawalDetail;

  /// No description provided for @withdrawalInfo.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลการถอนเงิน'**
  String get withdrawalInfo;

  /// No description provided for @withdrawalTimeline.
  ///
  /// In th, this message translates to:
  /// **'ความคืบหน้า'**
  String get withdrawalTimeline;

  /// No description provided for @withdrawalTransferNo.
  ///
  /// In th, this message translates to:
  /// **'เลขที่ธุรกรรม'**
  String get withdrawalTransferNo;

  /// No description provided for @withdrawalPayoutAccount.
  ///
  /// In th, this message translates to:
  /// **'บัญชีรับเงิน'**
  String get withdrawalPayoutAccount;

  /// No description provided for @withdrawalAdjustReason.
  ///
  /// In th, this message translates to:
  /// **'เหตุผลการปรับยอด'**
  String get withdrawalAdjustReason;

  /// No description provided for @withdrawalRejectReason.
  ///
  /// In th, this message translates to:
  /// **'เหตุผลการปฏิเสธ'**
  String get withdrawalRejectReason;

  /// No description provided for @withdrawalFailureReason.
  ///
  /// In th, this message translates to:
  /// **'สาเหตุที่ล้มเหลว'**
  String get withdrawalFailureReason;

  /// No description provided for @noWithdrawals.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีประวัติการถอนเงิน'**
  String get noWithdrawals;

  /// No description provided for @withdrawalAll.
  ///
  /// In th, this message translates to:
  /// **'ทั้งหมด'**
  String get withdrawalAll;

  /// No description provided for @withdrawalSearchHint.
  ///
  /// In th, this message translates to:
  /// **'เลขที่ใบอนุมัติ'**
  String get withdrawalSearchHint;

  /// No description provided for @myProfile.
  ///
  /// In th, this message translates to:
  /// **'ฉัน'**
  String get myProfile;

  /// No description provided for @payoutAccountTitle.
  ///
  /// In th, this message translates to:
  /// **'บัญชีรับเงิน'**
  String get payoutAccountTitle;

  /// No description provided for @menuRepair.
  ///
  /// In th, this message translates to:
  /// **'รายการงานซ่อม'**
  String get menuRepair;

  /// No description provided for @menuIcCard.
  ///
  /// In th, this message translates to:
  /// **'บัตร IC'**
  String get menuIcCard;

  /// No description provided for @menuRechargeRecords.
  ///
  /// In th, this message translates to:
  /// **'ประวัติการเติมเงิน'**
  String get menuRechargeRecords;

  /// No description provided for @menuPayoutAccount.
  ///
  /// In th, this message translates to:
  /// **'บัญชีรับเงิน'**
  String get menuPayoutAccount;

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'ออกจากระบบ'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันออกจากบัญชีปัจจุบัน?'**
  String get logoutConfirmMessage;

  /// No description provided for @payoutNotRegistered.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่ลงทะเบียน'**
  String get payoutNotRegistered;

  /// No description provided for @payoutReady.
  ///
  /// In th, this message translates to:
  /// **'พร้อมแล้ว'**
  String get payoutReady;

  /// No description provided for @payoutNotReady.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่พร้อม'**
  String get payoutNotReady;

  /// No description provided for @repairOrders.
  ///
  /// In th, this message translates to:
  /// **'รายการงานซ่อม'**
  String get repairOrders;

  /// No description provided for @repairTabActive.
  ///
  /// In th, this message translates to:
  /// **'กำลังดำเนินการ'**
  String get repairTabActive;

  /// No description provided for @repairTabHistory.
  ///
  /// In th, this message translates to:
  /// **'ประวัติ'**
  String get repairTabHistory;

  /// No description provided for @createRepair.
  ///
  /// In th, this message translates to:
  /// **'แจ้งซ่อม'**
  String get createRepair;

  /// No description provided for @repairDeviceMissing.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลอุปกรณ์ไม่ครบถ้วน'**
  String get repairDeviceMissing;

  /// No description provided for @repairProblemType.
  ///
  /// In th, this message translates to:
  /// **'ประเภทปัญหา'**
  String get repairProblemType;

  /// No description provided for @repairProblemDeviceFault.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ขัดข้อง'**
  String get repairProblemDeviceFault;

  /// No description provided for @repairProblemFilterExpired.
  ///
  /// In th, this message translates to:
  /// **'ไส้กรองหมดอายุ'**
  String get repairProblemFilterExpired;

  /// No description provided for @repairProblemNoExternalWater.
  ///
  /// In th, this message translates to:
  /// **'น้ำประปาหยุดจ่าย'**
  String get repairProblemNoExternalWater;

  /// No description provided for @repairProblemOther.
  ///
  /// In th, this message translates to:
  /// **'อื่นๆ'**
  String get repairProblemOther;

  /// No description provided for @deviceActiveAlarms.
  ///
  /// In th, this message translates to:
  /// **'การแจ้งเตือนที่ยังไม่ได้รับการจัดการ (ล่าสุด {count} รายการ)'**
  String deviceActiveAlarms(String count);

  /// No description provided for @problemOffline.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ออฟไลน์'**
  String get problemOffline;

  /// No description provided for @problemFlowMeterFault.
  ///
  /// In th, this message translates to:
  /// **'มิเตอร์วัดการไหลเสีย'**
  String get problemFlowMeterFault;

  /// No description provided for @problemLowWaterLevel.
  ///
  /// In th, this message translates to:
  /// **'ระดับน้ำต่ำเป็นเวลานาน'**
  String get problemLowWaterLevel;

  /// No description provided for @problemBoardOffline.
  ///
  /// In th, this message translates to:
  /// **'บอร์ดน้ำขาดการเชื่อมต่อ'**
  String get problemBoardOffline;

  /// No description provided for @problemTdsExceeds.
  ///
  /// In th, this message translates to:
  /// **'TDSน้ำ RO สูงเกิน'**
  String get problemTdsExceeds;

  /// No description provided for @problemTdsMineralExceeds.
  ///
  /// In th, this message translates to:
  /// **'TDSน้ำแร่สูงเกิน'**
  String get problemTdsMineralExceeds;

  /// No description provided for @problemWaterLevelAbnormal.
  ///
  /// In th, this message translates to:
  /// **'ระดับน้ำผิดปกติ'**
  String get problemWaterLevelAbnormal;

  /// No description provided for @problemWaterMeterReadFailure.
  ///
  /// In th, this message translates to:
  /// **'อ่านมิเตอร์น้ำล้มเหลว'**
  String get problemWaterMeterReadFailure;

  /// No description provided for @problemElectricityMeterReadFailure.
  ///
  /// In th, this message translates to:
  /// **'อ่านมิเตอร์ไฟฟ้าล้มเหลว'**
  String get problemElectricityMeterReadFailure;

  /// No description provided for @problemIccardSyncFailure.
  ///
  /// In th, this message translates to:
  /// **'ซิงค์ยอด IC ล้มเหลว'**
  String get problemIccardSyncFailure;

  /// No description provided for @problemFilterExpiring.
  ///
  /// In th, this message translates to:
  /// **'ไส้กรองใกล้หมดอายุ'**
  String get problemFilterExpiring;

  /// No description provided for @problemDeviceInstallation.
  ///
  /// In th, this message translates to:
  /// **'ติดตั้งอุปกรณ์'**
  String get problemDeviceInstallation;

  /// No description provided for @problemDeviceTransfer.
  ///
  /// In th, this message translates to:
  /// **'ย้ายอุปกรณ์'**
  String get problemDeviceTransfer;

  /// No description provided for @repairDescription.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดปัญหา'**
  String get repairDescription;

  /// No description provided for @repairDescriptionHint.
  ///
  /// In th, this message translates to:
  /// **'กรุณาอธิบายปัญหาที่พบ'**
  String get repairDescriptionHint;

  /// No description provided for @repairDescriptionRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกรายละเอียดปัญหา'**
  String get repairDescriptionRequired;

  /// No description provided for @repairPhotos.
  ///
  /// In th, this message translates to:
  /// **'รูปถ่ายหน้างาน'**
  String get repairPhotos;

  /// No description provided for @repairAddPhoto.
  ///
  /// In th, this message translates to:
  /// **'ถ่ายรูป'**
  String get repairAddPhoto;

  /// No description provided for @repairPhotosHint.
  ///
  /// In th, this message translates to:
  /// **'สูงสุด 5 รูป ถ่ายหน้างานเท่านั้น รูปละไม่เกิน 5MB'**
  String get repairPhotosHint;

  /// No description provided for @repairSubmit.
  ///
  /// In th, this message translates to:
  /// **'ส่งคำแจ้งซ่อม'**
  String get repairSubmit;

  /// No description provided for @repairConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการแจ้งซ่อม'**
  String get repairConfirmTitle;

  /// No description provided for @repairConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์: {device}\nSN: {sn}\nประเภท: {type}\nรายละเอียด: {description}'**
  String repairConfirmMessage(
    String device,
    String sn,
    String type,
    String description,
  );

  /// No description provided for @repairSubmitted.
  ///
  /// In th, this message translates to:
  /// **'ส่งคำแจ้งซ่อมแล้ว'**
  String get repairSubmitted;

  /// No description provided for @repairCancel.
  ///
  /// In th, this message translates to:
  /// **'ยกเลิกการแจ้งซ่อม'**
  String get repairCancel;

  /// No description provided for @repairCancelConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'ยกเลิกการแจ้งซ่อม'**
  String get repairCancelConfirmTitle;

  /// No description provided for @repairCancelConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันยกเลิกงานแจ้งซ่อมนี้?'**
  String get repairCancelConfirmMessage;

  /// No description provided for @repairCancelSuccess.
  ///
  /// In th, this message translates to:
  /// **'ยกเลิกการแจ้งซ่อมแล้ว'**
  String get repairCancelSuccess;

  /// No description provided for @workOrderStatus.
  ///
  /// In th, this message translates to:
  /// **'สถานะงานซ่อม'**
  String get workOrderStatus;

  /// No description provided for @workOrderPendingReceive.
  ///
  /// In th, this message translates to:
  /// **'รอรับงาน'**
  String get workOrderPendingReceive;

  /// No description provided for @workOrderProcessing.
  ///
  /// In th, this message translates to:
  /// **'กำลังดำเนินการ'**
  String get workOrderProcessing;

  /// No description provided for @workOrderCompleted.
  ///
  /// In th, this message translates to:
  /// **'เสร็จสิ้น'**
  String get workOrderCompleted;

  /// No description provided for @workOrderClosed.
  ///
  /// In th, this message translates to:
  /// **'ปิดแล้ว'**
  String get workOrderClosed;

  /// No description provided for @workOrderAssignee.
  ///
  /// In th, this message translates to:
  /// **'ช่างผู้รับผิดชอบ'**
  String get workOrderAssignee;

  /// No description provided for @workOrderTimeline.
  ///
  /// In th, this message translates to:
  /// **'ความคืบหน้างานซ่อม'**
  String get workOrderTimeline;

  /// No description provided for @workOrderDescription.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดปัญหา'**
  String get workOrderDescription;

  /// No description provided for @workOrderClosedReason.
  ///
  /// In th, this message translates to:
  /// **'เหตุผลการปิด'**
  String get workOrderClosedReason;

  /// No description provided for @noWorkOrders.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีรายการงานซ่อม'**
  String get noWorkOrders;

  /// No description provided for @msgTypeAll.
  ///
  /// In th, this message translates to:
  /// **'ทั้งหมด'**
  String get msgTypeAll;

  /// No description provided for @msgTypeDeviceAlert.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ผิดปกติ'**
  String get msgTypeDeviceAlert;

  /// No description provided for @msgTypeWorkOrder.
  ///
  /// In th, this message translates to:
  /// **'แจ้งเตือนงานซ่อม'**
  String get msgTypeWorkOrder;

  /// No description provided for @msgTypeAnnouncement.
  ///
  /// In th, this message translates to:
  /// **'ประกาศระบบ'**
  String get msgTypeAnnouncement;

  /// No description provided for @msgTypeBusiness.
  ///
  /// In th, this message translates to:
  /// **'แจ้งเตือนธุรกิจ'**
  String get msgTypeBusiness;

  /// No description provided for @markAllRead.
  ///
  /// In th, this message translates to:
  /// **'อ่านทั้งหมด'**
  String get markAllRead;

  /// No description provided for @markAllReadConfirmTitle.
  ///
  /// In th, this message translates to:
  /// **'อ่านทั้งหมด'**
  String get markAllReadConfirmTitle;

  /// No description provided for @markAllReadConfirmMessage.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันทำเครื่องหมายข้อความทั้งหมดว่าอ่านแล้ว?'**
  String get markAllReadConfirmMessage;

  /// No description provided for @markAllReadDone.
  ///
  /// In th, this message translates to:
  /// **'ทำเครื่องหมายอ่านแล้ว {count} ข้อความ'**
  String markAllReadDone(String count);

  /// No description provided for @noMessages.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีข้อความ'**
  String get noMessages;

  /// No description provided for @messageNotFound.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบข้อความ'**
  String get messageNotFound;

  /// No description provided for @backToMessageCenter.
  ///
  /// In th, this message translates to:
  /// **'กลับไปที่ศูนย์ข้อความ'**
  String get backToMessageCenter;

  /// No description provided for @messageDetailLoadFailed.
  ///
  /// In th, this message translates to:
  /// **'โหลดรายละเอียดข้อความไม่สำเร็จ'**
  String get messageDetailLoadFailed;

  /// No description provided for @historyAnnouncement.
  ///
  /// In th, this message translates to:
  /// **'ประกาศย้อนหลัง'**
  String get historyAnnouncement;

  /// No description provided for @messageResultApproved.
  ///
  /// In th, this message translates to:
  /// **'อนุมัติแล้ว'**
  String get messageResultApproved;

  /// No description provided for @messageResultRejected.
  ///
  /// In th, this message translates to:
  /// **'ถูกปฏิเสธ'**
  String get messageResultRejected;

  /// No description provided for @goHandle.
  ///
  /// In th, this message translates to:
  /// **'ไปดำเนินการ'**
  String get goHandle;

  /// No description provided for @messagePublisher.
  ///
  /// In th, this message translates to:
  /// **'ผู้เผยแพร่'**
  String get messagePublisher;

  /// No description provided for @messagePublisherPlatform.
  ///
  /// In th, this message translates to:
  /// **'แพลตฟอร์ม'**
  String get messagePublisherPlatform;

  /// No description provided for @messageRelatedDevice.
  ///
  /// In th, this message translates to:
  /// **'ดูอุปกรณ์'**
  String get messageRelatedDevice;

  /// No description provided for @messageRelatedWorkOrder.
  ///
  /// In th, this message translates to:
  /// **'ดูงานซ่อม'**
  String get messageRelatedWorkOrder;

  /// No description provided for @messageRelatedBillDetail.
  ///
  /// In th, this message translates to:
  /// **'ดูรายละเอียดบิล'**
  String get messageRelatedBillDetail;

  /// No description provided for @messageRelatedWithdrawal.
  ///
  /// In th, this message translates to:
  /// **'ดูรายละเอียดการถอนเงิน'**
  String get messageRelatedWithdrawal;

  /// No description provided for @messageAnnouncementUnavailable.
  ///
  /// In th, this message translates to:
  /// **'ประกาศถูกนำออกหรือไม่มีอยู่'**
  String get messageAnnouncementUnavailable;

  /// No description provided for @icCardQuery.
  ///
  /// In th, this message translates to:
  /// **'ตรวจสอบบัตร IC'**
  String get icCardQuery;

  /// No description provided for @icCardNo.
  ///
  /// In th, this message translates to:
  /// **'หมายเลขบัตร IC'**
  String get icCardNo;

  /// No description provided for @icCardHint.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกเลขบัตร 9 หลัก'**
  String get icCardHint;

  /// No description provided for @icCardQueryAction.
  ///
  /// In th, this message translates to:
  /// **'ค้นหา'**
  String get icCardQueryAction;

  /// No description provided for @icCardNormal.
  ///
  /// In th, this message translates to:
  /// **'ปกติ'**
  String get icCardNormal;

  /// No description provided for @icCardDisabled.
  ///
  /// In th, this message translates to:
  /// **'ถูกระงับ'**
  String get icCardDisabled;

  /// No description provided for @icCardPendingMatch.
  ///
  /// In th, this message translates to:
  /// **'รอจับคู่'**
  String get icCardPendingMatch;

  /// No description provided for @icCardBalance.
  ///
  /// In th, this message translates to:
  /// **'ยอดคงเหลือ'**
  String get icCardBalance;

  /// No description provided for @icCardNegativeHint.
  ///
  /// In th, this message translates to:
  /// **'มียอดใช้เกินแบบออฟไลน์ รอการดูแลหลังการขาย'**
  String get icCardNegativeHint;

  /// No description provided for @icCardRecharge.
  ///
  /// In th, this message translates to:
  /// **'เติมเงิน'**
  String get icCardRecharge;

  /// No description provided for @icCardRechargeAmount.
  ///
  /// In th, this message translates to:
  /// **'จำนวนเงินเติม'**
  String get icCardRechargeAmount;

  /// No description provided for @icCardCustomAmount.
  ///
  /// In th, this message translates to:
  /// **'กำหนดจำนวนเอง'**
  String get icCardCustomAmount;

  /// No description provided for @icCardRechargeNow.
  ///
  /// In th, this message translates to:
  /// **'เติมเงินตอนนี้'**
  String get icCardRechargeNow;

  /// No description provided for @icCardRecentLedgers.
  ///
  /// In th, this message translates to:
  /// **'บันทึกรายการ (ล่าสุด {count} รายการ)'**
  String icCardRecentLedgers(String count);

  /// No description provided for @icCardLedgerTypeConsume.
  ///
  /// In th, this message translates to:
  /// **'ใช้จ่าย'**
  String get icCardLedgerTypeConsume;

  /// No description provided for @icCardLedgerTypeRecharge.
  ///
  /// In th, this message translates to:
  /// **'เติมเงิน'**
  String get icCardLedgerTypeRecharge;

  /// No description provided for @icCardLedgerTypeIssue.
  ///
  /// In th, this message translates to:
  /// **'ออกบัตร'**
  String get icCardLedgerTypeIssue;

  /// No description provided for @icCardLedgerTypeMatch.
  ///
  /// In th, this message translates to:
  /// **'จับคู่'**
  String get icCardLedgerTypeMatch;

  /// No description provided for @icCardLedgerTypeDeduct.
  ///
  /// In th, this message translates to:
  /// **'หักยอด'**
  String get icCardLedgerTypeDeduct;

  /// No description provided for @icCardLedgerTypeRefund.
  ///
  /// In th, this message translates to:
  /// **'คืนเงิน'**
  String get icCardLedgerTypeRefund;

  /// No description provided for @icCardLedgerTypeReverse.
  ///
  /// In th, this message translates to:
  /// **'กลับรายการ'**
  String get icCardLedgerTypeReverse;

  /// No description provided for @icCardLedgerTypeDisable.
  ///
  /// In th, this message translates to:
  /// **'ระงับการใช้งาน'**
  String get icCardLedgerTypeDisable;

  /// No description provided for @icCardLedgerTypeEnable.
  ///
  /// In th, this message translates to:
  /// **'เปิดใช้งาน'**
  String get icCardLedgerTypeEnable;

  /// No description provided for @icCardLedgerTypeSystem.
  ///
  /// In th, this message translates to:
  /// **'ระบบ'**
  String get icCardLedgerTypeSystem;

  /// No description provided for @icCardLedgerBalance.
  ///
  /// In th, this message translates to:
  /// **'ยอดคงเหลือ'**
  String get icCardLedgerBalance;

  /// No description provided for @icCardNotFound.
  ///
  /// In th, this message translates to:
  /// **'ไม่พบหมายเลขบัตร'**
  String get icCardNotFound;

  /// No description provided for @icCardInvalid.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกเลขบัตร 9 หลัก'**
  String get icCardInvalid;

  /// No description provided for @checkoutTitle.
  ///
  /// In th, this message translates to:
  /// **'ชำระเงิน'**
  String get checkoutTitle;

  /// No description provided for @checkoutResultTitle.
  ///
  /// In th, this message translates to:
  /// **'ผลการชำระเงิน'**
  String get checkoutResultTitle;

  /// No description provided for @checkoutWaitingResult.
  ///
  /// In th, this message translates to:
  /// **'กำลังตรวจสอบผลการชำระเงิน...'**
  String get checkoutWaitingResult;

  /// No description provided for @checkoutCountdown.
  ///
  /// In th, this message translates to:
  /// **'เวลาชำระเงินที่เหลือ'**
  String get checkoutCountdown;

  /// No description provided for @checkoutChannel.
  ///
  /// In th, this message translates to:
  /// **'ช่องทางชำระเงิน'**
  String get checkoutChannel;

  /// No description provided for @checkoutPaidAt.
  ///
  /// In th, this message translates to:
  /// **'เวลาชำระเงิน'**
  String get checkoutPaidAt;

  /// No description provided for @channelLinePay.
  ///
  /// In th, this message translates to:
  /// **'LINE Pay'**
  String get channelLinePay;

  /// No description provided for @channelAlipay.
  ///
  /// In th, this message translates to:
  /// **'Alipay'**
  String get channelAlipay;

  /// No description provided for @channelWechatPay.
  ///
  /// In th, this message translates to:
  /// **'WeChat Pay'**
  String get channelWechatPay;

  /// No description provided for @channelTruemoney.
  ///
  /// In th, this message translates to:
  /// **'TrueMoney'**
  String get channelTruemoney;

  /// No description provided for @channelPromptPay.
  ///
  /// In th, this message translates to:
  /// **'PromptPay'**
  String get channelPromptPay;

  /// No description provided for @channelFpsHkd.
  ///
  /// In th, this message translates to:
  /// **'FPS (HKD)'**
  String get channelFpsHkd;

  /// No description provided for @channelFpsCny.
  ///
  /// In th, this message translates to:
  /// **'FPS (CNY)'**
  String get channelFpsCny;

  /// No description provided for @channelCard.
  ///
  /// In th, this message translates to:
  /// **'บัตรธนาคาร'**
  String get channelCard;

  /// No description provided for @checkoutConfirmPay.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการชำระเงิน'**
  String get checkoutConfirmPay;

  /// No description provided for @checkoutSuccess.
  ///
  /// In th, this message translates to:
  /// **'ชำระเงินสำเร็จ'**
  String get checkoutSuccess;

  /// No description provided for @checkoutFailed.
  ///
  /// In th, this message translates to:
  /// **'ชำระเงินไม่สำเร็จ'**
  String get checkoutFailed;

  /// No description provided for @checkoutTimeout.
  ///
  /// In th, this message translates to:
  /// **'หมดเวลาชำระเงิน'**
  String get checkoutTimeout;

  /// No description provided for @checkoutTimeoutHint.
  ///
  /// In th, this message translates to:
  /// **'การเติมเงินถูกยกเลิก'**
  String get checkoutTimeoutHint;

  /// No description provided for @checkoutSelectChannel.
  ///
  /// In th, this message translates to:
  /// **'กรุณาเลือกช่องทางชำระเงิน'**
  String get checkoutSelectChannel;

  /// No description provided for @rechargeRecords.
  ///
  /// In th, this message translates to:
  /// **'ประวัติการเติมเงิน'**
  String get rechargeRecords;

  /// No description provided for @rechargeTotal.
  ///
  /// In th, this message translates to:
  /// **'ยอดเติมเงินสะสม'**
  String get rechargeTotal;

  /// No description provided for @rechargeOrderNo.
  ///
  /// In th, this message translates to:
  /// **'เลขที่รายการเติมเงิน'**
  String get rechargeOrderNo;

  /// No description provided for @rechargeStatusPending.
  ///
  /// In th, this message translates to:
  /// **'รอชำระเงิน'**
  String get rechargeStatusPending;

  /// No description provided for @rechargeStatusPaid.
  ///
  /// In th, this message translates to:
  /// **'ชำระแล้ว'**
  String get rechargeStatusPaid;

  /// No description provided for @rechargeStatusCancelled.
  ///
  /// In th, this message translates to:
  /// **'ยกเลิกแล้ว'**
  String get rechargeStatusCancelled;

  /// No description provided for @rechargeAbnormal.
  ///
  /// In th, this message translates to:
  /// **'ผิดปกติ'**
  String get rechargeAbnormal;

  /// No description provided for @noRechargeRecords.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่มีประวัติการเติมเงิน'**
  String get noRechargeRecords;

  /// No description provided for @payoutRecipientType.
  ///
  /// In th, this message translates to:
  /// **'ประเภทผู้รับเงิน'**
  String get payoutRecipientType;

  /// No description provided for @payoutIndividual.
  ///
  /// In th, this message translates to:
  /// **'บุคคล'**
  String get payoutIndividual;

  /// No description provided for @payoutCorporation.
  ///
  /// In th, this message translates to:
  /// **'นิติบุคคล'**
  String get payoutCorporation;

  /// No description provided for @payoutRecipientName.
  ///
  /// In th, this message translates to:
  /// **'ชื่อผู้รับเงิน'**
  String get payoutRecipientName;

  /// No description provided for @payoutBank.
  ///
  /// In th, this message translates to:
  /// **'ธนาคาร'**
  String get payoutBank;

  /// No description provided for @payoutAccountNo.
  ///
  /// In th, this message translates to:
  /// **'เลขบัญชีธนาคาร'**
  String get payoutAccountNo;

  /// No description provided for @payoutAccountNoHint.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกเลขบัญชีให้ครบ'**
  String get payoutAccountNoHint;

  /// No description provided for @payoutAccountNoKeepHint.
  ///
  /// In th, this message translates to:
  /// **'เว้นว่างเพื่อใช้เลขบัญชีเดิม'**
  String get payoutAccountNoKeepHint;

  /// No description provided for @payoutHolderName.
  ///
  /// In th, this message translates to:
  /// **'ชื่อบัญชี'**
  String get payoutHolderName;

  /// No description provided for @payoutEmail.
  ///
  /// In th, this message translates to:
  /// **'อีเมล'**
  String get payoutEmail;

  /// No description provided for @payoutEmailHint.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกอีเมล'**
  String get payoutEmailHint;

  /// No description provided for @payoutTaxId.
  ///
  /// In th, this message translates to:
  /// **'เลขประจำตัวผู้เสียภาษี'**
  String get payoutTaxId;

  /// No description provided for @payoutTaxIdHint.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกเลขประจำตัวผู้เสียภาษี'**
  String get payoutTaxIdHint;

  /// No description provided for @payoutTaxIdKeep.
  ///
  /// In th, this message translates to:
  /// **'ใช้ค่าเดิม'**
  String get payoutTaxIdKeep;

  /// No description provided for @payoutTaxIdReplace.
  ///
  /// In th, this message translates to:
  /// **'เปลี่ยน'**
  String get payoutTaxIdReplace;

  /// No description provided for @payoutTaxIdClear.
  ///
  /// In th, this message translates to:
  /// **'ล้าง'**
  String get payoutTaxIdClear;

  /// No description provided for @payoutHasTaxId.
  ///
  /// In th, this message translates to:
  /// **'ลงทะเบียนเลขผู้เสียภาษีแล้ว'**
  String get payoutHasTaxId;

  /// No description provided for @payoutVerifyStatus.
  ///
  /// In th, this message translates to:
  /// **'สถานะการยืนยัน'**
  String get payoutVerifyStatus;

  /// No description provided for @payoutVerifyPending.
  ///
  /// In th, this message translates to:
  /// **'รอการยืนยัน'**
  String get payoutVerifyPending;

  /// No description provided for @payoutVerifyVerified.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันแล้ว'**
  String get payoutVerifyVerified;

  /// No description provided for @payoutVerifyFailed.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันไม่สำเร็จ'**
  String get payoutVerifyFailed;

  /// No description provided for @payoutProviderActive.
  ///
  /// In th, this message translates to:
  /// **'เปิดใช้งานแล้ว'**
  String get payoutProviderActive;

  /// No description provided for @payoutProviderInactive.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่เปิดใช้งาน'**
  String get payoutProviderInactive;

  /// No description provided for @payoutSave.
  ///
  /// In th, this message translates to:
  /// **'บันทึกบัญชีรับเงิน'**
  String get payoutSave;

  /// No description provided for @payoutSaved.
  ///
  /// In th, this message translates to:
  /// **'บันทึกข้อมูลบัญชีรับเงินแล้ว'**
  String get payoutSaved;

  /// No description provided for @payoutHolderMismatchTitle.
  ///
  /// In th, this message translates to:
  /// **'ชื่อบัญชีไม่ตรงกัน'**
  String get payoutHolderMismatchTitle;

  /// No description provided for @payoutHolderMismatchMessage.
  ///
  /// In th, this message translates to:
  /// **'ชื่อบัญชีกับชื่อผู้รับเงินไม่ตรงกัน อาจทำให้ธนาคารตรวจสอบไม่ผ่าน ยืนยันบันทึกต่อ?'**
  String get payoutHolderMismatchMessage;

  /// No description provided for @payoutConditionalFields.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลเพิ่มเติม'**
  String get payoutConditionalFields;

  /// No description provided for @payoutChangeLog.
  ///
  /// In th, this message translates to:
  /// **'ประวัติการเปลี่ยนแปลง'**
  String get payoutChangeLog;

  /// No description provided for @payoutChangeSourcePartner.
  ///
  /// In th, this message translates to:
  /// **'แอปพาร์ทเนอร์'**
  String get payoutChangeSourcePartner;

  /// No description provided for @payoutChangeSourceWeb.
  ///
  /// In th, this message translates to:
  /// **'แพลตฟอร์ม'**
  String get payoutChangeSourceWeb;

  /// No description provided for @payoutChangeNoContent.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีการเปลี่ยนแปลงข้อมูล'**
  String get payoutChangeNoContent;

  /// No description provided for @payoutChangeYes.
  ///
  /// In th, this message translates to:
  /// **'ใช่'**
  String get payoutChangeYes;

  /// No description provided for @payoutChangeNo.
  ///
  /// In th, this message translates to:
  /// **'ไม่ใช่'**
  String get payoutChangeNo;

  /// No description provided for @payoutVerifyFailedHint.
  ///
  /// In th, this message translates to:
  /// **'กรุณาตรวจสอบข้อมูลบัญชีรับเงินและบันทึกใหม่'**
  String get payoutVerifyFailedHint;

  /// No description provided for @payoutNotActiveHint.
  ///
  /// In th, this message translates to:
  /// **'บัญชีรับเงินรอการตรวจสอบจากแพลตฟอร์มและธนาคาร'**
  String get payoutNotActiveHint;

  /// No description provided for @payoutBlockerRecipientMissing.
  ///
  /// In th, this message translates to:
  /// **'บัญชีรับเงินยังไม่ถูกซิงค์ กรุณาลองใหม่ภายหลัง'**
  String get payoutBlockerRecipientMissing;

  /// No description provided for @payoutBlockerPendingVerification.
  ///
  /// In th, this message translates to:
  /// **'บัญชีรับเงินรอการยืนยัน'**
  String get payoutBlockerPendingVerification;

  /// No description provided for @payoutBlockerVerificationFailed.
  ///
  /// In th, this message translates to:
  /// **'การยืนยันบัญชีรับเงินไม่สำเร็จ'**
  String get payoutBlockerVerificationFailed;

  /// No description provided for @payoutBlockerInactive.
  ///
  /// In th, this message translates to:
  /// **'บัญชีรับเงินยังไม่เปิดใช้งาน'**
  String get payoutBlockerInactive;

  /// No description provided for @payoutBlockerProviderError.
  ///
  /// In th, this message translates to:
  /// **'ช่องทางรับเงินผิดปกติ กรุณาลองใหม่ภายหลัง'**
  String get payoutBlockerProviderError;

  /// No description provided for @payoutFailureInsufficientBalance.
  ///
  /// In th, this message translates to:
  /// **'ยอดเงินไม่เพียงพอ'**
  String get payoutFailureInsufficientBalance;

  /// No description provided for @payoutFailureInvalidRecipient.
  ///
  /// In th, this message translates to:
  /// **'ผู้รับเงินไม่ถูกต้อง'**
  String get payoutFailureInvalidRecipient;

  /// No description provided for @payoutRequiredField.
  ///
  /// In th, this message translates to:
  /// **'จำเป็นต้องกรอก'**
  String get payoutRequiredField;

  /// No description provided for @payoutAccountLoadFailed.
  ///
  /// In th, this message translates to:
  /// **'โหลดบัญชีรับเงินไม่สำเร็จ'**
  String get payoutAccountLoadFailed;

  /// No description provided for @deviceModel.
  ///
  /// In th, this message translates to:
  /// **'รุ่นอุปกรณ์'**
  String get deviceModel;

  /// No description provided for @deviceStatus.
  ///
  /// In th, this message translates to:
  /// **'สถานะอุปกรณ์'**
  String get deviceStatus;

  /// No description provided for @billNo.
  ///
  /// In th, this message translates to:
  /// **'เลขที่บิลส่วนแบ่ง'**
  String get billNo;

  /// No description provided for @workOrderDetail.
  ///
  /// In th, this message translates to:
  /// **'รายละเอียดงานซ่อม'**
  String get workOrderDetail;

  /// No description provided for @workOrderInfo.
  ///
  /// In th, this message translates to:
  /// **'ข้อมูลงานซ่อม'**
  String get workOrderInfo;

  /// No description provided for @checkoutRefreshStatus.
  ///
  /// In th, this message translates to:
  /// **'รีเฟรชผลการชำระเงิน'**
  String get checkoutRefreshStatus;

  /// No description provided for @checkoutOpenPay.
  ///
  /// In th, this message translates to:
  /// **'ไปชำระเงิน'**
  String get checkoutOpenPay;

  /// No description provided for @eventCreated.
  ///
  /// In th, this message translates to:
  /// **'ส่งคำขอ'**
  String get eventCreated;

  /// No description provided for @eventApproved.
  ///
  /// In th, this message translates to:
  /// **'อนุมัติแล้ว'**
  String get eventApproved;

  /// No description provided for @eventRejected.
  ///
  /// In th, this message translates to:
  /// **'ถูกปฏิเสธ'**
  String get eventRejected;

  /// No description provided for @eventPaymentSubmitted.
  ///
  /// In th, this message translates to:
  /// **'ส่งคำสั่งโอน'**
  String get eventPaymentSubmitted;

  /// No description provided for @eventPaid.
  ///
  /// In th, this message translates to:
  /// **'โอนแล้ว'**
  String get eventPaid;

  /// No description provided for @eventPayFailed.
  ///
  /// In th, this message translates to:
  /// **'โอนไม่สำเร็จ'**
  String get eventPayFailed;

  /// No description provided for @eventRetried.
  ///
  /// In th, this message translates to:
  /// **'โอนใหม่'**
  String get eventRetried;

  /// No description provided for @deviceName.
  ///
  /// In th, this message translates to:
  /// **'ชื่ออุปกรณ์'**
  String get deviceName;

  /// No description provided for @workOrderEventCreated.
  ///
  /// In th, this message translates to:
  /// **'สร้างงานซ่อม'**
  String get workOrderEventCreated;

  /// No description provided for @workOrderEventAssigned.
  ///
  /// In th, this message translates to:
  /// **'มอบหมายช่าง'**
  String get workOrderEventAssigned;

  /// No description provided for @workOrderEventReceived.
  ///
  /// In th, this message translates to:
  /// **'ช่างรับงาน'**
  String get workOrderEventReceived;

  /// No description provided for @workOrderEventStarted.
  ///
  /// In th, this message translates to:
  /// **'เริ่มดำเนินการ'**
  String get workOrderEventStarted;

  /// No description provided for @workOrderEventCompleted.
  ///
  /// In th, this message translates to:
  /// **'ดำเนินการเสร็จสิ้น'**
  String get workOrderEventCompleted;

  /// No description provided for @workOrderEventClosed.
  ///
  /// In th, this message translates to:
  /// **'ปิดงานซ่อม'**
  String get workOrderEventClosed;

  /// No description provided for @checkoutChannelUnavailable.
  ///
  /// In th, this message translates to:
  /// **'ยังไม่เปิดให้ใช้ช่องทางชำระเงินนี้'**
  String get checkoutChannelUnavailable;

  /// No description provided for @checkoutChannelError.
  ///
  /// In th, this message translates to:
  /// **'บริการชำระเงินขัดข้อง กรุณาลองใหม่ภายหลัง'**
  String get checkoutChannelError;

  /// No description provided for @language.
  ///
  /// In th, this message translates to:
  /// **'ภาษา'**
  String get language;

  /// No description provided for @selectLanguage.
  ///
  /// In th, this message translates to:
  /// **'เลือกภาษา'**
  String get selectLanguage;

  /// No description provided for @selectDevice.
  ///
  /// In th, this message translates to:
  /// **'เลือกอุปกรณ์'**
  String get selectDevice;

  /// No description provided for @allDevices.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์ทั้งหมด'**
  String get allDevices;

  /// No description provided for @noMatchingOptions.
  ///
  /// In th, this message translates to:
  /// **'ไม่มีตัวเลือกที่ตรงกัน'**
  String get noMatchingOptions;

  /// No description provided for @selectRecipientType.
  ///
  /// In th, this message translates to:
  /// **'เลือกประเภทผู้รับเงิน'**
  String get selectRecipientType;

  /// No description provided for @selectBank.
  ///
  /// In th, this message translates to:
  /// **'เลือกธนาคาร'**
  String get selectBank;

  /// No description provided for @changePassword.
  ///
  /// In th, this message translates to:
  /// **'เปลี่ยนรหัสผ่าน'**
  String get changePassword;

  /// No description provided for @currentPassword.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านปัจจุบัน'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านใหม่'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันรหัสผ่านใหม่'**
  String get confirmNewPassword;

  /// No description provided for @changePasswordAction.
  ///
  /// In th, this message translates to:
  /// **'ยืนยันการเปลี่ยน'**
  String get changePasswordAction;

  /// No description provided for @changePasswordIncomplete.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกรหัสผ่านปัจจุบัน รหัสผ่านใหม่ และยืนยันรหัสผ่านใหม่'**
  String get changePasswordIncomplete;

  /// No description provided for @changePasswordLength.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านใหม่ต้องมี 8–64 ตัวอักษร'**
  String get changePasswordLength;

  /// No description provided for @changePasswordMismatch.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านใหม่ทั้งสองครั้งไม่ตรงกัน'**
  String get changePasswordMismatch;

  /// No description provided for @changePasswordSame.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านใหม่ต้องไม่เหมือนรหัสผ่านปัจจุบัน'**
  String get changePasswordSame;

  /// No description provided for @changePasswordIncorrect.
  ///
  /// In th, this message translates to:
  /// **'รหัสผ่านปัจจุบันไม่ถูกต้อง'**
  String get changePasswordIncorrect;

  /// No description provided for @changePasswordFailed.
  ///
  /// In th, this message translates to:
  /// **'เปลี่ยนรหัสผ่านไม่สำเร็จ กรุณาลองใหม่ภายหลัง'**
  String get changePasswordFailed;

  /// No description provided for @changePasswordTooManyAttempts.
  ///
  /// In th, this message translates to:
  /// **'ลองบ่อยเกินไป กรุณาลองใหม่ภายหลัง'**
  String get changePasswordTooManyAttempts;

  /// No description provided for @passwordChangedRelogin.
  ///
  /// In th, this message translates to:
  /// **'เปลี่ยนรหัสผ่านแล้ว กรุณาเข้าสู่ระบบใหม่'**
  String get passwordChangedRelogin;

  /// No description provided for @deviceRegion.
  ///
  /// In th, this message translates to:
  /// **'ตำแหน่ง'**
  String get deviceRegion;

  /// No description provided for @deviceAddress.
  ///
  /// In th, this message translates to:
  /// **'ที่อยู่โดยละเอียด'**
  String get deviceAddress;

  /// No description provided for @workOrderSource.
  ///
  /// In th, this message translates to:
  /// **'ที่มา'**
  String get workOrderSource;

  /// No description provided for @workOrderSourcePartnerReport.
  ///
  /// In th, this message translates to:
  /// **'เจ้าของแจ้งซ่อม'**
  String get workOrderSourcePartnerReport;

  /// No description provided for @workOrderSourceAlarm.
  ///
  /// In th, this message translates to:
  /// **'อุปกรณ์แจ้งเตือน'**
  String get workOrderSourceAlarm;

  /// No description provided for @workOrderSourceManual.
  ///
  /// In th, this message translates to:
  /// **'สร้างโดยเจ้าหน้าที่'**
  String get workOrderSourceManual;

  /// No description provided for @repairCancelNotAllowed.
  ///
  /// In th, this message translates to:
  /// **'งานซ่อมเข้าสู่การดำเนินการแล้ว'**
  String get repairCancelNotAllowed;

  /// No description provided for @repairPhotoCount.
  ///
  /// In th, this message translates to:
  /// **'เพิ่มแล้ว {count}/5 รูป'**
  String repairPhotoCount(String count);

  /// No description provided for @icCardNoRequired.
  ///
  /// In th, this message translates to:
  /// **'กรุณากรอกเลขบัตร'**
  String get icCardNoRequired;

  /// No description provided for @icCardOverLimit.
  ///
  /// In th, this message translates to:
  /// **'จำนวนเงินเติมต่อครั้งต้องไม่เกิน {amount}'**
  String icCardOverLimit(String amount);

  /// No description provided for @icCardEstimatedBalance.
  ///
  /// In th, this message translates to:
  /// **'ยอดคงเหลือหลังเติมเงิน'**
  String get icCardEstimatedBalance;

  /// No description provided for @icCardCannotRecharge.
  ///
  /// In th, this message translates to:
  /// **'บัตรนี้ไม่สามารถเติมเงินได้ในสถานะปัจจุบัน'**
  String get icCardCannotRecharge;

  /// No description provided for @checkoutRetry.
  ///
  /// In th, this message translates to:
  /// **'ลองใหม่'**
  String get checkoutRetry;

  /// No description provided for @checkoutReturnToQuery.
  ///
  /// In th, this message translates to:
  /// **'กลับไปค้นหา'**
  String get checkoutReturnToQuery;

  /// No description provided for @checkoutPayFailedHint.
  ///
  /// In th, this message translates to:
  /// **'เกิดข้อผิดพลาดระหว่างชำระเงิน กรุณาลองใหม่'**
  String get checkoutPayFailedHint;

  /// No description provided for @msgBusinessDevice.
  ///
  /// In th, this message translates to:
  /// **'ความเป็นเจ้าของอุปกรณ์'**
  String get msgBusinessDevice;

  /// No description provided for @msgBusinessProfit.
  ///
  /// In th, this message translates to:
  /// **'บิลส่วนแบ่งกำไร'**
  String get msgBusinessProfit;

  /// No description provided for @msgBusinessWithdrawal.
  ///
  /// In th, this message translates to:
  /// **'การถอนเงิน'**
  String get msgBusinessWithdrawal;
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
      <String>['th', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'th':
      return AppLocalizationsTh();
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
