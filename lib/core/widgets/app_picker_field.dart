import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';
import 'package:partner/core/widgets/app_form_field.dart';

class AppPickerField extends StatelessWidget {
  const AppPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.hint,
    required this.onTap,
    this.icon,
    this.enabled = true,
    this.required = false,
    this.onClear,
    this.helperText,
    this.clearTooltip,
  });

  final String label;
  final String? value;
  final String hint;
  final VoidCallback onTap;
  final IconData? icon;
  final bool enabled;
  final bool required;
  final VoidCallback? onClear;
  final String? helperText;
  final String? clearTooltip;

  @override
  Widget build(BuildContext context) {
    final hasValue = value?.trim().isNotEmpty == true;
    return AppFormField(
      label: label,
      required: required,
      helperText: helperText,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: InputDecorator(
          decoration: InputDecoration(
            enabled: enabled,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 14,
            ),
            prefixIcon: icon == null ? null : Icon(icon),
            suffixIcon: onClear != null
                ? IconButton(
                    tooltip: clearTooltip,
                    onPressed: enabled ? onClear : null,
                    icon: const Icon(Icons.close, size: 18),
                  )
                : Icon(enabled ? Icons.chevron_right : Icons.lock_outline),
          ),
          child: Text(
            hasValue ? value! : hint,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: hasValue ? AppColors.textPrimary : AppColors.textSecondary,
              fontWeight: hasValue ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
