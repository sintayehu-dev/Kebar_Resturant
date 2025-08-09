import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/presentation/widgets/app_button.dart';
import '../../../../core/presentation/widgets/app_text_field.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/reservation.dart';
import '../../domain/entities/table.dart' as table_entity;

class ReservationBottomSheet extends StatefulWidget {
  const ReservationBottomSheet({
    super.key,
    required this.table,
    this.onReservationConfirmed,
  });

  final table_entity.Table table;
  final Function(Reservation)? onReservationConfirmed;

  @override
  State<ReservationBottomSheet> createState() => _ReservationBottomSheetState();
}

class _ReservationBottomSheetState extends State<ReservationBottomSheet> {
  DateTime _selectedDate = DateTime.now();
  TimeOfDay? _selectedTime;
  int _partySize = 2;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _specialRequestsController =
      TextEditingController();

  bool _isLoading = false;
  String? _nameError;
  String? _phoneError;

  // Available time slots
  final List<TimeOfDay> _timeSlots = [
    const TimeOfDay(hour: 11, minute: 0),
    const TimeOfDay(hour: 11, minute: 30),
    const TimeOfDay(hour: 12, minute: 0),
    const TimeOfDay(hour: 12, minute: 30),
    const TimeOfDay(hour: 13, minute: 0),
    const TimeOfDay(hour: 13, minute: 30),
    const TimeOfDay(hour: 14, minute: 0),
    const TimeOfDay(hour: 18, minute: 0),
    const TimeOfDay(hour: 18, minute: 30),
    const TimeOfDay(hour: 19, minute: 0),
    const TimeOfDay(hour: 19, minute: 30),
    const TimeOfDay(hour: 20, minute: 0),
    const TimeOfDay(hour: 20, minute: 30),
    const TimeOfDay(hour: 21, minute: 0),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _specialRequestsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: AppRadius.modal,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: EdgeInsets.only(top: AppSpacing.sm),
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.outline,
              borderRadius: AppRadius.circular,
            ),
          ),

          // Header
          Padding(
            padding: AppSpacing.paddingMd,
            child: Row(
              children: [
                Icon(
                  HugeIcons.strokeRoundedCalendar03,
                  color: AppColors.primaryOrange,
                  size: 24.sp,
                ),
                SizedBox(width: AppSpacing.sm),
                Text(
                  'Reserve Table ${widget.table.number}',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(
                    HugeIcons.strokeRoundedCancel01,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: AppSpacing.paddingMd,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Table info
                  _buildTableInfo(theme),

                  SizedBox(height: AppSpacing.lg),

                  // Date selection
                  _buildDateSelection(theme),

                  SizedBox(height: AppSpacing.lg),

                  // Time selection
                  _buildTimeSelection(theme),

                  SizedBox(height: AppSpacing.lg),

                  // Party size
                  _buildPartySizeSelection(theme),

                  SizedBox(height: AppSpacing.lg),

                  // Customer details
                  _buildCustomerDetails(theme),

                  SizedBox(height: AppSpacing.lg),

                  // Special requests
                  _buildSpecialRequests(theme),

                  SizedBox(height: AppSpacing.xl),

                  // Confirm button
                  AppButton(
                    onPressed:
                        _canConfirmReservation() ? _confirmReservation : null,
                    label: 'Confirm Reservation',
                    isLoading: _isLoading,
                  ),

                  SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableInfo(ThemeData theme) {
    return Container(
      padding: AppSpacing.paddingMd,
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: AppRadius.card,
        border: Border.all(
          color: AppColors.primaryOrange.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: AppSpacing.paddingSm,
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withValues(alpha: 0.1),
              borderRadius: AppRadius.circular,
            ),
            child: Icon(
              HugeIcons.strokeRoundedRestaurant01,
              color: AppColors.primaryOrange,
              size: 24.sp,
            ),
          ),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Table ${widget.table.number}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Capacity: ${widget.table.capacity} people',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Date',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        Container(
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: AppRadius.card,
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.2),
            ),
          ),
          child: TableCalendar<dynamic>(
            firstDay: DateTime.now(),
            lastDay: DateTime.now().add(const Duration(days: 30)),
            focusedDay: _selectedDate,
            selectedDayPredicate: (day) => isSameDay(_selectedDate, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDate = selectedDay;
                _selectedTime = null; // Reset time when date changes
              });
            },
            calendarStyle: CalendarStyle(
              outsideDaysVisible: false,
              selectedDecoration: BoxDecoration(
                color: AppColors.primaryOrange,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: AppColors.primaryOrange.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              defaultTextStyle: theme.textTheme.bodyMedium!,
              weekendTextStyle: theme.textTheme.bodyMedium!,
            ),
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ) ??
                  const TextStyle(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSelection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Time',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: _timeSlots.map((time) {
            final isSelected = _selectedTime == time;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTime = time;
                });
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primaryOrange : theme.cardColor,
                  borderRadius: AppRadius.chip,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primaryOrange
                        : theme.colorScheme.outline.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  _formatTimeOfDay(time),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color:
                        isSelected ? Colors.white : theme.colorScheme.onSurface,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPartySizeSelection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Party Size',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        Container(
          padding: AppSpacing.paddingMd,
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: AppRadius.card,
            border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.2),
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
                    onPressed: _partySize > 1
                        ? () {
                            setState(() {
                              _partySize--;
                            });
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
                        '$_partySize',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryOrange,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _partySize < widget.table.capacity
                        ? () {
                            setState(() {
                              _partySize++;
                            });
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

  Widget _buildCustomerDetails(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customer Details',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        AppTextField(
          controller: _nameController,
          hintText: 'Full Name',
          keyboardType: TextInputType.name,
          errorText: _nameError,
          onChanged: (value) {
            if (_nameError != null) {
              setState(() {
                _nameError = null;
              });
            }
          },
        ),
        SizedBox(height: AppSpacing.md),
        AppTextField(
          controller: _phoneController,
          hintText: 'Phone Number',
          keyboardType: TextInputType.phone,
          errorText: _phoneError,
          onChanged: (value) {
            if (_phoneError != null) {
              setState(() {
                _phoneError = null;
              });
            }
          },
        ),
      ],
    );
  }

  Widget _buildSpecialRequests(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Special Requests (Optional)',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        AppTextField(
          controller: _specialRequestsController,
          hintText: 'Any special requests or dietary requirements...',
          keyboardType: TextInputType.multiline,
        ),
      ],
    );
  }

  bool _canConfirmReservation() {
    return _selectedTime != null &&
        _nameController.text.trim().isNotEmpty &&
        _phoneController.text.trim().isNotEmpty &&
        !_isLoading;
  }

  void _confirmReservation() async {
    // Validate inputs
    bool hasErrors = false;

    if (_nameController.text.trim().isEmpty) {
      setState(() {
        _nameError = 'Name is required';
      });
      hasErrors = true;
    }

    if (_phoneController.text.trim().isEmpty) {
      setState(() {
        _phoneError = 'Phone number is required';
      });
      hasErrors = true;
    }

    if (hasErrors || _selectedTime == null) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    final reservation = Reservation(
      tableNumber: widget.table.number,
      date: _selectedDate,
      time: _selectedTime!,
      partySize: _partySize,
      customerName: _nameController.text.trim(),
      specialRequests: _specialRequestsController.text.trim().isEmpty
          ? null
          : _specialRequestsController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
    );

    setState(() {
      _isLoading = false;
    });

    // Call callback and close sheet
    widget.onReservationConfirmed?.call(reservation);

    if (mounted) {
      Navigator.of(context).pop();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Table ${widget.table.number} reserved successfully for ${_formatTimeOfDay(_selectedTime!)} on ${_formatDate(_selectedDate)}',
          ),
          backgroundColor: AppColors.successGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:$minute $period';
  }

  String _formatDate(DateTime date) {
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
