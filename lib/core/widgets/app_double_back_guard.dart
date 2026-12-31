import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 首页返回拦截：第一次按系统返回键只提示、不退出，短时间内再按一次才返回桌面。
class AppDoubleBackGuard extends StatefulWidget {
  const AppDoubleBackGuard({
    super.key,
    required this.hint,
    required this.child,
    this.enabled = true,
    this.interval = const Duration(seconds: 2),
  });

  /// 第一次按返回时的提示文案
  final String hint;

  /// 是否启用拦截；关闭时按系统默认返回行为处理
  final bool enabled;

  /// 两次返回之间的有效间隔
  final Duration interval;

  final Widget child;

  @override
  State<AppDoubleBackGuard> createState() => _AppDoubleBackGuardState();
}

class _AppDoubleBackGuardState extends State<AppDoubleBackGuard> {
  DateTime? _lastBackAt;

  void _handlePop(bool didPop, Object? result) {
    if (didPop || !widget.enabled) return;

    final now = DateTime.now();
    final last = _lastBackAt;
    if (last != null && now.difference(last) <= widget.interval) {
      SystemNavigator.pop();
      return;
    }

    _lastBackAt = now;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(widget.hint)));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !widget.enabled,
      onPopInvokedWithResult: _handlePop,
      child: widget.child,
    );
  }
}
