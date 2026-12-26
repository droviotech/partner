# 合作方端 App Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 将 `partner` 从 P0 占位工程推进到 H01～H17 可用的合作方原生 App，覆盖账号 + 密码登录、设备与订单、分润提现、收款账户、报修、IC 卡充值和消息中心。

**Architecture:** 延续 `app → features → contracts → core/api` 依赖方向。一个登录账号只对应一条合作方档案和一个身份；同一主体的机主、代理商记录分别用两个登录账号进入，App 内不提供身份切换。设计系统、通用组件和泰国时间工具优先同步仓管端 `warehouse/lib/core/design`、`core/widgets`、`core/time`，复制后仅适配包名与合作端业务，确保三端风格一致。App 使用 4 Tab `首页 / 设备 / 消息 / 我的`，二级页放在 go_router 栈内；所有业务写操作在线提交，仅缓存列表与统计展示，不做离线命令队列。

**Tech Stack:** Flutter 3.38、Dart 3.10、Bloc、go_router、Drift、Dio、get_it + injectable、freezed + json_serializable、Flutter gen_l10n、Firebase Messaging、mobile_scanner、url_launcher。

**Spec:** `/Users/mac/work/flock/pm/docs/superpowers/specs/2026-12-17-partner-platform-design.md`

## Global Constraints

- 已确认口径见共享设计说明 §10：只使用账号 + 密码（接口字段 `login_account`）；后台 W38 文案为“登录账号”，App 登录页仍展示“账号”；一个账号一个身份；双身份是两条独立记录；底栏为首页/设备/消息/我的；系统公告整体投放、业务通知按身份推送。
- 充值记录按既有 `pending_payment/paid/cancelled` 展示为待支付/已支付/已取消，`abnormal=true` 单独标记异常。
- 底栏只在 H01 首页、H02 设备、H12 消息、H08 我的四个一级 Tab 页显示，其余页面全部隐藏。共享设计说明 §11 仍有 2 项真实 Omise 接入待确认，不阻塞 mock 开发与测试；H17 的非核心字段以确认后的 provider requirements 为准。
- `core/` 不出现合作方、分润、工单等业务概念；接口路径和 DTO 只放 `contracts/`，页面只放 `features/`。
- 设计基础以仓管端 `warehouse/lib/core/design`、`core/widgets`、`core/time` 为复制源；复制后将 `package:warehouse/` 改为 `package:partner/`，不另造一套颜色、间距、圆角、文字样式、表单或状态组件。
- 仓库端业务专用内容不得复制到合作端 `core`：至少排除 `app_scanned_asset_row.dart` 与 `AppColors.categoryHighValue/categoryFilter/categoryNormalPart/categoryConsumable`；合作方专属组件放 `features/`。
- 合作端所有后端 RFC3339 时间、泰国当地时间和业务日展示统一使用 `core/time/bangkok_time.dart`（固定 UTC+7），页面不得使用设备本地时区或散落调用 `DateFormat`。
- 现有 `core/design/widgets/primary_button.dart` 收敛到仓管端同款 `core/widgets/app_primary_button.dart`，删除重复按钮封装，并同步修改登录页与测试。
- 提现资格与收款就绪度只消费后端返回的 `withdrawal_eligibility`、`payout_readiness` 及 `blockers`；App 按 blocker code 做多语言映射和引导，不在 Cubit/页面重新拼“是否低于门槛、是否有在途单、是否已验证”规则。
- 后端未就绪时 H05 不允许申请提现；开发/测试环境用 testkit 的 Omise mock 卡片模拟验证通过/失败、激活/停用和打款成功/失败，App 不依赖真实 Omise 账号。
- 关键写接口统一带 `Idempotency-Key`：创建提现、创建充值单、创建/取消报修、保存收款账户。每个用户动作生成一次随机 key，网络超时或结果未知时复用原 key 重试，明确成功后清除；不得在页面中用业务参数拼固定幂等键。
- 本地 Drift 数据与内存缓存必须按 `partnerId` 分区；切换账号、退出、401、停用或密码更新时清理上一个身份的业务缓存，语言偏好等非业务设置保留。完整银行账号与税号不写入本地缓存、日志或错误上报。
- 金额字段按整数萨当解析、水量按毫升解析，展示时才转换；禁止用 `double` 做金额运算。
- 在线为主：支付、充值、提现、收款账户保存必须联网；列表和统计允许内存/本地缓存，但联网后以服务端为准。
- 多语言支持泰文 `th` 和简体中文 `zh-Hans`，无匹配回退泰文；请求统一带 `Accept-Language`。
- OpenAPI 生成物 `lib/contracts/generated/**` 只能通过 `tools/openapi/refresh.sh` 更新，不手改。
- 新功能按仓库要求补充对应 unit/widget 测试；测试不阻断构建但提交前必须运行并记录结果。
- 不写死密码、密钥、服务器地址；`.env.local`、签名材料、真实配置不入库。
- 未经用户明确指令，不执行 `git commit` 或 `git push`。

---

### Task 1: 用正式 OpenAPI 替换空 `/partner/` 契约

**Files:**
- Modify: `/Users/mac/work/flock/partner/lib/contracts/swagger/openapi.yaml`（脚本生成）
- Modify: `/Users/mac/work/flock/partner/lib/contracts/generated/**`（脚本生成）
- Modify: `/Users/mac/work/flock/partner/lib/contracts/auth/auth_models.dart`
- Create: `/Users/mac/work/flock/partner/lib/core/api/idempotency_key.dart`
- Create: `/Users/mac/work/flock/partner/test/unit/api/idempotency_key_test.dart`

**Interfaces:**
- Consumes: `egret` 已部署到 dev 的 `/api/docs/openapi.yaml`，且其中存在全部 `/partner/*` 路径。
- Produces: 生成模型与按领域拆分的 contracts。

- [x] **Step 1: 在 `egret` dev 可用后刷新规范**

Run:

```bash
cd /Users/mac/work/flock/partner
bash tools/openapi/refresh.sh
```

Expected: 输出显示 `paths > 0`，`lib/contracts/generated/` 出现 `/partner/auth`、`/partner/home`、`/partner/devices`、`/partner/commission-bills`、`/partner/withdrawals`、`/partner/work-orders`、`/partner/ic-cards`、`/partner/messages` 等模型。

- [x] **Step 2: 建立合作方认证模型**

在 `contracts/auth/auth_models.dart` 将员工 `OperatorProfileDto` 替换为单个合作方档案模型：

```dart
enum PartnerType { owner, agent }

class PartnerProfileDto {
  const PartnerProfileDto({
    required this.id,
    required this.code,
    required this.type,
    required this.name,
    required this.phone,
    required this.status,
  });
  final int id;
  final String code;
  final PartnerType type;
  final String name;
  final String phone;
  final String status;
}

class PartnerSessionDto {
  const PartnerSessionDto({
    required this.token,
    required this.profile,
  });
  final String token;
  final PartnerProfileDto profile;
}
```

不建立 `identities[]`、`activeIdentity` 或本地身份切换状态；`/auth/me` 直接返回当前登录合作方档案。

- [x] **Step 3: 按领域拆 Repository 契约**

在 `contracts/` 下建立：

```text
auth/auth_repository.dart
home/home_repository.dart
device/device_repository.dart
order/order_repository.dart
profit/profit_repository.dart
withdrawal/withdrawal_repository.dart
payout/payout_repository.dart
work_order/work_order_repository.dart
ic_card/ic_card_repository.dart
messages/message_repository.dart
```

每个接口都有明确请求/响应类型，页面不直接依赖生成模型。

写接口的 Repository 方法必须显式接收 `idempotencyKey` 并放到 `Idempotency-Key` 请求头：

```text
withdrawalRepository.create(..., required String idempotencyKey)
icCardRepository.createRechargeOrder(..., required String idempotencyKey)
workOrderRepository.create(..., required String idempotencyKey)
workOrderRepository.cancel(..., required String idempotencyKey)
payoutRepository.save(..., required String idempotencyKey)
```

不要用金额、卡号、设备号等业务字段拼接固定键，否则不同业务动作会错误重放首次结果。

- [x] **Step 4: 保留 core 中立性**

不改动 `core/api` 的业务边界。现有 `SessionStore` 仍只持久化 token 和数字主体 ID；业务层不把该字段暴露为“员工操作员”。合作方档案保存在 `AuthCubit` 状态中，启动时用 `/partner/auth/me` 恢复。

- [x] **Step 5: 提供客户端幂等键生成工具**

在 `core/api/idempotency_key.dart` 提供 `generateIdempotencyKey()`：使用 `Random.secure()` 生成 128 位随机数并编码为 32 位小写十六进制字符串，不引入业务概念和额外依赖。Repository 只接收并使用该值，不在 core 内保存“当前页面动作”状态；动作级生命周期由对应 Cubit 管理。`idempotency_key_test.dart` 断言连续生成的键不相等且均匹配 `^[0-9a-f]{32}$`。

---

### Task 2: 同步仓库端 core 设计系统、通用组件与泰国时间工具

**Files:**
- Modify: `/Users/mac/work/flock/partner/lib/core/design/app_colors.dart`
- Create: `/Users/mac/work/flock/partner/lib/core/design/app_metrics.dart`
- Modify: `/Users/mac/work/flock/partner/lib/core/design/app_text_styles.dart`
- Modify: `/Users/mac/work/flock/partner/lib/core/design/app_theme.dart`
- Create: `/Users/mac/work/flock/partner/lib/core/time/bangkok_time.dart`
- Create: `/Users/mac/work/flock/partner/lib/core/widgets/widgets.dart`
- Create: `/Users/mac/work/flock/partner/lib/core/widgets/` 下从仓库端复制的通用组件（清单见 Step 2）
- Delete: `/Users/mac/work/flock/partner/lib/core/design/widgets/primary_button.dart`
- Modify: `/Users/mac/work/flock/partner/lib/features/auth/presentation/login_page.dart`
- Delete: `/Users/mac/work/flock/partner/test/widget/design/primary_button_test.dart`
- Create: `/Users/mac/work/flock/partner/test/widget/design/app_primary_button_test.dart`
- Create: `/Users/mac/work/flock/partner/test/widget/design/app_design_components_test.dart`
- Create: `/Users/mac/work/flock/partner/test/unit/time/bangkok_time_test.dart`

**Interfaces:**
- Consumes: `/Users/mac/work/flock/warehouse/lib/core/design/**`、`/Users/mac/work/flock/warehouse/lib/core/widgets/**`、`/Users/mac/work/flock/warehouse/lib/core/time/bangkok_time.dart`、`intl 0.20.2`。
- Produces:
  - `AppColors`、`AppSpacing`、`AppRadius`、`AppSize`、`AppTextStyles`、`AppTheme`。
  - `package:partner/core/widgets/widgets.dart` 通用组件桶与 `AppPrimaryButton` 等组件。
  - `bangkokUtcOffset`、`toBangkokTime`、`parseBangkokInstant`、`parseBangkokDateTime`、`formatBangkokDateTime`、`formatBangkokDateTimeString`。

- [x] **Step 1: 同步仓库端设计令牌与主题**

以以下仓库端文件为复制源：

```text
warehouse/lib/core/design/app_colors.dart
warehouse/lib/core/design/app_metrics.dart
warehouse/lib/core/design/app_text_styles.dart
warehouse/lib/core/design/app_theme.dart
```

执行要求：

1. 创建 `lib/core/design/app_metrics.dart`，保留 `AppSpacing`、`AppRadius`、`AppSize` 的名称和值。
2. 用仓库端的通用颜色、文字层级和主题配置替换合作端现有实现；`AppColors` 排除只在仓管资产域使用的 `categoryHighValue`、`categoryFilter`、`categoryNormalPart`、`categoryConsumable`，其余 `primary/primaryDark/primarySoft/background/surface/surfaceMuted/error/errorSoft/success/successSoft/warning/warningSoft/info/infoSoft/purple/purpleSoft/textPrimary/textSecondary/textTertiary/divider` 保持一致。
3. 保留 `@singleton class AppTheme` 及 `light` / `dark` getter，避免 `injection.config.dart` 注册关系变化。
4. 不复制仓库端 `lib/core/design/widgets/`（仓库端已改为 `core/widgets/app_primary_button.dart`）；删除合作端旧的 `lib/core/design/widgets/primary_button.dart`。
5. 业务页面不得再定义私有色值、圆角或按钮高度，统一引用 `AppColors`、`AppSpacing`、`AppRadius`、`AppSize`。

- [x] **Step 2: 同步仓库端通用 widgets**

从 `/Users/mac/work/flock/warehouse/lib/core/widgets/` 复制以下通用文件到 `/Users/mac/work/flock/partner/lib/core/widgets/`，并把文件内 `package:warehouse/` 全部替换为 `package:partner/`：

```text
app_bottom_actions.dart
app_bottom_sheet_header.dart
app_empty_state.dart
app_expandable_section.dart
app_filter_chips.dart
app_filter_header.dart
app_filter_sheet.dart
app_form_field.dart
app_paged_list_footer.dart
app_photo_gallery_page.dart
app_picker_field.dart
app_primary_button.dart
app_process_steps.dart
app_scanner_overlay.dart
app_scrollable_tabs.dart
app_section_card.dart
app_segmented_tabs.dart
app_status_chip.dart
app_timeline.dart
commit_on_blur_number_field.dart
widgets.dart
```

不复制 `app_scanned_asset_row.dart`：该文件包含仓管资产扫码/箱码业务语义，合作端不需要。`widgets.dart` 只导出上述已复制文件，绝不导出仓管专用组件。

同步完成后：

1. 将 `lib/features/auth/presentation/login_page.dart` 的旧 `PrimaryButton` 改为 `package:partner/core/widgets/widgets.dart` 中的 `AppPrimaryButton`；
2. 删除旧的 `test/widget/design/primary_button_test.dart`，创建 `test/widget/design/app_primary_button_test.dart`，用 `AppPrimaryButton` 覆盖点击和 loading 禁用；
3. 合作端页面传给这些组件的标题、筛选标签、空态文案、按钮文案全部从 `AppLocalizations` 取值，不在 `features/` 新增硬编码中文或泰文。

- [x] **Step 3: 同步泰国时间工具**

复制：

```text
warehouse/lib/core/time/bangkok_time.dart
-> partner/lib/core/time/bangkok_time.dart

warehouse/test/unit/time/bangkok_time_test.dart
-> partner/test/unit/time/bangkok_time_test.dart
```

`bangkok_time.dart` 不依赖项目业务。Repository/DTO 解析后端 RFC3339 时间统一调用 `parseBangkokInstant`；H01～H17 展示统一调用 `formatBangkokDateTime` / `formatBangkokDateTimeString`；按业务日筛选和展示时通过 `toBangkokTime` 计算，不允许在页面直接使用设备本地时区或自行创建 `DateFormat('yyyy-MM-dd HH:mm')`。

- [x] **Step 4: 同步通用设计组件测试**

以 `warehouse/test/widget/app_design_components_test.dart` 为基础复制到 `test/widget/design/app_design_components_test.dart`，将包名和 `AppLocalizations` 改为 `partner`，并把仓管业务示例替换为中性或合作方示例。测试至少覆盖：

```text
AppSegmentedTabs 与 AppScrollableTabs 的计数、切换和窄屏布局
AppFilterChips 的换行与命中
AppEmptyState 的说明和操作按钮
AppBottomActions 的主次按钮布局与 loading
AppExpandableSection 的展开与 autoExpand
AppFilterHeader 的筛选角标与清除
showAppFilterSheet 选项回传
AppSectionCard / AppStatusChip 的基础展示
AppPrimaryButton 的点击与 loading 禁用
```

- [x] **Step 5: 校验复制边界与测试**

Run:

```bash
cd /Users/mac/work/flock/partner
dart format lib test
flutter analyze --no-fatal-infos
flutter test test/unit/time/bangkok_time_test.dart test/widget/design/app_design_components_test.dart test/widget/design/app_primary_button_test.dart
rg -n "package:warehouse/|AppScannedAsset|categoryHighValue|categoryFilter|categoryNormalPart|categoryConsumable" lib test
```

Expected: 格式、分析与指定测试通过；`rg` 无输出，确认没有遗留仓库端包名、仓管扫码组件或资产分类色。

---

### Task 3: 合作方账号会话与路由守卫

**Files:**
- Modify: `/Users/mac/work/flock/partner/lib/contracts/auth/auth_api.dart`
- Modify: `/Users/mac/work/flock/partner/lib/contracts/auth/auth_repository.dart`
- Modify: `/Users/mac/work/flock/partner/lib/contracts/auth/http_auth_repository.dart`
- Modify: `/Users/mac/work/flock/partner/lib/features/auth/application/auth_state.dart`
- Modify: `/Users/mac/work/flock/partner/lib/features/auth/application/auth_cubit.dart`
- Modify: `/Users/mac/work/flock/partner/lib/features/auth/presentation/login_page.dart`
- Modify: `/Users/mac/work/flock/partner/lib/core/database/tables.dart`
- Modify: `/Users/mac/work/flock/partner/lib/core/database/app_database.dart`
- Modify: `/Users/mac/work/flock/partner/lib/core/database/app_database.g.dart`（`dart run build_runner build` 生成）
- Create: `/Users/mac/work/flock/partner/lib/core/database/identity_cache_store.dart`
- Create: `/Users/mac/work/flock/partner/test/unit/database/identity_cache_store_test.dart`
- Modify: `/Users/mac/work/flock/partner/lib/app/router/app_router.dart`
- Modify: `/Users/mac/work/flock/partner/lib/app/router/route_guards.dart`
- Modify: `/Users/mac/work/flock/partner/test/unit/auth/auth_cubit_test.dart`
- Modify: `/Users/mac/work/flock/partner/test/unit/auth/auth_repository_test.dart`
- Create: `/Users/mac/work/flock/partner/test/widget/auth/login_page_test.dart`

**Interfaces:**
- Consumes: `/partner/auth/login|logout|me`。
- Produces:
  - `AuthState(status, profile, error)`。
  - `AuthCubit.login/logout/bootstrap`。
  - 所有业务请求自动带当前 token；退出或 401 后清理会话、按身份隔离的 Drift 数据和内存缓存。

- [x] **Step 1: 重写登录模型与接口**

`AuthApi` 调用：

```dart
POST /partner/auth/login   {login_account, password}
POST /partner/auth/logout
GET  /partner/auth/me
```

`HttpAuthRepository.login` 保存 token 与当前合作方档案；不接受 `partner_id` 或身份切换参数。

- [x] **Step 2: 处理停用与会话失效**

401 统一清会话、清空当前 `partnerId` 的 Drift 数据与内存缓存并跳 `/login`；403 显示无权限。合作方档案被停用、密码在 W38 被更新或登录失败时分别按后端 `code` 展示对应文案。启动时 `bootstrap()` 先读 token，再调 `me`；没有 token 或 `me` 失效直接进入未登录态，并清理可能遗留的业务缓存。

- [x] **Step 3: 更新登录页**

登录页字段固定为“账号”“密码”“登录”，不因后台 W38 使用“登录账号”而改名；输入框与主按钮使用 Task 2 同步的 `AppFormField` / `AppPrimaryButton`。未登录首屏只有品牌介绍与登录入口，不显示设备信息。错误文案根据 `PARTNER_INVALID_CREDENTIALS`、`PARTNER_DISABLED` 等映射中泰文，不直接显示后端中文。同一主体的机主、代理商记录由管理员分别配置登录账号，App 不提供切换入口。

- [x] **Step 4: 按 `partnerId` 隔离本地业务缓存**

1. 为保持 `core` 业务中立，通用表列统一命名为 `scope_id`：`ReadMessages` 改为 `(scope_id, message_id)` 复合主键；`CommandQueueEntries` 如保留则增加 `scope_id` 列；`partner` App 把当前 `profile.id` 写入该列，后续任何列表/详情缓存表都必须带 `scope_id`，不能只用实体 ID。
2. 新建通用的 `IdentityCacheStore`，提供 `clearScope(int scopeId)` 与 `clearAllScopes()`；只清业务表与内存缓存，不删除语言偏好。清除前从安全会话读取当前数字主体 ID；读不到时用 `clearAllScopes()` 兜底。
3. 登录成功时比较当前会话保存的旧 `partnerId` 与新 `profile.id`，不同则先清旧身份数据再把新 ID 写入安全会话；退出、401、403 停用、密码更新错误均清当前身份业务缓存并清 token。
4. 所有内存分页缓存、首页摘要、设备/订单/消息缓存以 `partnerId` 为 key；页面切换账号后不得命中上一身份的缓存。
5. 不把完整银行账号、税号写入 Drift、SharedPreferences、内存长期缓存或测试快照；只保留后端返回的脱敏摘要。

`identity_cache_store_test.dart` 用两个不同 scope 写入已读消息与队列项，断言 `clearScope(scopeA)` 只删除 A、不删除 B，`clearAllScopes()` 清空全部业务表且不删除语言偏好。

---

### Task 4: 4 Tab Shell、设计基线、国际化与通用请求状态

**Files:**
- Modify: `/Users/mac/work/flock/partner/lib/app/router/app_shell.dart`
- Modify: `/Users/mac/work/flock/partner/lib/app/router/app_router.dart`
- Modify: `/Users/mac/work/flock/partner/lib/app/bootstrap.dart`
- Modify: `/Users/mac/work/flock/partner/lib/l10n/app_th.arb`
- Modify: `/Users/mac/work/flock/partner/lib/l10n/app_zh_Hans.arb`
- Modify: `/Users/mac/work/flock/partner/lib/l10n/generated/**`（`flutter gen-l10n`）
- Modify: `/Users/mac/work/flock/partner/test/widget/app_router_test.dart`
- Modify: `/Users/mac/work/flock/partner/test/widget/l10n_test.dart`

**Interfaces:**
- Consumes: 已登录会话与当前身份。
- Produces: `首页 / 设备 / 消息 / 我的` 四 Tab 及完整二级路由骨架。

- [x] **Step 1: 固定底部导航**

`AppShell` 内部用 `IndexedStack` 维护 4 个 Tab，依次为：

```text
index 0  首页
index 1  设备
index 2  消息
index 3  我的
```

底栏点击只切换 Shell 内部索引，不跳转路由；不注册 `/devices`、`/messages`、`/me` 一级 Tab 路由。删除现有“扫码”和“设置”底 Tab；扫码能力若后续有业务入口，只能作为二级按钮接入，不占底 Tab。

- [x] **Step 2: 定义 H01～H17 路由**

在 `app_router.dart` 注册：

```text
/login
/                           H01 首页（承载 4 个底栏 Tab）
/devices/:id                H03
/orders                     H04
/profit                     H05
/profit/:billNo             H06
/withdrawals                H07
/repair                     H09
/repair/:orderNo            H10
/repair/create              H11
/messages/:id               H13
/ic-card                    H14
/ic-card/checkout           H15
/ic-card/recharges          H16
/payout-account             H17
```

除 `/login` 外全部走会话守卫。只有 H01 首页、H02 设备、H12 消息、H08 我的四个一级 Tab 页保留底栏，其余页面（含 H04、H05、H17）全部隐藏底栏。实现时 `/` 挂载自定义 `AppShell`，四个一级 Tab 由 Shell 内 `IndexedStack` 切换并保留状态；其余页面挂在根导航器下。

在 `app_router_test.dart` 断言：`/` 默认显示 `NavigationBar` 且选中首页，点击底栏可切换设备/消息/我的并更新选中项；任一二级路由均不渲染 `NavigationBar`。

- [x] **Step 3: 统一消费已同步的设计令牌、组件与时间工具**

不另建第二套设计 token。直接消费 Task 2 从仓库端同步的 `AppColors`、`AppSpacing`、`AppRadius`、`AppSize`、`AppTheme`、`core/widgets/widgets.dart` 与 `core/time/bangkok_time.dart`：

```text
列表/筛选：AppFilterHeader、AppSegmentedTabs、AppScrollableTabs、AppFilterChips、AppPagedListFooter
状态/空态：AppEmptyState、AppStatusChip、AppSectionCard、AppExpandableSection
表单/底部操作：AppFormField、AppPickerField、AppBottomActions、AppPrimaryButton
时间展示：formatBangkokDateTime / formatBangkokDateTimeString
```

每个列表页具备 loading、空态、失败重试、下拉刷新与分页到底提示；所有金额用统一格式化工具，负数红字，输入只允许两位小数。页面不得自行定义一套颜色、圆角、按钮高度或时间格式。

- [x] **Step 4: 补齐中泰文资源**

把 H01～H17 所有标题、按钮、空态、错误码映射和表单标签加入 `app_th.arb`、`app_zh_Hans.arb`，执行 `flutter gen-l10n`，不得在页面散落硬编码中文或泰文。

---

### Task 5: H01 首页、H02/H03 设备、H04 取水订单

**Files:**
- Create: `/Users/mac/work/flock/partner/lib/contracts/home/home_repository.dart`
- Create: `/Users/mac/work/flock/partner/lib/contracts/device/device_repository.dart`
- Create: `/Users/mac/work/flock/partner/lib/contracts/order/order_repository.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/home/application/home_cubit.dart`
- Modify: `/Users/mac/work/flock/partner/lib/features/home/presentation/home_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/device/application/device_list_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/device/application/device_detail_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/device/presentation/device_list_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/device/presentation/device_detail_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/order/application/order_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/order/presentation/orders_page.dart`
- Create: corresponding `test/unit/...` and `test/widget/...` files

**Interfaces:**
- Consumes: `/partner/home`、`/partner/devices`、`/partner/devices/:id`、`/partner/orders`。
- Produces: 只读经营视图；无任何设备控制按钮。

- [x] **Step 1: 实现 H01 首页**

登录后展示品牌与欢迎语、当前登录档案的身份标签（机主/代理商）与编号、三张资金卡（结算中 / 可提现金额 / 已结算，点击跳 H05）、设备数与本月订单数、快捷入口（取水订单 / 分润订单 / IC 卡 / 发起报修 / 工单列表，报修类仅机主可见）。设备列表由底栏「设备」进入，首页不重复设置入口。不显示任何身份切换按钮或双身份合并数据。

- [x] **Step 2: 实现 H02 设备列表**

搜索框支持设备编码/名称关键词，右侧二维码按钮扫码识别后回填设备编码并自动筛选；合作方端设备均为租赁，不提供归属筛选、不展示归属标签。列表项名称在左、网络+运行状态标签在右上角，下方展示编码、型号、投放位置，以及同一行展示的今日售水与合作方名下累计售水。列表只读，不出现控制按钮。

- [x] **Step 3: 实现 H03 设备详情**

展示设备概况、网络/运行状态、位置、水位、TDS、今日与累计售水；工作单区域只展示当前机主本人发起的活跃/历史报修工单，不展示告警工单或人工建单。最近 3 条取水订单点击带设备筛选进 H04；机主在页面底部显示“发起报修”，可预选设备跳 H11；代理商不显示。

- [x] **Step 4: 实现 H04 取水订单**

支持设备编码/名称模糊搜索、今日/本周/本月/自定义日期范围；列表展示订单号、设备编码、水类型、水量、金额、时间，只读，不做退款或改单操作。

- [x] **Step 5: 实现缓存与刷新**

设备与首页统计只缓存当前登录档案的最近响应，并在内存中以 `partnerId` 分区；下拉刷新、从后台恢复且超过 30 秒或重新登录时重新请求。离开详情须取消在途请求，防止旧响应覆盖新状态；收到退出、401、账号切换或缓存清理事件后立即丢弃本身份缓存。

---

### Task 6: H05/H06 分润、H07 提现记录与 H17 收款账户

**Files:**
- Create: `/Users/mac/work/flock/partner/lib/contracts/profit/profit_repository.dart`
- Create: `/Users/mac/work/flock/partner/lib/contracts/withdrawal/withdrawal_repository.dart`
- Create: `/Users/mac/work/flock/partner/lib/contracts/payout/payout_repository.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/profit/application/profit_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/profit/application/bill_detail_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/profit/presentation/profit_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/profit/presentation/bill_detail_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/withdrawal/application/withdrawal_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/withdrawal/presentation/withdrawals_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/payout/application/payout_account_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/payout/presentation/payout_account_page.dart`
- Create: corresponding tests

**Interfaces:**
- Consumes: `/partner/commission-bills*`、`/partner/finance/summary`、`/partner/withdrawals*`、`/partner/payout-account*`。
- Produces: 钱包闭环与收款信息自助维护。

- [x] **Step 1: 实现 H05 分润订单**

顶部三卡“结算中 / 可提现金额 / 已结算”，数据取 `/partner/finance/summary`；可提现为负红字。筛选为分润单号与日期范围；账单列表倒序展示日期、订单数、纯/矿水量、金额，点击跳 H06。

- [x] **Step 2: 实现申请提现弹窗**

按钮门禁只消费 `/partner/finance/summary` 返回的 `withdrawal_eligibility`；不得在 App 中用 `appliable_cents`、收款登记布尔值、在途布尔值重新拼条件：

```text
eligible=true                      -> 可申请
payout_not_registered              -> 置灰并引导跳 H17
payout_not_ready                   -> 置灰，展示 payout_readiness.blockers 并引导跳 H17
below_min_withdraw                 -> 展示“可提现 ฿X，低于提现门槛 ฿Y”
no_withdrawable_amount             -> 不可申请
active_withdrawal                  -> 提示已有待审批/打款中申请
partner_disabled                   -> 提示账号已停用
```

blockers 由后端按固定顺序返回，App 取首个可识别 code 决定主提示，并可展示其余说明；未知 code 或 `eligible=false` 但 blockers 为空时显示通用失败文案而不崩溃。`payout_not_ready` 时用 `payout_readiness.blockers` 说明具体是待验证、验证失败、未激活还是服务商异常；不得在 App 自行把 `verified`/`active` 重新组合成资格。

弹窗只显示本次全额申请金额和门槛提示，不提供金额输入；确认前二次确认。用户确认时由 `WithdrawalCubit` 生成一次 `Idempotency-Key`，提交 `POST /partner/withdrawals`；网络超时或结果未知时复用原 key，明确成功后清除并刷新 summary 和 H07，提示“提现申请已提交”。不得显示已废弃的“提交后不可撤回”提示。

- [x] **Step 3: 实现 H06 账单明细**

展示账单号、日期、设备数、总水量、总金额、纯/矿分润合计、取水订单明细（订单号、设备编码、水类型、水量、金额、时间），只读。

- [x] **Step 4: 实现 H07 提现记录**

支持五态 Tab 与审批单号搜索；列表展示单号、申请时间、申请金额、打款金额、状态；详情展示纵向时间线、失败/驳回/改额原因、改额差异、重算差异、三方单号和脱敏收款信息（银行·末 4 位·户名·验证状态）。

- [x] **Step 5: 实现 H17 收款账户**

按当前登录档案加载后端返回的 `provider_requirements`、脱敏当前值与 `payout_readiness`，不写死 7 字段：

1. 新建时核心 5 项必填（收款方类型、收款方名称、银行、银行账号、账户户名），邮箱与税号选填；若当前 Omise 商户属于 PSP Thailand Payout Service 且 D1 确认需要，再按后端 requirements 渲染 `relationship_type` 与支持材料条件字段。
2. 已有账户只展示银行、`account_last4`、户名、是否已登记税号等摘要，不回填完整银行账号和税号；不修改银行/账号时账号留空即沿用原值，填新账号或改银行时必须重新输入完整账号；税号提供保持原值/替换/清除。
3. `payout_readiness.blockers` 用于只读提示（如未登记、待验证、验证失败、未激活），未就绪时 H05 不能申请提现，W50 不能审批通过或重新打款；App 不提供人工改状态或正式环境平台激活入口，mock 环境的模拟操作只在 testkit 中。
4. 保存 `PUT /partner/payout-account` 时由 `PayoutAccountCubit` 生成并携带 `Idempotency-Key`，网络重试复用同键；成功后清除本地输入中的完整账号，只缓存脱敏摘要。银行下拉取后端 Omise 泰国银行字典；户名与收款方名称不一致先弹确认。停用身份不可进入。

---

### Task 7: H08～H11 我的与报修工单

**Files:**
- Create: `/Users/mac/work/flock/partner/lib/contracts/work_order/work_order_repository.dart`
- Modify: `/Users/mac/work/flock/partner/lib/core/native/media_gateway.dart`
- Create: `/Users/mac/work/flock/partner/lib/core/native/image_picker_media_gateway.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/work_order/application/work_order_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/work_order/application/work_order_detail_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/work_order/application/work_order_form_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/work_order/presentation/work_order_list_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/work_order/presentation/work_order_detail_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/work_order/presentation/work_order_create_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/profile/presentation/profile_page.dart`
- Delete: `/Users/mac/work/flock/partner/lib/features/settings/presentation/settings_page.dart`
- Modify: `/Users/mac/work/flock/partner/pubspec.yaml`（新增 `image_picker`）
- Create: corresponding tests

**Interfaces:**
- Consumes: `/partner/work-orders*`、`/partner/uploads`。
- Produces: H08 我的、H09 工单列表、H10 工单详情、H11 发起报修。

- [x] **Step 1: 实现 H08 我的**

展示头像/名称/当前身份、合作方编号、电话、收款摘要与 Omise 验证状态；不显示“切换为机主/代理商”。菜单含报修（仅机主）、IC 卡、充值记录、收款账户、语言切换、退出登录；消息与公告由底栏「消息」进入，不重复设置菜单入口。

- [x] **Step 2: 新增通用媒体网关**

在 `core/native` 抽象 `MediaGateway.pickPhoto({source})`，保留拍照/相册两种通用能力；`image_picker` 只在实现层使用。H11 只调用拍照来源，不展示相册入口；该抽象保持业务中立，不依赖 `contracts`/`features`。

- [x] **Step 3: 实现 H09/H10**

H09 只有“进行中/历史”两个 Tab，数据只含当前机主发起的 `partner_report`；H10 展示单号、设备、地址、问题类型、描述、照片、按原型 Timeline 风格展示的工单进度、运维联系人（处理中）、关闭原因；时间线已完成节点显示绿色圆点与连线，待完成节点显示灰色并保留相同结构；`pending` 显示取消按钮并二次确认，取消请求生成 `Idempotency-Key`，超时重试复用同键，成功后刷新列表与详情。

- [x] **Step 4: 实现 H11 发起报修**

设备预选只读；问题类型固定为设备故障、滤芯到期、外部停水、其他；描述必填；照片最多 5 张、单张 ≤5 MiB，现场照片仅支持拍摄、不提供相册入口；提交前展示确认摘要。提交 `POST /partner/work-orders` 时生成一次 `Idempotency-Key`，网络超时重试复用，明确成功后清除；成功回传 `true` 并返回上一页，由来源页刷新数据；重复工单错误码跳对应 H10 并提示已有工单。

- [x] **Step 5: 处理上传失败**

上传前先本地校验数量/大小/类型；上传中显示逐张进度与可重试，失败不得提交报修；提交成功后清空草稿并返回上一页刷新来源页；无可回退页面时跳 H09 工单列表并刷新。

---

### Task 8: H12/H13 消息中心与推送

**Files:**
- Create: `/Users/mac/work/flock/partner/lib/contracts/messages/message_repository.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/messages/application/messages_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/messages/application/message_detail_cubit.dart`
- Modify: `/Users/mac/work/flock/partner/lib/features/messages/presentation/messages_page.dart`
- Modify: `/Users/mac/work/flock/partner/lib/features/messages/presentation/message_detail_page.dart`
- Modify: `/Users/mac/work/flock/partner/lib/core/native/firebase_push_gateway.dart`
- Modify: `/Users/mac/work/flock/partner/lib/core/native/push_token_reporter.dart`
- Modify: `/Users/mac/work/flock/partner/lib/app/router/app_router.dart`
- Create: corresponding tests

**Interfaces:**
- Consumes: `/partner/messages*`、`/partner/devices/push-token`。
- Produces: 四类统一消息中心、服务端已读与推送深链。

- [x] **Step 1: 实现消息列表**

分类胶囊：全部 / 设备异常 / 工单通知 / 系统公告 / 业务通知；每项展示标题、摘要、时间、未读红点；顶部“全部已读（N）”二次确认；底部消息 Tab 显示未读总数角标。系统公告对全部合作方账号可见；业务通知只显示当前登录身份的接收项，不按 `myRoles` 合并多身份消息。

- [x] **Step 2: 实现消息详情**

进入详情调用单条已读接口；按 `type + related_type` 跳 H03（设备）、H10（工单）、H05（分润账单）或 H07（提现）；操作按钮使用 `AppBottomActions` 固定在页面底部（参照仓管端）；系统公告正文展示富文本/可读 HTML 且不显示操作栏。

- [x] **Step 3: 接通推送**

登录后调用 `/partner/devices/push-token` 注册 FCM token；退出登录调用 DELETE；收到推送时刷新未读数；点击通知按 payload 深链进入对应详情。权限被拒时页面仍可用服务端列表，不阻断登录。

---

### Task 9: H14～H16 IC 卡查询、收银台与充值记录

**Files:**
- Create: `/Users/mac/work/flock/partner/lib/contracts/ic_card/ic_card_repository.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/ic_card/application/ic_card_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/ic_card/application/ic_card_checkout_cubit.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/ic_card/presentation/ic_card_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/ic_card/presentation/ic_card_checkout_page.dart`
- Create: `/Users/mac/work/flock/partner/lib/features/ic_card/presentation/ic_card_recharges_page.dart`
- Create: corresponding tests

**Interfaces:**
- Consumes: `/partner/ic-cards/:card_no`、`/partner/ic-cards/:card_no/recharge-orders`、`/partner/recharge-orders*`（含 `/cancel`）。
- Produces: IC 卡查询、充值下单、5 分钟倒计时、充值记录。

- [x] **Step 1: 实现 H14 查询**

输入 9 位卡号查询（输入框不额外显示「IC 卡号」标签）；展示卡号、状态、余额（负余额红字并提示）、最近 3 条台账；正常卡展示 100/200/500/1000 预设及自定义金额，选择预设金额后同步回显到自定义金额输入框，上限 ฿10,000；停用卡不显示充值入口。

- [x] **Step 2: 实现 H15 收银台**

展示卡号与金额摘要、5 分钟倒计时、支付渠道选择；进入收银台即开始倒计时并持续递减；创建充值单生成一次 `Idempotency-Key` 并提交，结果未知时复用同键重试；按后端返回的 `pay_url`/`qr_code` 拉起支付；返回 App 后调用 `payment/sync`，以服务端状态展示成功/失败/超时，不信任客户端结果；倒计时归零时调用取消接口取消待支付订单并返回上一页。

- [x] **Step 3: 实现 H16 充值记录**

展示累计成功充值金额、卡号与充值单号（可复制）、金额、渠道、时间、状态与异常标记；仅当前合作方发起的记录，按时间倒序；空态可刷新。`pending_payment/paid/cancelled` 展示为“待支付/已支付/已取消”，`abnormal=true` 额外标示“异常”，不自行扩展后端支付状态枚举。

- [x] **Step 4: 防止重复充值**

创建充值单后按钮进入提交中/待支付状态，重复点击复用同一请求和 `Idempotency-Key`；明确成功后清除，下一次新充值生成新键。倒计时归零后调用 `POST /partner/recharge-orders/{order_no}/cancel` 取消待支付订单并返回上一页；返回 H14 时有支付成功结果时重新查询余额。

---

### Task 10: 构建、测试、真机联调与文档回写

**Files:**
- Modify: `/Users/mac/work/flock/partner/docs/architecture.md`
- Modify: `/Users/mac/work/flock/partner/README.md`
- Modify: `/Users/mac/work/flock/partner/AGENTS.md`（仅在实现完成后同步记忆）
- Verify: `/Users/mac/work/flock/partner/.env.local`（仅本机，不入库）

**Interfaces:**
- Consumes: 本地 `egret` 与测试数据（通过 `adb reverse` 连接真机）。
- Produces: 可编译、可安装、可联调的合作方端 App 与更新后的项目文档。

- [x] **Step 1: 更新架构文档**

把 `docs/architecture.md` 中的登录模型、Tab、API 契约状态与合作方功能模块从“待讨论”改为实际实现；删除“LINE 登录/经营 Tab”等已废弃描述。同步记录设计系统、通用组件与 Bangkok time 来自仓库端 `core/design`、`core/widgets`、`core/time`，后续共享样式变更需同步两端；记录 `withdrawal_eligibility`/`payout_readiness` 只消费后端结果、`Idempotency-Key` 生命周期与按 `partnerId` 清理缓存。写入测试与真机验收方式。

- [x] **Step 2: 运行格式、分析和测试**

Run:

```bash
cd /Users/mac/work/flock/partner
dart format --set-exit-if-changed lib test
flutter analyze --no-fatal-infos
flutter test
flutter build apk --debug --dart-define-from-file=.env.local
rg -n "package:warehouse/|AppScannedAsset|categoryHighValue|categoryFilter|categoryNormalPart|categoryConsumable" lib test
```

Expected: format 与 analyze 通过；`flutter test` 结果记录完整；debug APK 构建成功；`rg` 无输出。iOS 在具备 Xcode 签名的机器上再运行本地构建与真机验证。

- [x] **Step 3: 在本地启动 egret 并按 H01～H17 实测**

至少覆盖：

1. 登录页显示“账号 + 密码”并登录、错误密码、停用账号；同一主体两条独立档案分别用各自账号进入，确认 App 无身份切换。
2. H01～H04 三态卡、设备与订单过滤、名下时间段累计售水。
3. H05 消费后端 `withdrawal_eligibility.blockers` 覆盖未登记、低于门槛、无余额、已有在途和停用；核对最低提现额与 blockers 均来自后端。断网/超时后用同一 `Idempotency-Key` 重试提现申请，不产生第二笔待审批单；明确成功后重新申请使用新键。
4. H08 仅展示当前身份；H17 按 provider requirements 渲染字段并展示 `payout_readiness.blockers`，已有账户不回显完整银行账号/税号，修改银行账号必须重输，保存重试复用同键；Omise 验证状态只读展示。
5. H09～H11 工单列表与页签、现场照片仅拍照、提交成功后返回来源页并刷新、重复拦截、取消、自动派发、消息到达、H10 纵向 Timeline 进度；创建报修和取消报修在超时重试时复用同键，不重复建单或报错；代理商无报修入口。
6. H12/H13 未读数、单条/全部已读、四类消息跳转、推送点击。
7. H14～H16 正常卡、停用卡、负余额、三渠道下单、超时、支付成功回调与余额刷新；创建充值单超时重试复用同键，不重复下单，完成后新充值使用新键。
8. 逐页检查底栏：仅 H01/H02/H12/H08 显示且高亮正确，H03～H07、H09～H11、H13～H17 均不显示。
9. 对照仓库端验收设计一致性：主色、文字层级、间距、圆角、按钮、卡片、状态标签、筛选 Tabs、空态和底部操作栏保持一致；所有时间与业务日均按 `Asia/Bangkok` 展示。
10. 同一设备先登录机主再登录代理商，确认设备、订单、分润、消息已读和内存分页缓存不串数据；退出/401/改密后业务缓存清空，语言偏好保留；本地数据库、缓存和日志中不存在完整银行账号或税号。
11. 用 testkit Omise mock 依次制造未验证、验证失败、已验证但未激活、已激活、停用、打款失败和打款成功；确认 `payout_not_ready` 时 H05 申请入口置灰，服务端申请也返回拒绝；收款就绪后才允许提交，随后 W50 才能审批打款。

- [x] **Step 4: 验收设备与多语言**

在 Mac 连接 Android 模拟器或测试机按 `docs/build.md` 验证：中文/泰文切换、跟随系统语言、无匹配回退泰文、手机系统时区变化时业务时间仍按泰国时间显示、桌面名称不随 App 内语言改变；弱网下 loading/失败重试、退出登录后无旧数据残留并清理 token 与缓存。

- [x] **Step 5: 交付记录**

最终回复列出：改动模块、关键文件、从仓库端同步的 core 文件与排除项、OpenAPI 生成结果、接口变化、实际运行的命令和结果、真机/模拟器验证记录，以及仍受环境限制未验证的事项。

> 执行记录（2026-12-23）：按本地联调口径完成。本地启动 `egret`（`http://127.0.0.1:18080`），通过 `adb reverse` 连接 Android 14 真机 `CRT AN00`（`1.0.0+1`），按 H01～H17 完成页面与接口联调；单元/Widget 测试覆盖鉴权、身份缓存隔离、幂等重试、提现 blockers、支付/IC 卡与语言回退。Step 4 真机已验证：中文/泰文手动切换、清除 App 数据后跟随系统中文、系统时区为 `Asia/Tokyo` 时订单时间仍按 `Asia/Bangkok` 展示、断开本地 API 后列表显示加载失败并可重试、恢复连接后重试成功、退出登录后强杀重启仍停留登录页；不支持语言回退泰文以及 token/业务缓存清理由单元/Widget 测试覆盖。桌面名称按系统语言资源提供，App 内切换语言未修改系统/应用 locale。iOS 真机尚未验证。
