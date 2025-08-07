import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // Controllers for edit mode
  final TextEditingController _specialRequestsController =
      TextEditingController();
  String? _selectedEditStatus;
  bool _isEditing = false;

  // Reservation status options
  final List<ReservationStatusOption> statusOptions = [
    ReservationStatusOption(
      icon: Icons.check_circle,
      label: 'confirmed',
      displayName: 'Confirmed',
      color: AppColors.successGreen,
    ),
    ReservationStatusOption(
      icon: Icons.schedule,
      label: 'pending',
      displayName: 'Pending',
      color: AppColors.warningOrange,
    ),
    ReservationStatusOption(
      icon: Icons.cancel,
      label: 'cancelled',
      displayName: 'Cancelled',
      color: AppColors.errorRed,
    ),
    ReservationStatusOption(
      icon: Icons.restaurant,
      label: 'seated',
      displayName: 'Seated',
      color: AppColors.primaryOrange,
    ),
    ReservationStatusOption(
      icon: Icons.done_all,
      label: 'completed',
      displayName: 'Completed',
      color: AppColors.deepBrown,
    ),
  ];

  // Mock reservation data for demonstration
  final Map<DateTime, ReservationEntry> _reservationEntries = {
    DateTime.now(): ReservationEntry(
      status: 'confirmed',
      customerName: 'John Smith',
      partySize: 4,
      time: '7:30 PM',
      specialRequests: 'Window table preferred, celebrating anniversary',
      tableNumber: 12,
      color: AppColors.successGreen,
    ),
    DateTime.now().subtract(const Duration(days: 1)): ReservationEntry(
      status: 'completed',
      customerName: 'Sarah Johnson',
      partySize: 2,
      time: '6:00 PM',
      specialRequests: 'Vegetarian options needed',
      tableNumber: 8,
      color: AppColors.deepBrown,
    ),
    DateTime.now().subtract(const Duration(days: 2)): ReservationEntry(
      status: 'pending',
      customerName: 'Mike Davis',
      partySize: 6,
      time: '8:00 PM',
      specialRequests: 'Birthday celebration, need high chair',
      tableNumber: null,
      color: AppColors.warningOrange,
    ),
  };

  @override
  void dispose() {
    _specialRequestsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Reservation Calendar',
          style: GoogleFonts.outfit(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryOrange,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: AppColors.primaryOrange),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            _buildCalendar(),
            _buildReservationSummary(),
            if (_selectedDay != null) _buildSelectedDayDetails(),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    final now = DateTime.now();
    return Container(
      margin: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryOrange.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.event_available,
                    color: AppColors.primaryOrange,
                    size: 24.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  'Reservation Schedule',
                  style: GoogleFonts.outfit(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.deepBrown,
                  ),
                ),
              ],
            ),
          ),
          TableCalendar(
            firstDay: DateTime(now.year - 1, now.month, now.day),
            lastDay: DateTime(now.year + 1, now.month, now.day),
            focusedDay: _focusedDay,
            currentDay: now,
            calendarFormat: _calendarFormat,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            calendarStyle: CalendarStyle(
              outsideDaysVisible: false,
              weekendTextStyle: const TextStyle(color: AppColors.lightOrange),
              defaultTextStyle: const TextStyle(color: AppColors.deepBrown),
              selectedDecoration: const BoxDecoration(
                color: AppColors.primaryOrange,
                shape: BoxShape.circle,
              ),
              todayDecoration: BoxDecoration(
                color: AppColors.lightOrange.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              markersAlignment: Alignment.bottomCenter,
              markerMargin: EdgeInsets.only(top: 8.h),
            ),
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: GoogleFonts.outfit(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryOrange,
              ),
              leftChevronIcon: const Icon(Icons.chevron_left,
                  color: AppColors.primaryOrange),
              rightChevronIcon: const Icon(Icons.chevron_right,
                  color: AppColors.primaryOrange),
            ),
            calendarBuilders: CalendarBuilders(
              markerBuilder: (context, date, events) {
                final reservationEntry = _reservationEntries[
                    DateTime(date.year, date.month, date.day)];
                if (reservationEntry != null) {
                  return Container(
                    margin: EdgeInsets.only(top: 20.h),
                    decoration: BoxDecoration(
                      color: reservationEntry.color,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: reservationEntry.color.withValues(alpha: 0.3),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    width: 8.w,
                    height: 8.h,
                  );
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReservationSummary() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: _buildSummaryCard(
              'This Month',
              '24',
              'Reservations',
              Icons.event_available,
              AppColors.primaryOrange,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _buildSummaryCard(
              'Booking Streak',
              '7',
              'Days',
              Icons.local_fire_department,
              AppColors.accentRed,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _buildSummaryCard(
              'Table Utilization',
              '85%',
              'Capacity',
              Icons.table_restaurant,
              AppColors.successGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24.sp,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            subtitle,
            style: GoogleFonts.outfit(
              fontSize: 12.sp,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.deepBrown,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedDayDetails() {
    final selectedDate = DateTime(
      _selectedDay!.year,
      _selectedDay!.month,
      _selectedDay!.day,
    );

    final reservationEntry = _reservationEntries[selectedDate] ??
        ReservationEntry(
          status: 'pending',
          customerName: 'No reservation',
          partySize: 0,
          time: 'Available',
          specialRequests:
              'No reservations for this date. Tap edit to add one.',
          tableNumber: null,
          color: AppColors.mediumGray,
        );

    if (_isEditing) {
      return Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: SingleChildScrollView(
          child: _buildEditMode(selectedDate, reservationEntry),
        ),
      );
    }

    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: reservationEntry.color.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: reservationEntry.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Icon(
                  getStatusIcon(reservationEntry.status),
                  color: reservationEntry.color,
                  size: 28.sp,
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          getStatusDisplayName(reservationEntry.status),
                          style: GoogleFonts.outfit(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w600,
                            color: reservationEntry.color,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color:
                                reservationEntry.color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: IconButton(
                            icon: Icon(
                              Icons.edit_outlined,
                              color: reservationEntry.color,
                              size: 20.sp,
                            ),
                            onPressed: () {
                              setState(() {
                                _isEditing = true;
                                _selectedEditStatus = reservationEntry.status;
                                _specialRequestsController.text =
                                    reservationEntry.specialRequests;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    Text(
                      DateFormat('EEEE, MMMM d').format(_selectedDay!),
                      style: GoogleFonts.outfit(
                        fontSize: 14.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (reservationEntry.customerName != 'No reservation') ...[
            SizedBox(height: 16.h),
            _buildReservationInfoRow(
                'Customer', reservationEntry.customerName, Icons.person),
            SizedBox(height: 8.h),
            _buildReservationInfoRow('Party Size',
                '${reservationEntry.partySize} guests', Icons.group),
            SizedBox(height: 8.h),
            _buildReservationInfoRow(
                'Time', reservationEntry.time, Icons.access_time),
            if (reservationEntry.tableNumber != null) ...[
              SizedBox(height: 8.h),
              _buildReservationInfoRow(
                  'Table',
                  'Table ${reservationEntry.tableNumber}',
                  Icons.table_restaurant),
            ],
          ],
          SizedBox(height: 20.h),
          Text(
            'Special Requests',
            style: GoogleFonts.outfit(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.deepBrown,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: reservationEntry.color.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Text(
              reservationEntry.specialRequests,
              style: GoogleFonts.outfit(
                fontSize: 16.sp,
                color: AppColors.deepBrown,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReservationInfoRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16.sp,
          color: AppColors.mediumGray,
        ),
        SizedBox(width: 8.w),
        Text(
          '$label: ',
          style: GoogleFonts.outfit(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: AppColors.mediumGray,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.deepBrown,
          ),
        ),
      ],
    );
  }

  Widget _buildEditMode(DateTime selectedDate, ReservationEntry currentEntry) {
    final currentStatusOption = statusOptions.firstWhere(
      (option) => option.label == (_selectedEditStatus ?? currentEntry.status),
      orElse: () => statusOptions[1], // Default to 'pending'
    );

    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: currentStatusOption.color.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Update Reservation Status',
                style: GoogleFonts.outfit(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.deepBrown,
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.close,
                  color: Colors.grey[400],
                  size: 24.sp,
                ),
                onPressed: () {
                  setState(() {
                    _isEditing = false;
                    _selectedEditStatus = null;
                    _specialRequestsController.clear();
                  });
                },
              ),
            ],
          ),
          SizedBox(height: 16.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: statusOptions
                  .map((option) => Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: GestureDetector(
                          onTap: () {
                            setState(() => _selectedEditStatus = option.label);
                          },
                          child: Container(
                            width: 60.w,
                            height: 60.w,
                            decoration: BoxDecoration(
                              color: _selectedEditStatus == option.label
                                  ? option.color.withValues(alpha: 0.2)
                                  : Colors.grey[100],
                              borderRadius: BorderRadius.circular(16.r),
                              border: Border.all(
                                color: _selectedEditStatus == option.label
                                    ? option.color
                                    : Colors.grey[300]!,
                                width: 2,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  option.icon,
                                  color: _selectedEditStatus == option.label
                                      ? option.color
                                      : Colors.grey[600],
                                  size: 24.sp,
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  option.displayName,
                                  style: GoogleFonts.outfit(
                                    fontSize: 8.sp,
                                    fontWeight: FontWeight.w500,
                                    color: _selectedEditStatus == option.label
                                        ? option.color
                                        : Colors.grey[600],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'Special Requests & Notes',
            style: GoogleFonts.outfit(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.deepBrown,
            ),
          ),
          SizedBox(height: 8.h),
          TextField(
            controller: _specialRequestsController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Enter special requests or notes...',
              hintStyle: GoogleFonts.outfit(
                fontSize: 16.sp,
                color: Colors.grey[400],
              ),
              contentPadding: EdgeInsets.all(16.w),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: Colors.grey[200]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: Colors.grey[200]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: currentStatusOption.color),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _selectedEditStatus == null
                  ? null
                  : () {
                      setState(() {
                        _reservationEntries[selectedDate] = ReservationEntry(
                          status: _selectedEditStatus!,
                          customerName: currentEntry.customerName,
                          partySize: currentEntry.partySize,
                          time: currentEntry.time,
                          specialRequests:
                              _specialRequestsController.text.trim(),
                          tableNumber: currentEntry.tableNumber,
                          color: currentStatusOption.color,
                        );
                        _isEditing = false;
                        _selectedEditStatus = null;
                        _specialRequestsController.clear();
                      });
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: currentStatusOption.color,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                elevation: 0,
              ),
              child: Text(
                'Update Reservation',
                style: GoogleFonts.outfit(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData getStatusIcon(String status) {
    final statusOption = statusOptions.firstWhere(
      (option) => option.label == status,
      orElse: () => statusOptions[1], // Default to 'pending'
    );
    return statusOption.icon;
  }

  String getStatusDisplayName(String status) {
    final statusOption = statusOptions.firstWhere(
      (option) => option.label == status,
      orElse: () => statusOptions[1], // Default to 'pending'
    );
    return statusOption.displayName;
  }
}

class ReservationStatusOption {
  final IconData icon;
  final String label;
  final String displayName;
  final Color color;

  ReservationStatusOption({
    required this.icon,
    required this.label,
    required this.displayName,
    required this.color,
  });
}

class ReservationEntry {
  final String status;
  final String customerName;
  final int partySize;
  final String time;
  final String specialRequests;
  final int? tableNumber;
  final Color color;

  ReservationEntry({
    required this.status,
    required this.customerName,
    required this.partySize,
    required this.time,
    required this.specialRequests,
    required this.tableNumber,
    required this.color,
  });
}
