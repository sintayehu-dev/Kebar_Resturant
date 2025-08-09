import 'package:equatable/equatable.dart';

enum TableStatus {
  available,
  occupied,
  reserved,
}

class Table extends Equatable {
  const Table({
    required this.number,
    required this.capacity,
    required this.status,
    this.reservedBy,
    this.reservedUntil,
  });

  final int number;
  final int capacity;
  final TableStatus status;
  final String? reservedBy;
  final DateTime? reservedUntil;

  @override
  List<Object?> get props => [
        number,
        capacity,
        status,
        reservedBy,
        reservedUntil,
      ];

  Table copyWith({
    int? number,
    int? capacity,
    TableStatus? status,
    String? reservedBy,
    DateTime? reservedUntil,
  }) {
    return Table(
      number: number ?? this.number,
      capacity: capacity ?? this.capacity,
      status: status ?? this.status,
      reservedBy: reservedBy ?? this.reservedBy,
      reservedUntil: reservedUntil ?? this.reservedUntil,
    );
  }
}
