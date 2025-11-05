import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/app_helpers.dart';

import '../../../../core/constants/app_spacing.dart';
// Removed unused: '../../../../core/constants/app_radius.dart'
import '../../../../core/theme/app_colors.dart';
import '../../application/bloc/user_orders_bloc.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import '../../domain/entities/order.dart';
import 'user_order_detail_page.dart';

/// OrderHistoryPage displaying chronological order list with filtering
class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  final ScrollController _scrollController = ScrollController();
  OrderStatus? _selectedStatus;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _filterOrders(OrderStatus? status) {
    setState(() {
      _selectedStatus = status;
    });
  }

  Future<void> _onRefresh(BuildContext context) async {
    context
        .read<UserOrdersBloc>()
        .add(const UserOrdersEvent.refreshRequested());
  }

  void _onOrderTap(UserOrder order) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => UserOrderDetailPage(orderId: order.orderId),
      ),
    );
  }

  // Unused handlers removed to satisfy lints

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UserOrdersBloc>(
      create: (_) => getIt<UserOrdersBloc>()
        ..add(const UserOrdersEvent.fetchRequested(page: 1, limit: 5)),
      child: Scaffold(
        backgroundColor: AppColors.lightGray,
        appBar: AppBar(
          title: Text(
            'Order History',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.darkGray,
            ),
          ),
          backgroundColor: Colors.white,
          foregroundColor: AppColors.darkGray,
          elevation: 0,
          centerTitle: true,
          leading: Container(
            margin: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppColors.lightGray.withOpacity(0.5),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(
                HugeIcons.strokeRoundedArrowLeft01,
                color: AppColors.darkGray,
                size: 20.sp,
              ),
            ),
          ),
          actions: [
            Container(
              margin: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: IconButton(
                onPressed: () {
                  // TODO: Add search functionality
                },
                icon: Icon(
                  HugeIcons.strokeRoundedSearch01,
                  color: AppColors.primaryOrange,
                  size: 20.sp,
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            _buildFilterChips(),
            Expanded(
              child: BlocBuilder<UserOrdersBloc, UserOrdersState>(
                builder: (context, state) {
                  if (state.isLoading && state.orders.isEmpty) {
                    return _buildLoadingState();
                  }
                  final filtered = _applyFilter(state.orders);
                  if (filtered.isEmpty) {
                    return _buildEmptyState();
                  }
                  return _buildOrdersList(context, state, filtered);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                HugeIcons.strokeRoundedFilter,
                size: 18.sp,
                color: AppColors.primaryOrange,
              ),
              SizedBox(width: AppSpacing.xs),
              Text(
                'Filter by Status',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkGray,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.md),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('All', null, HugeIcons.strokeRoundedMenu01),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Pending', OrderStatus.pending,
                    HugeIcons.strokeRoundedClock01),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Preparing', OrderStatus.preparing,
                    HugeIcons.strokeRoundedChefHat),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Ready', OrderStatus.ready,
                    HugeIcons.strokeRoundedCheckmarkBadge01),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Completed', OrderStatus.delivered,
                    HugeIcons.strokeRoundedDeliveryTruck01),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Cancelled', OrderStatus.cancelled,
                    HugeIcons.strokeRoundedCancel01),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, OrderStatus? status, IconData icon) {
    final isSelected = _selectedStatus == status;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: FilterChip(
        avatar: Icon(
          icon,
          size: 16.sp,
          color: isSelected ? Colors.white : AppColors.primaryOrange,
        ),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.darkGray,
          ),
        ),
        selected: isSelected,
        onSelected: (_) => _filterOrders(status),
        backgroundColor: Colors.white,
        selectedColor: AppColors.primaryOrange,
        checkmarkColor: Colors.transparent,
        side: BorderSide(
          color: isSelected
              ? AppColors.primaryOrange
              : AppColors.lightGray.withOpacity(0.5),
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        elevation: isSelected ? 2 : 0,
        shadowColor: AppColors.primaryOrange.withOpacity(0.3),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(32.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 60.w,
                      height: 60.h,
                      child: CircularProgressIndicator(
                        color: AppColors.primaryOrange,
                        strokeWidth: 4,
                        backgroundColor:
                            AppColors.primaryOrange.withOpacity(0.1),
                      ),
                    ),
                    Icon(
                      HugeIcons.strokeRoundedShoppingBag01,
                      color: AppColors.primaryOrange,
                      size: 24.sp,
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.lg),
                Text(
                  'Loading your orders...',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkGray,
                  ),
                ),
                SizedBox(height: AppSpacing.xs),
                Text(
                  'Please wait a moment',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.mediumGray,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: AppSpacing.paddingXl,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(32.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      color: AppColors.primaryOrange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Icon(
                      _selectedStatus == null
                          ? HugeIcons.strokeRoundedShoppingBag01
                          : _getStatusIcon(_selectedStatus!),
                      size: 48.sp,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Text(
                    _selectedStatus == null
                        ? 'No Orders Yet'
                        : 'No ${_selectedStatus!.displayName} Orders',
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkGray,
                    ),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Text(
                    _selectedStatus == null
                        ? 'Start exploring our delicious menu\nand place your first order!'
                        : 'You don\'t have any ${_selectedStatus!.displayName.toLowerCase()} orders at the moment.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.mediumGray,
                      height: 1.4,
                    ),
                  ),
                  if (_selectedStatus == null) ...[
                    SizedBox(height: AppSpacing.xl),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primaryOrange,
                            AppColors.primaryOrange.withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryOrange.withOpacity(0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // TODO: Navigate to menu page
                          AppHelpers.showCheckFlash(context, 'Navigate to menu...');
                        },
                        icon: Icon(
                          HugeIcons.strokeRoundedRestaurant01,
                          size: 20.sp,
                        ),
                        label: Text(
                          'Browse Menu',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.xl,
                            vertical: AppSpacing.md,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersList(
      BuildContext context, UserOrdersState state, List<UserOrder> filtered) {
    return RefreshIndicator(
      onRefresh: () => _onRefresh(context),
      color: AppColors.primaryOrange,
      child: ListView.builder(
        padding: EdgeInsets.only(
          top: AppSpacing.sm,
          bottom: AppSpacing.xl,
        ),
        controller: _scrollController,
        itemCount: _buildGroupedOrders(filtered).length +
            (state.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= _buildGroupedOrders(filtered).length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(
                  child: CircularProgressIndicator(
                      color: AppColors.primaryOrange)),
            );
          }
          final group = _buildGroupedOrders(filtered)[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDateHeader(group['date'] as String),
              ...(group['orders'] as List<UserOrder>).map<Widget>(
                  (UserOrder order) =>
                      _UserOrderTile(order: order, onTap: _onOrderTap)),
              SizedBox(height: AppSpacing.sm),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDateHeader(String date) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Text(
        date,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.darkGray,
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _buildGroupedOrders(List<UserOrder> orders) {
    final Map<String, List<UserOrder>> groupedOrders = {};

    for (final order in orders) {
      final dateKey = _getDateKey(order.orderDate ?? DateTime.now());
      groupedOrders.putIfAbsent(dateKey, () => <UserOrder>[]);
      groupedOrders[dateKey]!.add(order);
    }

    // Sort orders within each group by date (newest first)
    for (final list in groupedOrders.values) {
      list.sort((a, b) => (b.orderDate ?? DateTime(1970))
          .compareTo(a.orderDate ?? DateTime(1970)));
    }

    // Convert to list and sort by date (newest first)
    final sortedGroups = groupedOrders.entries.toList()
      ..sort((a, b) => _compareDateKeys(b.key, a.key));

    return sortedGroups
        .map((entry) => {
              'date': entry.key,
              'orders': entry.value,
            })
        .toList();
  }

  String _getDateKey(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final orderDate = DateTime(date.year, date.month, date.day);

    if (orderDate == today) {
      return 'Today';
    } else if (orderDate == yesterday) {
      return 'Yesterday';
    } else {
      return DateFormat('MMMM dd, yyyy').format(date);
    }
  }

  int _compareDateKeys(String a, String b) {
    if (a == 'Today') return -1;
    if (b == 'Today') return 1;
    if (a == 'Yesterday') return -1;
    if (b == 'Yesterday') return 1;

    try {
      final dateA = DateFormat('MMMM dd, yyyy').parse(a);
      final dateB = DateFormat('MMMM dd, yyyy').parse(b);
      return dateA.compareTo(dateB);
    } catch (e) {
      return a.compareTo(b);
    }
  }

  List<UserOrder> _applyFilter(List<UserOrder> orders) {
    if (_selectedStatus == null) return orders;
    return orders
        .where((o) =>
            _statusFromString(o.orderStatus).name == _selectedStatus!.name)
        .toList();
  }

  void _onScroll() {
    final bloc = context.read<UserOrdersBloc>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      bloc.add(const UserOrdersEvent.loadMoreRequested());
    }
  }
}

class _UserOrderTile extends StatelessWidget {
  const _UserOrderTile({required this.order, required this.onTap});

  final UserOrder order;
  final void Function(UserOrder) onTap;

  @override
  Widget build(BuildContext context) {
    final status = _statusFromString(order.orderStatus);
    final dateText = DateFormat('MMM dd, yyyy – hh:mm a')
        .format((order.orderDate ?? DateTime.now()).toLocal());

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () => onTap(order),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: _statusColor(status).withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              _statusColor(status).withOpacity(0.2),
                              _statusColor(status).withOpacity(0.1),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Icon(
                          _getStatusIcon(status),
                          color: _statusColor(status),
                          size: 24.sp,
                        ),
                      ),
                      SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Order #${order.orderId}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.darkGray,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12.w,
                                    vertical: 6.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        _statusColor(status).withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(20.r),
                                  ),
                                  child: Text(
                                    status.displayName,
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w700,
                                      color: _statusColor(status),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: AppSpacing.xs),
                            Row(
                              children: [
                                Icon(
                                  HugeIcons.strokeRoundedCalendar01,
                                  size: 14.sp,
                                  color: AppColors.mediumGray,
                                ),
                                SizedBox(width: 6.w),
                                Expanded(
                                  child: Text(
                                    dateText,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: AppColors.mediumGray,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.lightGray.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(6.w),
                          decoration: BoxDecoration(
                            color: AppColors.primaryOrange.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Icon(
                            HugeIcons.strokeRoundedChair01,
                            size: 14.sp,
                            color: AppColors.primaryOrange,
                          ),
                        ),
                        SizedBox(width: AppSpacing.sm),
                        Text(
                          order.tableId != null
                              ? 'Table ${order.tableId}'
                              : 'No table',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.mediumGray,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryOrange,
                                AppColors.primaryOrange.withOpacity(0.8),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryOrange.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                HugeIcons.strokeRoundedDollar01,
                                size: 14.sp,
                                color: Colors.white,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                order.orderTotal.toStringAsFixed(2),
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

OrderStatus _statusFromString(String? status) {
  switch ((status ?? '').toLowerCase()) {
    case 'pending':
      return OrderStatus.pending;
    case 'confirmed':
      return OrderStatus.confirmed;
    case 'preparing':
      return OrderStatus.preparing;
    case 'ready':
      return OrderStatus.ready;
    case 'delivered':
    case 'completed':  // Backend uses 'completed' instead of 'delivered'
      return OrderStatus.delivered;
    case 'invoiced':   // Backend has 'invoiced' status - treat as delivered
      return OrderStatus.delivered;
    case 'cancelled':
    case 'canceled':
      return OrderStatus.cancelled;
    default:
      return OrderStatus.pending;
  }
}

Color _statusColor(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      return AppColors.infoBlue;
    case OrderStatus.confirmed:
      return AppColors.primaryOrange;
    case OrderStatus.preparing:
      return Colors.amber;
    case OrderStatus.ready:
      return AppColors.successGreen;
    case OrderStatus.delivered:
      return AppColors.successGreen;
    case OrderStatus.cancelled:
      return AppColors.errorRed;
  }
}

IconData _getStatusIcon(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      return HugeIcons.strokeRoundedClock01;
    case OrderStatus.confirmed:
      return HugeIcons.strokeRoundedCheckmarkCircle01;
    case OrderStatus.preparing:
      return HugeIcons.strokeRoundedChefHat;
    case OrderStatus.ready:
      return HugeIcons.strokeRoundedCheckmarkBadge01;
    case OrderStatus.delivered:
      return HugeIcons.strokeRoundedDeliveryTruck01;
    case OrderStatus.cancelled:
      return HugeIcons.strokeRoundedCancel01;
  }
}
