import '../../domain/entities/table.dart';
import '../../domain/entities/reservation.dart';
import 'package:flutter/material.dart' show TimeOfDay;

/// Mock data source for table reservation functionality
class MockTableDataSource {
  static final List<Table> _mockTables = [
    // Small tables (2 people)
    const Table(
      number: 1,
      capacity: 2,
      status: TableStatus.available,
    ),
    const Table(
      number: 2,
      capacity: 2,
      status: TableStatus.occupied,
      reservedBy: 'John Smith',
      reservedUntil: null,
    ),
    const Table(
      number: 3,
      capacity: 2,
      status: TableStatus.reserved,
      reservedBy: 'Sarah Johnson',
    ),
    const Table(
      number: 4,
      capacity: 2,
      status: TableStatus.available,
    ),

    // Medium tables (4 people)
    const Table(
      number: 5,
      capacity: 4,
      status: TableStatus.available,
    ),
    const Table(
      number: 6,
      capacity: 4,
      status: TableStatus.occupied,
      reservedBy: 'Mike Wilson',
    ),
    const Table(
      number: 7,
      capacity: 4,
      status: TableStatus.reserved,
      reservedBy: 'Emily Davis',
    ),
    const Table(
      number: 8,
      capacity: 4,
      status: TableStatus.available,
    ),
    const Table(
      number: 9,
      capacity: 4,
      status: TableStatus.available,
    ),
    const Table(
      number: 10,
      capacity: 4,
      status: TableStatus.occupied,
      reservedBy: 'David Brown',
    ),

    // Large tables (6 people)
    const Table(
      number: 11,
      capacity: 6,
      status: TableStatus.available,
    ),
    const Table(
      number: 12,
      capacity: 6,
      status: TableStatus.reserved,
      reservedBy: 'Lisa Anderson',
    ),
    const Table(
      number: 13,
      capacity: 6,
      status: TableStatus.available,
    ),

    // Extra large tables (8 people)
    const Table(
      number: 14,
      capacity: 8,
      status: TableStatus.available,
    ),
    const Table(
      number: 15,
      capacity: 8,
      status: TableStatus.occupied,
      reservedBy: 'Robert Taylor',
    ),
  ];

  static final List<Reservation> _mockReservations = [
    Reservation(
      tableNumber: 3,
      date: DateTime.now().add(const Duration(days: 1)),
      time: const TimeOfDay(hour: 19, minute: 0),
      partySize: 2,
      customerName: 'Sarah Johnson',
      phoneNumber: '+1 (555) 123-4567',
      specialRequests: 'Window seat preferred',
    ),
    Reservation(
      tableNumber: 7,
      date: DateTime.now().add(const Duration(days: 2)),
      time: const TimeOfDay(hour: 18, minute: 30),
      partySize: 4,
      customerName: 'Emily Davis',
      phoneNumber: '+1 (555) 987-6543',
      specialRequests: 'Birthday celebration - need high chair',
    ),
    Reservation(
      tableNumber: 12,
      date: DateTime.now(),
      time: const TimeOfDay(hour: 20, minute: 0),
      partySize: 6,
      customerName: 'Lisa Anderson',
      phoneNumber: '+1 (555) 456-7890',
      specialRequests: 'Business dinner - quiet area',
    ),
  ];

  /// Get all tables
  static List<Table> getAllTables() {
    return List.from(_mockTables);
  }

  /// Get tables by capacity
  static List<Table> getTablesByCapacity(int minCapacity) {
    return _mockTables.where((table) => table.capacity >= minCapacity).toList();
  }

  /// Get available tables
  static List<Table> getAvailableTables() {
    return _mockTables
        .where((table) => table.status == TableStatus.available)
        .toList();
  }

  /// Get available tables by capacity
  static List<Table> getAvailableTablesByCapacity(int minCapacity) {
    return _mockTables
        .where((table) =>
            table.status == TableStatus.available &&
            table.capacity >= minCapacity)
        .toList();
  }

  /// Get table by number
  static Table? getTableByNumber(int tableNumber) {
    try {
      return _mockTables.firstWhere((table) => table.number == tableNumber);
    } catch (e) {
      return null;
    }
  }

  /// Get tables by status
  static List<Table> getTablesByStatus(TableStatus status) {
    return _mockTables.where((table) => table.status == status).toList();
  }

  /// Reserve a table
  static bool reserveTable(int tableNumber, String customerName) {
    final tableIndex =
        _mockTables.indexWhere((table) => table.number == tableNumber);

    if (tableIndex != -1 &&
        _mockTables[tableIndex].status == TableStatus.available) {
      _mockTables[tableIndex] = _mockTables[tableIndex].copyWith(
        status: TableStatus.reserved,
        reservedBy: customerName,
        reservedUntil: DateTime.now().add(const Duration(hours: 2)),
      );
      return true;
    }
    return false;
  }

  /// Release a table (make it available)
  static bool releaseTable(int tableNumber) {
    final tableIndex =
        _mockTables.indexWhere((table) => table.number == tableNumber);

    if (tableIndex != -1) {
      _mockTables[tableIndex] = _mockTables[tableIndex].copyWith(
        status: TableStatus.available,
        reservedBy: null,
        reservedUntil: null,
      );
      return true;
    }
    return false;
  }

  /// Get all reservations
  static List<Reservation> getAllReservations() {
    return List.from(_mockReservations);
  }

  /// Get reservations for a specific date
  static List<Reservation> getReservationsForDate(DateTime date) {
    return _mockReservations
        .where((reservation) =>
            reservation.date.year == date.year &&
            reservation.date.month == date.month &&
            reservation.date.day == date.day)
        .toList();
  }

  /// Get reservations for a specific table
  static List<Reservation> getReservationsForTable(int tableNumber) {
    return _mockReservations
        .where((reservation) => reservation.tableNumber == tableNumber)
        .toList();
  }

  /// Add a new reservation
  static void addReservation(Reservation reservation) {
    _mockReservations.add(reservation);
    // Also update the table status if it's for today
    if (reservation.date.day == DateTime.now().day) {
      reserveTable(reservation.tableNumber, reservation.customerName);
    }
  }

  /// Cancel a reservation
  static bool cancelReservation(int tableNumber, String customerName) {
    final reservationIndex = _mockReservations.indexWhere(
      (reservation) =>
          reservation.tableNumber == tableNumber &&
          reservation.customerName == customerName,
    );

    if (reservationIndex != -1) {
      _mockReservations.removeAt(reservationIndex);
      releaseTable(tableNumber);
      return true;
    }
    return false;
  }

  /// Get table availability statistics
  static Map<String, int> getTableStatistics() {
    final available = getTablesByStatus(TableStatus.available).length;
    final occupied = getTablesByStatus(TableStatus.occupied).length;
    final reserved = getTablesByStatus(TableStatus.reserved).length;

    return {
      'available': available,
      'occupied': occupied,
      'reserved': reserved,
      'total': _mockTables.length,
    };
  }

  /// Get capacity distribution
  static Map<int, int> getCapacityDistribution() {
    final distribution = <int, int>{};
    for (final table in _mockTables) {
      distribution[table.capacity] = (distribution[table.capacity] ?? 0) + 1;
    }
    return distribution;
  }

  /// Simulate table status updates (for real-time updates)
  static void simulateStatusUpdate() {
    // Randomly change some table statuses to simulate real restaurant activity
    final random = DateTime.now().millisecondsSinceEpoch % 100;

    if (random < 20) {
      // 20% chance to make an occupied table available
      final occupiedTables = getTablesByStatus(TableStatus.occupied);
      if (occupiedTables.isNotEmpty) {
        final table = occupiedTables.first;
        releaseTable(table.number);
      }
    } else if (random < 40) {
      // 20% chance to make an available table occupied
      final availableTables = getTablesByStatus(TableStatus.available);
      if (availableTables.isNotEmpty) {
        final table = availableTables.first;
        final tableIndex =
            _mockTables.indexWhere((t) => t.number == table.number);
        _mockTables[tableIndex] = table.copyWith(
          status: TableStatus.occupied,
          reservedBy: 'Walk-in Customer',
        );
      }
    }
  }
}
