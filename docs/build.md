# 构建与发布

## 版本号

- 唯一来源为 `pubspec.yaml` 的 `version` 字段，语义化版本：`主.次.修订+构建号`，如 `1.0.0+1`。
- 递增规则：发版时修订号 +1；完整小需求或新能力进次版本号；不兼容改动进主版本号；三端各自独立编号。
- 构建号每次发版 +1，不复用也不回退：它就是 Android 的 versionCode 与 iOS 的 CFBundleVersion，Google Play 与 App Store 都拒绝重复或更小的构建号，Android 侧装低构建号的包也会被当作降级拒绝。
- Android 的 versionName/versionCode、iOS 的 CFBundleShortVersionString/CFBundleVersion 均取自该字段，两端保持一致。
- 发版前只改 `pubspec.yaml` 的 `version`，不要在命令行用 `--build-name` / `--build-number` 覆盖：`flutter build` 默认就从 pubspec 读取，命令行再传一次只会出现与 pubspec 不一致的版本号。

## 环境配置

- 复制 `.env.local.example` 为 `.env.local`（不入库），flutter run/build 时加 `--dart-define-from-file=.env.local`。
- `AppConfig.fromDartDefines()` 读取环境与 API 地址，见 `docs/architecture.md`。

## 签名

- 签名材料只在本机，不入库；`android/keystore.properties.example` 复制为 `android/keystore.properties`。
- 证书为 `android/platform.jks`（keytool 生成，别名 `partner`），debug 与 release 使用同一证书。
- 存在签名材料时 debug/release 均使用该证书；无签名材料时回退 debug 证书（CI 可离线构建，安装包仅用于验证）。
- iOS 签名材料（证书、描述文件）在 Mac 本地管理，不入库。

### CI 签名（Actions secrets）

CI 上由 workflow 从 Actions secrets 恢复签名材料，密钥不写入仓库：

1. 在仓库 Settings → Secrets and variables → Actions 配置 4 个 secret：
   - `ANDROID_KEYSTORE_BASE64`：`base64 -i android/platform.jks | tr -d '\n' | pbcopy`（不要带换行）
   - `ANDROID_KEYSTORE_PASSWORD`：keystore 密码
   - `ANDROID_KEY_ALIAS`：`partner`
   - `ANDROID_KEY_PASSWORD`：key 密码
2. CI 步骤将 base64 解码为 `android/platform.jks`，并从 secrets 生成 `android/keystore.properties`。
3. 未配置 secret 时该步骤跳过，构建使用 debug 证书回退（仅用于验证，不可用于正式分发）。

## 构建命令

- Android release：

  ```bash
  flutter build apk --release
  ```

- iOS release（Mac 本地）：

  ```bash
  flutter build ipa --release
  ```

- 集成测试（真机/模拟器）：

  ```bash
  flutter test integration_test/app_launch_test.dart -d <device>
  ```

- debug：`flutter build apk --debug`

## Firebase 配置

- `android/app/google-services.json`、`ios/Runner/GoogleService-Info.plist` 本地放置，不入库。
- 未配置时 debug/release 构建仍可通过；推送在运行时降级为不可用（`FirebasePushGateway.init` 捕获异常）。

## 分发

- 仓管端/运维端：普通安装包分发。
- 合作方端：应用商店（本项目为合作方端，仅参考）。

## 真机验收清单

- 扫码：手机摄像头扫描条形码/二维码，成功回调触发业务处理。
- 推送：前台通知展示、点击路由、设备 token 上报到 `devices/push-token`。
- 多语言：切换系统语言为泰文/中文，App 内文案跟随系统且无匹配回退泰文；桌面名称分别显示泰文/中文名称，无匹配显示 `Drovio Partner`，App 内手动切换语言不影响桌面名称。
- 会话：401 后自动回到登录页并清理本地会话。
