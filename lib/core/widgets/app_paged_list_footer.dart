import 'package:flutter/material.dart';

class AppPagedListFooter extends StatefulWidget {
  const AppPagedListFooter({
    super.key,
    required this.hasMore,
    required this.loading,
    required this.onLoadMore,
    required this.allLoadedLabel,
    required this.retryLabel,
    this.error,
  });

  final bool hasMore;
  final bool loading;
  final VoidCallback onLoadMore;
  final String allLoadedLabel;
  final String retryLabel;
  final String? error;

  @override
  State<AppPagedListFooter> createState() => _AppPagedListFooterState();
}

class _AppPagedListFooterState extends State<AppPagedListFooter> {
  var _requested = false;

  @override
  void initState() {
    super.initState();
    _scheduleLoad();
  }

  @override
  void didUpdateWidget(AppPagedListFooter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if ((!oldWidget.hasMore && widget.hasMore) ||
        (oldWidget.error != null && widget.error == null)) {
      _requested = false;
    }
    if (oldWidget.loading &&
        !widget.loading &&
        widget.error == null &&
        widget.hasMore) {
      _requested = false;
    }
    _scheduleLoad();
  }

  void _scheduleLoad() {
    if (_requested ||
        !widget.hasMore ||
        widget.loading ||
        widget.error != null) {
      return;
    }
    _requested = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          !widget.hasMore ||
          widget.loading ||
          widget.error != null) {
        return;
      }
      widget.onLoadMore();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.loading || widget.hasMore && widget.error == null) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: SizedBox.square(
            dimension: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }
    if (!widget.hasMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Center(
          child: Text(
            widget.allLoadedLabel,
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: TextButton(
          onPressed: () {
            setState(() => _requested = true);
            widget.onLoadMore();
          },
          child: Text(widget.retryLabel),
        ),
      ),
    );
  }
}
