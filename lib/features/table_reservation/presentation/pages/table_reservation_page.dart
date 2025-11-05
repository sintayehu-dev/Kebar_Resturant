import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'dart:developer' as developer;

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/presentation/widgets/responsive_layout.dart';
import '../../../../core/presentation/animations/modal_animations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../application/bloc/table_bloc.dart';
import '../../domain/entities/reservation.dart';
import '../../domain/entities/table.dart' as table_entity;
import '../../domain/entities/tables/table_api_models.dart' show TableEntity;
import '../widgets/reservation_bottom_sheet.dart';
import '../widgets/table_card.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/features/table_reservation/domain/repositories/table_repository.dart';
import '../../../../core/utils/app_helpers.dart';

class TableReservationPage extends StatefulWidget {
  const TableReservationPage({super.key});

  @override
  State<TableReservationPage> createState() => _TableReservationPageState();
}

class _TableReservationPageState extends State<TableReservationPage> {
  DateTime _selectedDate = DateTime.now();
  List<table_entity.Table> _filteredTables = [];
  final Set<String> _availableTableIds = <String>{};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      developer.log('TableReservationPage: dispatching fetchTables() and loading available IDs', name: 'TableUI');
      context.read<TableBloc>().add(const TableEvent.fetchTables());
      _refreshAvailableTableIds();
    });
  }

  void _filterTables() {
    final state = context.read<TableBloc>().state;
    final all = TableMapping(this)._mapApiToUiTables(state.tables);
    
    print('🔍 FILTERING: showing all tables');
    print('🔍 All tables: ${all.length}');
    print('🔍 Table numbers: ${all.map((t) => t.number).toList()}');
    
    setState(() {
      _filteredTables = all;
    });
  }

  Future<void> _refreshAvailableTableIds() async {
    try {
      final repo = getIt<TableRepository>();
      final limit = context.read<TableBloc>().state.pageSize;
      final result = await repo.getAvailableTables(page: 1, limit: limit);
      await result.fold(
        (failure) async {
          developer.log('Failed to load available tables: $failure', name: 'TableUI');
        },
        (tables) async {
          setState(() {
            _availableTableIds
              ..clear()
              ..addAll(tables.map((e) => e.tableId).where((id) => id.isNotEmpty));
          });
          developer.log('Loaded available table IDs: ${_availableTableIds.length}', name: 'TableUI');
          _filterTables();
        },
      );
    } catch (e) {
      developer.log('Exception loading available tables: $e', name: 'TableUI');
    }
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
      body: BlocConsumer<TableBloc, TableState>(
        listener: (context, state) {
          if (state.hasError && state.errorMessage.isNotEmpty) {
            AppHelpers.showErrorFlash(context, state.errorMessage);
          }
          // Update filtered tables when state changes
          _filterTables();
        },
        builder: (context, state) {
          developer.log(
            'Builder state -> isLoading:${state.isLoading}, isLoadingMore:${state.isLoadingMore}, hasError:${state.hasError}, tables:${state.tables.length}, page:${state.currentPage}, pageSize:${state.pageSize}',
            name: 'TableUI',
          );

          if (state.isLoading && _filteredTables.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            child: Column(
        children: [
          _buildFiltersSection(theme),
                _buildTablesGrid(theme),
              ],
            ),
          );
        },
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
                  Expanded(flex: 3, child: _buildDateSelector(theme)),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  _buildDateSelector(theme),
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


  Widget _buildTablesGrid(ThemeData theme) {
    if (_filteredTables.isEmpty) return _buildEmptyState(theme);

    return Column(
      children: [
        Padding(
          padding: AppSpacing.horizontalMd,
          child: Row(
            children: [
              Text(
                'Available Tables',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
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
        _buildLegend(theme),
        SizedBox(height: AppSpacing.md),
        ResponsiveContainer(
            child: ResponsiveGrid(
              mobileColumns: 2,
              tabletColumns: 3,
              desktopColumns: 4,
              largeDesktopColumns: 5,
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              childAspectRatio: 0.85,
              padding: AppSpacing.horizontalMd,
            children: _filteredTables.map((t) {
                return TableCard(
                table: t,
                onTap: t.status == table_entity.TableStatus.available ? () => _showReservationBottomSheet(t) : null,
                );
              }).toList(),
            ),
          ),
        SizedBox(height: AppSpacing.xl), // Add bottom padding for better scrolling
      ],
    );
  }

  Widget _buildLegend(ThemeData theme) {
    return Padding(
      padding: AppSpacing.horizontalMd,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildLegendItem(theme, AppColors.successGreen, 'Available', HugeIcons.strokeRoundedCheckmarkCircle02),
          _buildLegendItem(theme, AppColors.errorRed, 'Occupied', HugeIcons.strokeRoundedUserMultiple),
          _buildLegendItem(theme, AppColors.warningOrange, 'Reserved', HugeIcons.strokeRoundedClock01),
        ],
      ),
    );
  }

  Widget _buildLegendItem(ThemeData theme, Color color, String label, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: AppRadius.circular),
          child: Icon(icon, color: color, size: 16.sp),
        ),
        SizedBox(width: AppSpacing.xs),
        Text(label, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.7))),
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
              decoration: BoxDecoration(color: AppColors.primaryOrange.withValues(alpha: 0.1), borderRadius: AppRadius.circular),
              child: Icon(HugeIcons.strokeRoundedRestaurant01, size: 64.sp, color: AppColors.primaryOrange),
            ),
            SizedBox(height: AppSpacing.lg),
            Text('No Tables Available', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
            SizedBox(height: AppSpacing.sm),
            Text(
              'No tables match your current filters.\nTry adjusting the party size or selecting a different date.',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.7)),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.lg),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  _selectedDate = DateTime.now();
                });
                _filterTables();
              },
              icon: Icon(HugeIcons.strokeRoundedRefresh, size: 20.sp),
              label: const Text('Reset Filters'),
              style: TextButton.styleFrom(foregroundColor: AppColors.primaryOrange),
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
            colorScheme: Theme.of(context).colorScheme.copyWith(primary: AppColors.primaryOrange),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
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
    setState(() {
      final idx = _filteredTables.indexWhere((t) => t.number == reservation.tableNumber);
      if (idx != -1) {
        _filteredTables[idx] = _filteredTables[idx].copyWith(
          status: table_entity.TableStatus.reserved,
          reservedBy: reservation.customerName,
          reservedUntil: DateTime(
            reservation.date.year,
            reservation.date.month,
            reservation.date.day,
            reservation.time.hour,
            reservation.time.minute,
          ).add(const Duration(hours: 2)),
        );
      }
    });
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final selectedDay = DateTime(date.year, date.month, date.day);
    if (selectedDay == today) return 'Today, ${_formatDateString(date)}';
    if (selectedDay == tomorrow) return 'Tomorrow, ${_formatDateString(date)}';
      return _formatDateString(date);
  }

  String _formatDateString(DateTime date) {
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

extension TableMapping on _TableReservationPageState {
  List<table_entity.Table> _mapApiToUiTables(List<TableEntity> apiTables) {
    print('🗺️ MAPPING ${apiTables.length} API tables to UI tables');
    print('🗺️ Available table IDs: $_availableTableIds');
    
    developer.log('Mapping ${apiTables.length} API tables to UI tables', name: 'TableMapping');
    developer.log('Available table IDs: $_availableTableIds', name: 'TableMapping');
    
    return apiTables.map((t) {
      final nameNumber = _parseNumberFromName(t.tableName);
      final idNumber = _parseNumberFromTableId(t.tableId);
      final number = nameNumber ?? idNumber ?? 1;
      final id = t.tableId;
      final isAvailable = id.isNotEmpty && _availableTableIds.contains(id);
      
      print('🗺️ Table: id=${t.id}, tableId=$id, tableName="${t.tableName}"');
      print('🗺️   -> nameNumber=$nameNumber, idNumber=$idNumber, finalNumber=$number');
      print('🗺️   -> isAvailable=$isAvailable, status=${isAvailable ? "available" : "occupied"}');
      
      developer.log('Table: id=${t.id}, tableId=$id, tableName="${t.tableName}"', name: 'TableMapping');
      developer.log('  -> nameNumber=$nameNumber, idNumber=$idNumber, finalNumber=$number', name: 'TableMapping');
      developer.log('  -> isAvailable=$isAvailable, status=${isAvailable ? "available" : "occupied"}', name: 'TableMapping');
      
      return table_entity.Table(
        number: number,
        capacity: _getCapacityFromTableName(t.tableName),
        status: isAvailable ? table_entity.TableStatus.available : table_entity.TableStatus.occupied,
      );
    }).toList();
  }

  int? _parseNumberFromName(String? name) {
    if (name == null) return null;
    final m = RegExp(r'(\d+)').firstMatch(name);
    return m != null ? int.tryParse(m.group(1)!) : null;
  }

  int? _parseNumberFromTableId(String? tableId) {
    if (tableId == null) return null;
    final m = RegExp(r'table-(\d+)').firstMatch(tableId);
    return m != null ? int.tryParse(m.group(1)!) : null;
  }

  int _getCapacityFromTableName(String? name) {
    // Default capacity based on table number or name
    if (name == null) return 4;
    
    // Try to extract capacity from table name if it contains capacity info
    final capacityMatch = RegExp(r'(\d+)\s*(?:seats?|people|guests?)', caseSensitive: false).firstMatch(name);
    if (capacityMatch != null) {
      final capacity = int.tryParse(capacityMatch.group(1)!) ?? 4;
      developer.log('Extracted capacity from name "$name": $capacity', name: 'TableCapacity');
      return capacity;
    }
    
    // Default capacity based on table number
    final number = _parseNumberFromName(name);
    if (number != null) {
      // Simple logic: smaller table numbers get smaller capacity
      int capacity;
      if (number <= 2) capacity = 2;
      else if (number <= 4) capacity = 4;
      else if (number <= 6) capacity = 6;
      else capacity = 8;
      
      developer.log('Assigned capacity for table $number: $capacity', name: 'TableCapacity');
      return capacity;
    }
    
    developer.log('Using default capacity 4 for name "$name"', name: 'TableCapacity');
    return 4; // Default fallback
  }
}