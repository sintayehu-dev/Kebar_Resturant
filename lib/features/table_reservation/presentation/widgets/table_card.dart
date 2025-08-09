import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/accessibility_utils.dart';
import '../../domain/entities/table.dart' as table_entity;

class TableCard extends StatelessWidget {
  const TableCard({
    super.key,
    required this.table,
    this.onTap,
  });

  final table_entity.Table table;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusColor = _getStatusColor(table.status);
    final statusIcon = _getStatusIcon(table.status);
    final isInteractive =
        table.status == table_entity.TableStatus.available && onTap != null;

    // Create comprehensive semantic label
    final semanticLabel = AccessibilityUtils.createSemanticLabel(
      label: 'Table ${table.number}',
      value: '${table.capacity} seats, ${_getStatusText(table.status)}',
      hint: isInteractive ? 'Double tap to make a reservation' : null,
      isEnabled: isInteractive,
    );

    return AccessibilityUtils.ensureTouchTargetSize(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isInteractive ? onTap : null,
          borderRadius: AppRadius.card,
          child: Semantics(
            label: semanticLabel,
            button: isInteractive,
            enabled: isInteractive,
            onTap: isInteractive ? onTap : null,
            child: Container(
              padding: AppSpacing.paddingMd,
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: AppRadius.card,
                border: Border.all(
                  color: statusColor.withValues(alpha: 0.3),
                  width: 2.w,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8.r,
                    offset: Offset(0, 2.h),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Status indicator with icon
                  Semantics(
                    label: '${_getStatusText(table.status)} status',
                    child: Container(
                      padding: EdgeInsets.all(AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius: AppRadius.circular,
                      ),
                      child: Icon(
                        statusIcon,
                        color: statusColor,
                        size: 24.sp,
                        semanticLabel:
                            '${_getStatusText(table.status)} indicator',
                      ),
                    ),
                  ),

                  SizedBox(height: AppSpacing.sm),

                  // Table number
                  AccessibilityUtils.createAccessibleText(
                    text: 'Table ${table.number}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface,
                    ),
                    textAlign: TextAlign.center,
                    semanticLabel: 'Table number ${table.number}',
                  ),

                  SizedBox(height: AppSpacing.xs),

                  // Capacity
                  Semantics(
                    label: 'Capacity ${table.capacity} seats',
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          HugeIcons.strokeRoundedUser,
                          size: 16.sp,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                          semanticLabel: 'Capacity',
                        ),
                        SizedBox(width: AppSpacing.xs),
                        Text(
                          '${table.capacity} seats',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSpacing.sm),

                  // Status badge
                  Semantics(
                    label: 'Status: ${_getStatusText(table.status)}',
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: AppRadius.badge,
                      ),
                      child: Text(
                        _getStatusText(table.status),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  // Reserved until info (if applicable)
                  if (table.status == table_entity.TableStatus.reserved &&
                      table.reservedUntil != null) ...[
                    SizedBox(height: AppSpacing.xs),
                    AccessibilityUtils.createAccessibleText(
                      text: 'Until ${_formatTime(table.reservedUntil!)}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                      textAlign: TextAlign.center,
                      semanticLabel:
                          'Reserved until ${_formatTime(table.reservedUntil!)}',
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(table_entity.TableStatus status) {
    switch (status) {
      case table_entity.TableStatus.available:
        return AppColors.successGreen;
      case table_entity.TableStatus.occupied:
        return AppColors.errorRed;
      case table_entity.TableStatus.reserved:
        return AppColors.warningOrange;
    }
  }

  IconData _getStatusIcon(table_entity.TableStatus status) {
    switch (status) {
      case table_entity.TableStatus.available:
        return HugeIcons.strokeRoundedCheckmarkCircle02;
      case table_entity.TableStatus.occupied:
        return HugeIcons.strokeRoundedUserMultiple;
      case table_entity.TableStatus.reserved:
        return HugeIcons.strokeRoundedClock01;
    }
  }

  String _getStatusText(table_entity.TableStatus status) {
    switch (status) {
      case table_entity.TableStatus.available:
        return 'Available';
      case table_entity.TableStatus.occupied:
        return 'Occupied';
      case table_entity.TableStatus.reserved:
        return 'Reserved';
    }
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }
}
