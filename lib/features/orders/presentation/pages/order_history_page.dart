import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../application/bloc/user_orders_bloc.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import '../../domain/entities/order.dart';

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
    context.read<UserOrdersBloc>().add(const UserOrdersEvent.refreshRequested());
  }

  void _onOrderTap(UserOrder order) {}

  void _onReorderOrder(UserOrder order) {}

  void _onCancelOrder(UserOrder order) {}

  void _onContactRestaurant(UserOrder order) {}

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UserOrdersBloc>(
      create: (_) => getIt<UserOrdersBloc>()
        ..add(const UserOrdersEvent.fetchRequested(page: 1, limit: 5)),
      child: Scaffold(
        backgroundColor: AppColors.lightGray,
        appBar: AppBar(
          title: const Text('Order History'),
          backgroundColor: Colors.white,
          foregroundColor: AppColors.darkGray,
          elevation: 0,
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
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filter by Status',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.darkGray,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip('All', null),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Pending', OrderStatus.pending),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Preparing', OrderStatus.preparing),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Ready', OrderStatus.ready),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Completed', OrderStatus.delivered),
                SizedBox(width: AppSpacing.sm),
                _buildFilterChip('Cancelled', OrderStatus.cancelled),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, OrderStatus? status) {
    final isSelected = _selectedStatus == status;

    return FilterChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
          color: isSelected ? Colors.white : AppColors.darkGray,
        ),
      ),
      selected: isSelected,
      onSelected: (_) => _filterOrders(status),
      backgroundColor: Colors.white,
      selectedColor: AppColors.primaryOrange,
      checkmarkColor: Colors.white,
      side: BorderSide(
        color: isSelected ? AppColors.primaryOrange : AppColors.lightGray,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.chip,
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            color: AppColors.primaryOrange,
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            'Loading orders...',
            style: TextStyle(
              fontSize: 16.sp,
              color: AppColors.mediumGray,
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
            Icon(
              HugeIcons.strokeRoundedShoppingBag01,
              size: 80.sp,
              color: AppColors.lightGray,
            ),
            SizedBox(height: AppSpacing.lg),
            Text(
              _selectedStatus == null
                  ? 'No Orders Yet'
                  : 'No ${_selectedStatus!.displayName} Orders',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.mediumGray,
              ),
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              _selectedStatus == null
                  ? 'Start exploring our delicious menu and place your first order!'
                  : 'You don\'t have any ${_selectedStatus!.displayName.toLowerCase()} orders.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.mediumGray,
              ),
            ),
            if (_selectedStatus == null) ...[
              SizedBox(height: AppSpacing.xl),
              ElevatedButton.icon(
                onPressed: () {
                  // TODO: Navigate to menu page
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Navigate to menu...'),
                      backgroundColor: AppColors.primaryOrange,
                    ),
                  );
                },
                icon: Icon(
                  HugeIcons.strokeRoundedRestaurant01,
                  size: 20.sp,
                ),
                label: Text(
                  'Browse Menu',
                  style: TextStyle(fontSize: 16.sp),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOrange,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                    vertical: AppSpacing.md,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.button,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersList(BuildContext context, UserOrdersState state, List<UserOrder> filtered) {
    return RefreshIndicator(
      onRefresh: () => _onRefresh(context),
      color: AppColors.primaryOrange,
      child: ListView.builder(
        padding: EdgeInsets.only(
          top: AppSpacing.sm,
          bottom: AppSpacing.xl,
        ),
        controller: _scrollController,
        itemCount: _buildGroupedOrders(filtered).length + (state.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= _buildGroupedOrders(filtered).length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator(color: AppColors.primaryOrange)),
            );
          }
          final group = _buildGroupedOrders(filtered)[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDateHeader(group['date'] as String),
              ...(group['orders'] as List<UserOrder>)
                  .map<Widget>((UserOrder order) => _UserOrderTile(order: order, onTap: _onOrderTap)),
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
      list.sort((a, b) => (b.orderDate ?? DateTime(1970)).compareTo(a.orderDate ?? DateTime(1970)));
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
        .where((o) => _statusFromString(o.orderStatus).name == _selectedStatus!.name)
        .toList();
  }

  void _onScroll() {
    final bloc = context.read<UserOrdersBloc>();
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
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
    final dateText = DateFormat('MMM dd, yyyy – hh:mm a').format((order.orderDate ?? DateTime.now()).toLocal());

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
      child: InkWell(
        borderRadius: AppRadius.card,
        onTap: () => onTap(order),
        child: Card(
          elevation: 1.5,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    HugeIcons.strokeRoundedShoppingBag01,
                    color: AppColors.primaryOrange,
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
                              '#${order.orderId}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.darkGray,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: _statusColor(status).withOpacity(0.12),
                              borderRadius: AppRadius.chip,
                            ),
                            child: Text(
                              status.displayName,
                              style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                                color: _statusColor(status),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.xs),
                      Row(
                        children: [
                          Icon(HugeIcons.strokeRoundedCalendar01, size: 16.sp, color: AppColors.mediumGray),
                          SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              dateText,
                              style: TextStyle(fontSize: 12.sp, color: AppColors.mediumGray),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(HugeIcons.strokeRoundedRestaurant01, size: 16.sp, color: AppColors.mediumGray),
                          SizedBox(width: 6),
                          Text(
                            order.tableId != null ? (order.tableId!) : 'No table',
                            style: TextStyle(fontSize: 12.sp, color: AppColors.mediumGray),
                          ),
                          const Spacer(),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.darkGray.withOpacity(0.04),
                              borderRadius: AppRadius.chip,
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.receipt_long, size: 16.sp, color: AppColors.darkGray),    
                                SizedBox(width: 6),
                                Text(
                                  order.orderTotal.toStringAsFixed(2),
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.darkGray,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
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
      return OrderStatus.delivered;
    case 'completed':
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
