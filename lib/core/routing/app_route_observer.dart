import 'package:flutter/widgets.dart';

/// 全局路由观察者，用于页面在子路由关闭后按需刷新自身数据。
final RouteObserver<ModalRoute<dynamic>> appRouteObserver =
    RouteObserver<ModalRoute<dynamic>>();
