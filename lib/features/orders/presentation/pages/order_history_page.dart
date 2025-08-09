import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/order.dart';
import '../../infrastructure/datasources/mock_orders_data_source.dart';
import '../widgets/order_tile.dart';
import 'order_detail_page.dart';

/// OrderHistoryPage displaying chronological order list with filtering
class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  List<Order> _allOrders = [];
  List<Order> _filteredOrders = [];
  OrderStatus? _selectedStatus;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      _allOrders = MockOrdersDataSource.getMockOrders();
      _filteredOrders = _allOrders;
      _isLoading = false;
    });
  }

  void _filterOrders(OrderStatus? status) {
    setState(() {
      _selectedStatus = status;
      if (status == null) {
        _filteredOrders = _allOrders;
      } else {
        _filteredOrders =
            _allOrders.where((order) => order.status == status).toList();
      }
    });
  }

  Future<void> _onRefresh() async {
    await _loadOrders();
  }

  void _onOrderTap(Order order) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => OrderDetailPage(
          order: order,
          onCancel: order.status.canCancel ? () => _onCancelOrder(order) : null,
          onReorder:
              order.status.canReorder ? () => _onReorderOrder(order) : null,
          onContactRestaurant: () => _onContactRestaurant(order),
        ),
      ),
    );
  }

  void _onReorderOrder(Order order) {
    // TODO: Implement reorder functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reordering ${order.orderNumber}...'),
        backgroundColor: AppColors.successGreen,
      ),
    );
  }

  void _onCancelOrder(Order order) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Order'),
        content: Text(
            'Are you sure you want to cancel order #${order.orderNumber}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // TODO: Implement cancel order functionality
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Order #${order.orderNumber} cancelled'),
                  backgroundColor: AppColors.errorRed,
                ),
              );
            },
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  void _onContactRestaurant(Order order) {
    // TODO: Implement contact restaurant functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Calling ${order.restaurantName}...'),
        backgroundColor: AppColors.infoBlue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            child: _isLoading
                ? _buildLoadingState()
                : _filteredOrders.isEmpty
                    ? _buildEmptyState()
                    : _buildOrdersList(),
          ),
        ],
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
                ...OrderStatus.values.map((status) => Padding(
                      padding: EdgeInsets.only(right: AppSpacing.sm),
                      child: _buildFilterChip(status.displayName, status),
                    )),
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

  Widget _buildOrdersList() {
    return RefreshIndicator(
      onRefresh: _onRefresh,
      color: AppColors.primaryOrange,
      child: ListView.builder(
        padding: EdgeInsets.only(
          top: AppSpacing.sm,
          bottom: AppSpacing.xl,
        ),
        itemCount: _buildGroupedOrders().length,
        itemBuilder: (context, index) {
          final group = _buildGroupedOrders()[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDateHeader(group['date'] as String),
              ...(group['orders'] as List<Order>)
                  .map<Widget>((Order order) => OrderTile(
                        order: order,
                        onTap: () => _onOrderTap(order),
                        onReorder: order.status.canReorder
                            ? () => _onReorderOrder(order)
                            : null,
                      )),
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

  List<Map<String, dynamic>> _buildGroupedOrders() {
    final Map<String, List<Order>> groupedOrders = {};

    for (final order in _filteredOrders) {
      final dateKey = _getDateKey(order.orderDate);
      if (groupedOrders[dateKey] == null) {
        groupedOrders[dateKey] = [];
      }
      groupedOrders[dateKey]!.add(order);
    }

    // Sort orders within each group by date (newest first)
    for (final orders in groupedOrders.values) {
      orders.sort((a, b) => b.orderDate.compareTo(a.orderDate));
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
}
