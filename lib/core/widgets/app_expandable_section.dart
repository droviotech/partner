import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';

class AppExpandableSection extends StatefulWidget {
  const AppExpandableSection({
    super.key,
    required this.title,
    required this.leadingIcon,
    required this.accentColor,
    required this.child,
    this.trailing,
    this.initiallyExpanded = false,
    this.autoExpand = false,
  });

  final String title;
  final IconData leadingIcon;
  final Color accentColor;
  final Widget child;
  final Widget? trailing;
  final bool initiallyExpanded;
  final bool autoExpand;

  @override
  State<AppExpandableSection> createState() => _AppExpandableSectionState();
}

class _AppExpandableSectionState extends State<AppExpandableSection> {
  late var _expanded = widget.initiallyExpanded || widget.autoExpand;

  @override
  void didUpdateWidget(AppExpandableSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.autoExpand && widget.autoExpand) {
      _expanded = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: widget.accentColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Icon(
                      widget.leadingIcon,
                      size: 18,
                      color: widget.accentColor,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (widget.trailing != null) ...[
                    widget.trailing!,
                    const SizedBox(width: AppSpacing.xs),
                  ],
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 160),
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      size: 20,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            child: !_expanded
                ? const SizedBox.shrink()
                : Column(
                    children: [
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: widget.child,
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
