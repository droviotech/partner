import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:partner/core/widgets/widgets.dart';
import 'package:partner/features/device/presentation/device_list_page.dart';
import 'package:partner/features/home/presentation/home_page.dart';
import 'package:partner/features/messages/application/unread_count_cubit.dart';
import 'package:partner/features/messages/presentation/messages_page.dart';
import 'package:partner/features/profile/presentation/profile_page.dart';
import 'package:partner/l10n/generated/app_localizations.dart';

/// 四个底部 Tab 页的切换入口，供页面内快捷入口调用，不经过路由。
class AppTabScope extends InheritedWidget {
  const AppTabScope({
    super.key,
    required this.currentIndex,
    required this.selectTab,
    required super.child,
  });

  final int currentIndex;
  final void Function(int index, {String? messageType, String? deviceStatus})
  selectTab;

  static AppTabScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppTabScope>();

  @override
  bool updateShouldNotify(AppTabScope oldWidget) =>
      currentIndex != oldWidget.currentIndex;
}

class AppShell extends StatefulWidget {
  const AppShell({super.key, this.unreadCubit});

  final UnreadCountCubit? unreadCubit;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;
  String? _messageType;
  int _messageTypeRequestId = 0;
  String? _deviceStatus;
  int _deviceStatusRequestId = 0;
  final Set<int> _visited = {0};

  @override
  void initState() {
    super.initState();
    widget.unreadCubit?.refresh();
  }

  void _selectTab(int index, {String? messageType, String? deviceStatus}) {
    setState(() {
      _index = index;
      _visited.add(index);
      if (messageType != null) {
        _messageType = messageType;
        _messageTypeRequestId += 1;
      }
      if (deviceStatus != null) {
        _deviceStatus = deviceStatus;
        _deviceStatusRequestId += 1;
      }
    });
    if (index == 2) {
      widget.unreadCubit?.refresh();
    }
  }

  Widget _pageOf(int index) {
    switch (index) {
      case 0:
        return const HomePage();
      case 1:
        return DeviceListPage(
          initialStatusFilter: _deviceStatus,
          statusRequestId: _deviceStatusRequestId,
        );
      case 2:
        return MessagesPage(
          initialType: _messageType,
          typeRequestId: _messageTypeRequestId,
        );
      default:
        return const ProfilePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = widget.unreadCubit;
    if (cubit == null) return _buildShell(context, 0);
    return BlocBuilder<UnreadCountCubit, int>(
      bloc: cubit,
      builder: (context, unread) => _buildShell(context, unread),
    );
  }

  Widget _buildShell(BuildContext context, int unread) {
    final l10n = AppLocalizations.of(context);
    return AppDoubleBackGuard(
      enabled: _index == 0,
      hint: l10n.homeExitHint,
      child: AppTabScope(
        currentIndex: _index,
        selectTab: _selectTab,
        child: Scaffold(
          body: IndexedStack(
            index: _index,
            children: [
              for (var i = 0; i < 4; i++)
                _visited.contains(i) ? _pageOf(i) : const SizedBox.shrink(),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: _selectTab,
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home),
                label: l10n.home,
              ),
              NavigationDestination(
                icon: const Icon(Icons.devices_outlined),
                selectedIcon: const Icon(Icons.devices),
                label: l10n.devices,
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: unread > 0,
                  label: Text('$unread'),
                  child: const Icon(Icons.notifications_none_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: unread > 0,
                  label: Text('$unread'),
                  child: const Icon(Icons.notifications_outlined),
                ),
                label: l10n.messages,
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_outline),
                selectedIcon: const Icon(Icons.person),
                label: l10n.me,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
