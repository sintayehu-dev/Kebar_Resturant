import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/presentation/widgets/responsive_layout.dart';
import '../../../../core/presentation/animations/modal_animations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/reservation.dart';
import '../../domain/entities/table.dart' as table_entity;
import '../widgets/reservation_bottom_sheet.dart';
import '../widgets/table_card.dart';

class TableReservationPage extends StatefulWidget {
  const TableReservationPage({super.key});

  @override
  State<TableReservationPage> createState() => _TableReservationPageState();
}

class _TableReservationPageState extends State<TableReservationPage> {
  DateTime _selectedDate = DateTime.now();
  int _selectedPartySize = 2;
  List<table_entity.Table> _filteredTables = [];

  // Mock table data
  final List<table_entity.Table> _allTables = [
    table_entity.Table(
      number: 1,
      capacity: 2,
      status: table_entity.TableStatus.available,
    ),
    table_entity.Table(
      number: 2,
      capacity: 4,
      status: table_entity.TableStatus.available,
    ),
    table_entity.Table(
      number: 3,
      capacity: 2,
      status: table_entity.TableStatus.occupied,
      reservedBy: 'John Doe',
      reservedUntil: DateTime.now().add(const Duration(hours: 2)),
    ),
    table_entity.Table(
      number: 4,
      capacity: 6,
      status: table_entity.TableStatus.available,
    ),
    table_entity.Table(
      number: 5,
      capacity: 4,
      status: table_entity.TableStatus.reserved,
      reservedBy: 'Jane Smith',
      reservedUntil: DateTime.now().add(const Duration(hours: 1)),
    ),
    table_entity.Table(
      number: 6,
      capacity: 8,
      status: table_entity.TableStatus.available,
    ),
    table_entity.Table(
      number: 7,
      capacity: 2,
      status: table_entity.TableStatus.available,
    ),
    table_entity.Table(
      number: 8,
      capacity: 4,
      status: table_entity.TableStatus.occupied,
      reservedBy: 'Mike Johnson',
      reservedUntil: DateTime.now().add(const Duration(minutes: 45)),
    ),
    table_entity.Table(
      number: 9,
      capacity: 6,
      status: table_entity.TableStatus.available,
    ),
    table_entity.Table(
      number: 10,
      capacity: 10,
      status: table_entity.TableStatus.available,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _filterTables();
  }

  void _filterTables() {
    setState(() {
      _filteredTables = _allTables.where((table) {
        // Filter by party size (table capacity should accommodate party size)
        return table.capacity >= _selectedPartySize;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Table Reservation',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(
            HugeIcons.strokeRoundedArrowLeft01,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ),
      body: Column(
        children: [
          // Filters section
          _buildFiltersSection(theme),

          // Tables grid
          Expanded(
            child: _buildTablesGrid(theme),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersSection(ThemeData theme) {
    return ResponsiveContainer(
      child: Container(
        margin: AppSpacing.paddingMd,
        padding: AppSpacing.paddingMd,
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: AppRadius.card,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8.r,
              offset: Offset(0, 2.h),
            ),
          ],
        ),
        child: AppBreakpoints.isDesktop(context)
            ? Row(
                children: [
                  // Section title
                  Expanded(
                    flex: 2,
                    child: Row(
                      children: [
                        Icon(
                          HugeIcons.strokeRoundedFilter,
                          color: AppColors.primaryOrange,
                          size: 20.sp,
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Text(
                          'Filter Tables',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: AppSpacing.lg),
                  // Date selector
                  Expanded(
                    flex: 3,
                    child: _buildDateSelector(theme),
                  ),
                  SizedBox(width: AppSpacing.lg),
                  // Party size selector
                  Expanded(
                    flex: 3,
                    child: _buildPartySizeSelector(theme),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Section title
                  Row(
                    children: [
                      Icon(
                        HugeIcons.strokeRoundedFilter,
                        color: AppColors.primaryOrange,
                        size: 20.sp,
                      ),
                      SizedBox(width: AppSpacing.sm),
                      Text(
                        'Filter Tables',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppSpacing.md),

                  // Date selector
                  _buildDateSelector(theme),

                  SizedBox(height: AppSpacing.md),

                  // Party size selector
                  _buildPartySizeSelector(theme),
                ],
              ),
      ),
    );
  }

  Widget _buildDateSelector(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Reservation Date',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        GestureDetector(
          onTap: () => _selectDate(context),
          child: Container(
            padding: AppSpacing.paddingMd,
            decoration: BoxDecoration(
              color: AppColors.surfaceColor,
              borderRadius: AppRadius.textField,
              border: Border.all(
                color: theme.colorScheme.outline.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  HugeIcons.strokeRoundedCalendar03,
                  color: AppColors.primaryOrange,
                  size: 20.sp,
                ),
                SizedBox(width: AppSpacing.sm),
                Text(
                  _formatDate(_selectedDate),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                Icon(
                  HugeIcons.strokeRoundedArrowDown01,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  size: 16.sp,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPartySizeSelector(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Party Size',
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        Container(
          padding: AppSpacing.paddingMd,
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: AppRadius.textField,
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            children: [
              Icon(
                HugeIcons.strokeRoundedUserMultiple,
                color: AppColors.primaryOrange,
                size: 20.sp,
              ),
              SizedBox(width: AppSpacing.sm),
              Text(
                'Number of guests:',
                style: theme.textTheme.bodyMedium,
              ),
              const Spacer(),
              Row(
                children: [
                  IconButton(
                    onPressed: _selectedPartySize > 1
                        ? () {
                            setState(() {
                              _selectedPartySize--;
                            });
                            _filterTables();
                          }
                        : null,
                    icon: Icon(
                      HugeIcons.strokeRoundedRemove01,
                      size: 20.sp,
                    ),
                  ),
                  Container(
                    width: 40.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: AppColors.primaryOrange.withValues(alpha: 0.1),
                      borderRadius: AppRadius.circular,
                    ),
                    child: Center(
                      child: Text(
                        '$_selectedPartySize',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _selectedPartySize < 10
                        ? () {
                            setState(() {
                              _selectedPartySize++;
                            });
                            _filterTables();
                          }
                        : null,
                    icon: Icon(
                      HugeIcons.strokeRoundedAdd01,
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTablesGrid(ThemeData theme) {
    if (_filteredTables.isEmpty) {
      return _buildEmptyState(theme);
    }

    return Column(
      children: [
        // Results header
        Padding(
          padding: AppSpacing.horizontalMd,
          child: Row(
            children: [
              Text(
                'Available Tables',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange.withValues(alpha: 0.1),
                  borderRadius: AppRadius.badge,
                ),
                child: Text(
                  '${_filteredTables.length} tables',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: AppColors.primaryOrange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: AppSpacing.md),

        // Legend
        _buildLegend(theme),

        SizedBox(height: AppSpacing.md),

        // Tables grid
        Expanded(
          child: ResponsiveContainer(
            child: ResponsiveGrid(
              mobileColumns: 2,
              tabletColumns: 3,
              desktopColumns: 4,
              largeDesktopColumns: 5,
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              childAspectRatio: 0.85,
              padding: AppSpacing.horizontalMd,
              children: _filteredTables.map((table) {
                return TableCard(
                  table: table,
                  onTap: table.status == table_entity.TableStatus.available
                      ? () => _showReservationBottomSheet(table)
                      : null,
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLegend(ThemeData theme) {
    return Padding(
      padding: AppSpacing.horizontalMd,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildLegendItem(
            theme,
            AppColors.successGreen,
            'Available',
            HugeIcons.strokeRoundedCheckmarkCircle02,
          ),
          _buildLegendItem(
            theme,
            AppColors.errorRed,
            'Occupied',
            HugeIcons.strokeRoundedUserMultiple,
          ),
          _buildLegendItem(
            theme,
            AppColors.warningOrange,
            'Reserved',
            HugeIcons.strokeRoundedClock01,
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(
    ThemeData theme,
    Color color,
    String label,
    IconData icon,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: AppRadius.circular,
          ),
          child: Icon(
            icon,
            color: color,
            size: 16.sp,
          ),
        ),
        SizedBox(width: AppSpacing.xs),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Padding(
        padding: AppSpacing.paddingXl,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: AppSpacing.paddingXl,
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withValues(alpha: 0.1),
                borderRadius: AppRadius.circular,
              ),
              child: Icon(
                HugeIcons.strokeRoundedRestaurant01,
                size: 64.sp,
                color: AppColors.primaryOrange,
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            Text(
              'No Tables Available',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              'No tables match your current filters.\nTry adjusting the party size or selecting a different date.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.lg),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  _selectedPartySize = 2;
                  _selectedDate = DateTime.now();
                });
                _filterTables();
              },
              icon: Icon(
                HugeIcons.strokeRoundedRefresh,
                size: 20.sp,
              ),
              label: const Text('Reset Filters'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primaryOrange,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppColors.primaryOrange,
                ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      _filterTables();
    }
  }

  void _showReservationBottomSheet(table_entity.Table table) {
    context.showSmoothBottomSheet(
      AnimatedBottomSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        backgroundColor: Colors.transparent,
        child: ReservationBottomSheet(
          table: table,
          onReservationConfirmed: _onReservationConfirmed,
        ),
      ),
    );
  }

  void _onReservationConfirmed(Reservation reservation) {
    // Update table status to reserved
    setState(() {
      final tableIndex = _allTables.indexWhere(
        (table) => table.number == reservation.tableNumber,
      );
      if (tableIndex != -1) {
        _allTables[tableIndex] = _allTables[tableIndex].copyWith(
          status: table_entity.TableStatus.reserved,
          reservedBy: reservation.customerName,
          reservedUntil: DateTime(
            reservation.date.year,
            reservation.date.month,
            reservation.date.day,
            reservation.time.hour,
            reservation.time.minute,
          ).add(const Duration(hours: 2)), // Assume 2-hour reservation
        );
      }
    });
    _filterTables();
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final selectedDay = DateTime(date.year, date.month, date.day);

    if (selectedDay == today) {
      return 'Today, ${_formatDateString(date)}';
    } else if (selectedDay == tomorrow) {
      return 'Tomorrow, ${_formatDateString(date)}';
    } else {
      return _formatDateString(date);
    }
  }

  String _formatDateString(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
