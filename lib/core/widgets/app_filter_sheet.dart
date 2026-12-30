import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/design/app_text_styles.dart';
import 'package:partner/core/widgets/app_bottom_sheet_header.dart';
import 'package:partner/core/widgets/app_empty_state.dart';

class AppFilterOption<T> {
  const AppFilterOption({
    required this.value,
    required this.label,
    this.description,
    this.icon,
    this.color,
    this.enabled = true,
  });

  final T value;
  final String label;
  final String? description;
  final IconData? icon;
  final Color? color;
  final bool enabled;
}

class AppFilterSelection<T> {
  const AppFilterSelection(this.value);

  final T value;
}

Future<AppFilterSelection<T>?> showAppFilterSheet<T>({
  required BuildContext context,
  required String title,
  required List<AppFilterOption<T>> options,
  required T selected,
  bool searchable = false,
  String? searchHint,
  required String emptyLabel,
}) {
  final heightFactor = searchable || options.length > 6
      ? 0.78
      : switch (options.length) {
          <= 2 => 0.38,
          <= 4 => 0.48,
          _ => 0.62,
        };
  return showModalBottomSheet<AppFilterSelection<T>>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
      ),
      child: FractionallySizedBox(
        heightFactor: heightFactor,
        child: _AppFilterSheetBody<T>(
          title: title,
          options: options,
          selected: selected,
          searchable: searchable,
          searchHint: searchHint,
          emptyLabel: emptyLabel,
          onSelected: (value) =>
              Navigator.pop(sheetContext, AppFilterSelection(value)),
        ),
      ),
    ),
  );
}

class _AppFilterSheetBody<T> extends StatefulWidget {
  const _AppFilterSheetBody({
    required this.title,
    required this.options,
    required this.selected,
    required this.searchable,
    required this.searchHint,
    required this.emptyLabel,
    required this.onSelected,
  });

  final String title;
  final List<AppFilterOption<T>> options;
  final T selected;
  final bool searchable;
  final String? searchHint;
  final String emptyLabel;
  final ValueChanged<T> onSelected;

  @override
  State<_AppFilterSheetBody<T>> createState() => _AppFilterSheetBodyState<T>();
}

class _AppFilterSheetBodyState<T> extends State<_AppFilterSheetBody<T>> {
  final _search = TextEditingController();
  var _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = widget.options
        .where(
          (option) =>
              _query.isEmpty ||
              option.label.toLowerCase().contains(_query.toLowerCase()) ||
              (option.description ?? '').toLowerCase().contains(
                _query.toLowerCase(),
              ),
        )
        .toList(growable: false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppBottomSheetHeader(title: widget.title),
        if (widget.searchable)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: TextField(
              key: const ValueKey('app-filter-search'),
              controller: _search,
              style: AppTextStyles.searchText,
              autofocus: false,
              decoration: InputDecoration(
                hintText: widget.searchHint,
                hintStyle: AppTextStyles.searchHint,
              ),
              onChanged: (value) => setState(() => _query = value.trim()),
            ),
          ),
        const SizedBox(height: AppSpacing.sm),
        Expanded(
          child: filtered.isEmpty
              ? AppEmptyState(icon: Icons.search_off, title: widget.emptyLabel)
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    0,
                    AppSpacing.md,
                    AppSpacing.xl,
                  ),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 2),
                  itemBuilder: (context, index) {
                    final option = filtered[index];
                    final selected = option.value == widget.selected;
                    final color = option.color ?? AppColors.primary;
                    return Material(
                      color: selected
                          ? AppColors.primarySoft
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        key: ValueKey('app-filter-option-$index'),
                        enabled: option.enabled,
                        selected: selected,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        leading: option.icon == null
                            ? null
                            : Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.sm,
                                  ),
                                ),
                                child: Icon(
                                  option.icon,
                                  color: color,
                                  size: 20,
                                ),
                              ),
                        title: Text(
                          option.label,
                          style: TextStyle(
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                        subtitle: option.description?.isNotEmpty == true
                            ? Text(option.description!)
                            : null,
                        trailing: selected
                            ? const Icon(
                                Icons.check_circle,
                                color: AppColors.primary,
                              )
                            : null,
                        onTap: option.enabled
                            ? () => widget.onSelected(option.value)
                            : null,
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
