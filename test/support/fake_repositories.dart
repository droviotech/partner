import 'package:partner/contracts/common/finance_status.dart';
import 'package:partner/contracts/device/device_models.dart';
import 'package:partner/contracts/device/device_repository.dart';
import 'package:partner/contracts/home/home_models.dart';
import 'package:partner/contracts/home/home_repository.dart';
import 'package:partner/contracts/ic_card/ic_card_models.dart';
import 'package:partner/contracts/ic_card/ic_card_repository.dart';
import 'package:partner/contracts/messages/message_models.dart';
import 'package:partner/contracts/messages/message_repository.dart';
import 'package:partner/contracts/order/order_models.dart';
import 'package:partner/contracts/order/order_repository.dart';
import 'package:partner/contracts/payout/payout_models.dart';
import 'package:partner/contracts/payout/payout_repository.dart';
import 'package:partner/contracts/profit/profit_models.dart';
import 'package:partner/contracts/profit/profit_repository.dart';
import 'package:partner/contracts/withdrawal/withdrawal_models.dart';
import 'package:partner/contracts/withdrawal/withdrawal_repository.dart';
import 'package:partner/contracts/work_order/work_order_models.dart';
import 'package:partner/contracts/work_order/work_order_repository.dart';
import 'package:partner/core/api/pagination.dart';

const sampleEligibility = EligibilityDto(eligible: true, blockers: []);
const sampleReadiness = PayoutReadinessDto(ready: true, blockers: []);

class FakeHomeRepository implements HomeRepository {
  PartnerHomeDto home = const PartnerHomeDto(
    partnerId: 7,
    code: 'OWN-001',
    name: '测试机主',
    partnerType: 'owner',
    phone: '0800000000',
    unsettledCents: 50000,
    settlingCents: 10000,
    appliableCents: 40000,
    settledCents: 20000,
    minWithdrawCents: 10000,
    deviceCount: 2,
    onlineDeviceCount: 1,
    offlineDeviceCount: 1,
    abnormalDeviceCount: 1,
    monthOrderCount: 12,
    maintenanceCount: 1,
    workOrderTodo: 0,
    todayIncomeCents: 15675,
    todayWaterMl: 125000,
    withdrawalEligibility: sampleEligibility,
    payoutReadiness: sampleReadiness,
  );

  @override
  Future<PartnerHomeDto> loadHome() async => home;
}

class FakeDeviceRepository implements DeviceRepository {
  List<PartnerDeviceDto> devices = const [
    PartnerDeviceDto(
      id: 1,
      sn: 'SN-G-000001',
      name: '演示设备',
      model: 'Drovio S6',
      ownership: 'rental',
      region: '1001',
      address: '曼谷',
      networkStatus: 'online',
      runStatus: 'standby',
      waterLevel: 'high',
      tenureStart: '2026-12-01T00:00:00Z',
      tenureVolumeMl: 120000,
      todayVolumeMl: 3000,
    ),
  ];

  PartnerDeviceDetailDto? detail;
  String? lastNetworkStatus;
  bool? lastAbnormal;

  @override
  Future<PageResult<PartnerDeviceDto>> listDevices({
    String? keyword,
    String? ownership,
    String? networkStatus,
    String? runStatus,
    bool? abnormal,
    int page = 1,
    int pageSize = 20,
  }) async {
    lastNetworkStatus = networkStatus;
    lastAbnormal = abnormal;
    return PageResult(items: devices, total: devices.length);
  }

  @override
  Future<PartnerDeviceDetailDto> deviceDetail(int id) async =>
      detail ??
      PartnerDeviceDetailDto(
        device: devices.first,
        recentOrders: const [
          PartnerWaterOrderBriefDto(
            orderNo: 'WO-1',
            waterType: 'pure',
            actualVolumeMl: 1000,
            totalCents: 1500,
            profitAmountCents: 225,
            completedAt: '2026-12-20T03:00:00Z',
          ),
        ],
        workOrders: const [],
      );
}

class FakeOrderRepository implements OrderRepository {
  @override
  Future<PageResult<PartnerOrderDto>> listOrders({
    int? deviceId,
    String? keyword,
    String? startDate,
    String? endDate,
    int page = 1,
    int pageSize = 20,
  }) async => const PageResult(
    items: [
      PartnerOrderDto(
        orderNo: 'ORD-1',
        deviceId: 1,
        deviceSn: 'SN-G-000001',
        deviceName: '演示设备',
        waterType: 'pure',
        actualVolumeMl: 1000,
        totalCents: 1500,
        profitAmountCents: 225,
        completedAt: '2026-12-20T03:00:00Z',
      ),
    ],
    total: 1,
  );
}

class FakeProfitRepository implements ProfitRepository {
  FinanceSummaryDto summary = const FinanceSummaryDto(
    unsettledCents: 50000,
    settlingCents: 10000,
    appliableCents: 40000,
    settledCents: 20000,
    minWithdrawCents: 10000,
    withdrawalEligibility: sampleEligibility,
    payoutReadiness: sampleReadiness,
  );

  @override
  Future<PageResult<CommissionBillDto>> listBills({
    String? billNo,
    String? startDate,
    String? endDate,
    int page = 1,
    int pageSize = 20,
  }) async => const PageResult(
    items: [
      CommissionBillDto(
        billNo: 'B-20261220-OWN001',
        partnerId: 7,
        partnerCode: 'OWN-001',
        partnerName: '测试机主',
        partnerType: 'owner',
        businessDate: '2026-12-20',
        deviceCount: 1,
        orderCount: 3,
        pureVolumeMl: 3000,
        mineralVolumeMl: 2000,
        amountCents: 2500,
        createdAt: '2026-12-21T00:00:00Z',
      ),
    ],
    total: 1,
  );

  @override
  Future<CommissionBillDetailDto> billDetail(String billNo) async =>
      CommissionBillDetailDto(
        billNo: billNo,
        partnerId: 7,
        partnerCode: 'OWN-001',
        partnerName: '测试机主',
        partnerType: 'owner',
        businessDate: '2026-12-20',
        deviceCount: 1,
        orderCount: 1,
        pureVolumeMl: 1000,
        mineralVolumeMl: 0,
        amountCents: 1500,
        createdAt: '2026-12-21T00:00:00Z',
        pureAmountCents: 1500,
        mineralAmountCents: 0,
      );

  @override
  Future<PageResult<CommissionBillOrderDto>> billOrders(
    String billNo, {
    int page = 1,
    int pageSize = 20,
  }) async => const PageResult(
    items: [
      CommissionBillOrderDto(
        orderNo: 'ORD-1',
        deviceSn: 'SN-G-000001',
        deviceName: '演示设备',
        waterType: 'pure',
        volumeMl: 1000,
        amountCents: 1500,
        businessAt: '2026-12-20T03:00:00Z',
      ),
    ],
    total: 1,
  );

  @override
  Future<FinanceSummaryDto> financeSummary() async => summary;
}

class FakeWithdrawalRepository implements WithdrawalRepository {
  WithdrawalDetailDto? created;
  int createCalls = 0;

  @override
  Future<PageResult<WithdrawalDto>> listWithdrawals({
    String? status,
    String? no,
    int page = 1,
    int pageSize = 20,
  }) async => const PageResult(items: [], total: 0);

  @override
  Future<WithdrawalDetailDto> withdrawalDetail(int id) async =>
      created ?? _detail(1);

  @override
  Future<WithdrawalDetailDto> createWithdrawal({
    required String idempotencyKey,
  }) async {
    createCalls += 1;
    return created ??= _detail(1);
  }

  WithdrawalDetailDto _detail(int id) => WithdrawalDetailDto(
    id: id,
    no: 'WD-20261221-001',
    partnerId: 7,
    partnerCode: 'OWN-001',
    partnerName: '测试机主',
    partnerType: 'owner',
    appliedAmountCents: 40000,
    approvedAmountCents: 0,
    payAmountCents: 0,
    status: 'pending_approval',
    appliedAt: '2026-12-21T02:00:00Z',
    approvedAt: '',
    paidAt: '',
    failedAt: '',
    adjustReason: '',
    rejectReason: '',
    minWithdrawCents: 10000,
    providerTransferNo: '',
    payoutSnapshot: null,
    payoutReadiness: sampleReadiness,
    approvalCapCents: 40000,
    bills: const [],
    attempts: const [],
    events: const [],
  );
}

class FakePayoutRepository implements PayoutRepository {
  PayoutAccountDto account = const PayoutAccountDto(
    partnerId: 7,
    registered: false,
    recipientType: '',
    recipientName: '',
    bankCode: '',
    bankName: '',
    accountLast4: '',
    holderName: '',
    email: '',
    hasTaxId: false,
    verifyStatus: 'pending',
    providerActive: false,
    providerFailureCode: '',
    providerSyncedAt: '',
    providerRequirements: RecipientRequirementsDto(
      provider: 'mock',
      requiredFields: [
        'recipient_type',
        'recipient_name',
        'bank_code',
        'account_no',
        'holder_name',
      ],
      optionalFields: ['email', 'tax_id'],
      conditionalFields: [],
    ),
    changeLog: [],
    updatedAt: '',
    updatedByName: '',
    providerExtra: null,
  );

  int saveCalls = 0;
  PayoutAccountSaveParams? lastParams;
  String? lastKey;

  @override
  Future<PayoutAccountDto> getAccount() async => account;

  List<PartnerBankDto> bankList = const [
    PartnerBankDto(code: 'kbank', name: '开泰银行'),
  ];

  @override
  Future<List<PartnerBankDto>> banks() async => bankList;

  @override
  Future<PayoutAccountDto> saveAccount(
    PayoutAccountSaveParams params, {
    required String idempotencyKey,
  }) async {
    saveCalls += 1;
    lastParams = params;
    lastKey = idempotencyKey;
    return account;
  }
}

class FakeWorkOrderRepository implements WorkOrderRepository {
  @override
  Future<PageResult<WorkOrderSummaryDto>> listWorkOrders({
    String? status,
    String? statusGroup,
    String? problemType,
    String? keyword,
    int page = 1,
    int pageSize = 20,
  }) async => const PageResult(items: [], total: 0);

  @override
  Future<WorkOrderDetailDto> workOrderDetail(String no) async =>
      WorkOrderDetailDto(
        no: no,
        source: 'partner_report',
        problemType: 'device_fault',
        status: 'pending',
        description: '设备不出水',
        deviceId: 1,
        deviceSn: 'SN-G-000001',
        regionCode: '1001',
        assigneeId: 0,
        assigneeName: '',
        assigneePhone: '',
        creatorId: 7,
        creatorName: '测试机主',
        createdAt: '2026-12-21T02:00:00Z',
        assignedAt: '',
        receivedAt: '',
        startedAt: '',
        completedAt: '',
        closedAt: '',
        closeReason: '',
        processingNote: '',
        attachmentUrls: const [],
        processingPhotos: const [],
        alarmTypes: const [],
        events: const [],
      );

  @override
  Future<WorkOrderDetailDto> createWorkOrder(
    WorkOrderCreateParams params, {
    required String idempotencyKey,
  }) async => workOrderDetail('WO-20261221-001');

  @override
  Future<void> cancelWorkOrder(
    String no, {
    required String idempotencyKey,
  }) async {}

  @override
  Future<String> uploadImage(String filePath) async =>
      'https://example.com/$filePath';
}

class FakeICCardRepository implements ICCardRepository {
  ICCardDto? card;

  @override
  Future<List<String>> listPaymentMethods() async => [
    'line_pay',
    'alipay',
    'wechat_pay',
  ];

  @override
  Future<ICCardDto> queryCard(String cardNo) async =>
      card ??
      ICCardDto(
        cardNo: cardNo,
        status: 'enabled',
        balanceCents: 5000,
        canRecharge: true,
        recentLedgers: const [],
      );

  @override
  Future<RechargeOrderDto> createRechargeOrder({
    required String cardNo,
    required int amountCents,
    required String paymentMethod,
    required String idempotencyKey,
  }) async => RechargeOrderDto(
    orderNo: 'RC202612210001',
    cardNo: cardNo,
    amountCents: amountCents,
    paidCents: 0,
    refundCents: 0,
    paymentMethod: paymentMethod,
    status: 'pending_payment',
    abnormal: false,
    abnormalReason: '',
    refundStatus: 'none',
    initiatorType: 'partner',
    payUrl: '',
    qrCode: '',
    expiresAt: '',
    createdAt: '2026-12-21T02:00:00Z',
    paidAt: '',
  );

  @override
  Future<RechargeOrderPageDto> listRechargeOrders({
    String? status,
    int page = 1,
    int pageSize = 20,
  }) async =>
      const RechargeOrderPageDto(items: [], total: 0, paidTotalCents: 0);

  @override
  Future<RechargeOrderDto> syncPayment(String orderNo) async =>
      RechargeOrderDto(
        orderNo: orderNo,
        cardNo: '123456789',
        amountCents: 10000,
        paidCents: 0,
        refundCents: 0,
        paymentMethod: 'line_pay',
        status: 'pending_payment',
        abnormal: false,
        abnormalReason: '',
        refundStatus: 'none',
        initiatorType: 'partner',
        payUrl: '',
        qrCode: '',
        expiresAt: '',
        createdAt: '2026-12-21T02:00:00Z',
        paidAt: '',
      );

  @override
  Future<RechargeOrderDto> cancelRechargeOrder(String orderNo) async =>
      RechargeOrderDto(
        orderNo: orderNo,
        cardNo: '123456789',
        amountCents: 10000,
        paidCents: 0,
        refundCents: 0,
        paymentMethod: 'line_pay',
        status: 'cancelled',
        abnormal: false,
        abnormalReason: '',
        refundStatus: 'none',
        initiatorType: 'partner',
        payUrl: '',
        qrCode: '',
        expiresAt: '',
        createdAt: '2026-12-21T02:00:00Z',
        paidAt: '',
      );
}

class FakeMessageRepository implements MessageRepository {
  int unreadTotal = 0;
  int markAllReadCalls = 0;
  int markReadCalls = 0;
  String? lastToken;
  String? lastUnregisteredToken;

  @override
  Future<AppMessagePageDto> listMessages({
    String? type,
    int page = 1,
    int pageSize = 20,
  }) async => const AppMessagePageDto(
    items: [],
    total: 0,
    unreadCounts: {},
    unreadTotal: 0,
  );

  @override
  Future<AppMessageDetailDto> messageDetail(int id) async =>
      AppMessageDetailDto(
        id: id,
        type: 'announcement',
        title: '系统公告',
        content: '<p>公告正文</p>',
        publishedAt: '2026-12-21T02:00:00Z',
        publisherName: '平台',
        read: false,
        active: true,
        result: '',
        relatedType: '',
        relatedId: 0,
        relatedNo: '',
        relatedWarehouseId: 0,
        regionCode: '',
      );

  @override
  Future<void> markRead(int id) async => markReadCalls += 1;

  @override
  Future<void> markAllRead() async => markAllReadCalls += 1;

  @override
  Future<int> unreadCount() async => unreadTotal;

  @override
  Future<void> registerPushToken({
    required String token,
    required String platform,
    required String locale,
    required String appVersion,
  }) async => lastToken = token;

  @override
  Future<void> unregisterPushToken(String token) async =>
      lastUnregisteredToken = token;
}
