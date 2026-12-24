import 'package:flutter/material.dart';
import 'package:partner/core/design/app_colors.dart';
import 'package:partner/core/design/app_metrics.dart';

class AppProcessSteps extends StatelessWidget {
  const AppProcessSteps({
    super.key,
    required this.labels,
    required this.currentIndex,
  });

  final List<String> labels;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var index = 0; index < labels.length; index++) ...[
          if (index > 0)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 13),
                child: Container(
                  height: 2,
                  color: index <= currentIndex
                      ? AppColors.primary
                      : AppColors.divider,
                ),
              ),
            ),
          SizedBox(
            width: 82,
            child: Column(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: index <= currentIndex
                        ? AppColors.primary
                        : AppColors.surfaceMuted,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: index <= currentIndex
                          ? AppColors.primary
                          : AppColors.divider,
                    ),
                  ),
                  child: Center(
                    child: index < currentIndex
                        ? const Icon(Icons.check, size: 16, color: Colors.white)
                        : Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: index == currentIndex
                                  ? Colors.white
                                  : AppColors.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  labels[index],
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: index == currentIndex
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                    fontSize: 11,
                    fontWeight: index == currentIndex
                        ? FontWeight.w700
                        : FontWeight.w500,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
