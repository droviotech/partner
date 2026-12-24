import 'package:flutter/widgets.dart';

abstract class LocaleProvider {
  Locale get currentLocale;

  /// 提供语言变化通知；固定语言的实现返回 null。
  Listenable? get listenable => null;
}

class FixedLocaleProvider implements LocaleProvider {
  FixedLocaleProvider(this.currentLocale);

  @override
  final Locale currentLocale;

  @override
  Listenable? get listenable => null;
}
