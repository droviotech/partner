import 'package:package_info_plus/package_info_plus.dart';

/// 当前安装包的版本号，含构建号，格式 `主.次.修订+构建号`（如 `1.0.0+1`）。
Future<String> currentAppVersion() async =>
    formatAppVersion(await PackageInfo.fromPlatform());

/// 把安装包信息格式化为 `主.次.修订+构建号`；构建号缺失或与版本号相同时只返回版本号。
String formatAppVersion(PackageInfo info) {
  final buildNumber = info.buildNumber.trim();
  return buildNumber.isEmpty || buildNumber == info.version
      ? info.version
      : '${info.version}+$buildNumber';
}
