import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart' show TimeOfDay;

class Reservation extends Equatable {
  const Reservation({
    required this.tableNumber,
    required this.date,
    required this.time,
    required this.partySize,
    required this.customerName,
    this.specialRequests,
    this.phoneNumber,
  });

  final int tableNumber;
  final DateTime date;
  final TimeOfDay time;
  final int partySize;
  final String customerName;
  final String? specialRequests;
  final String? phoneNumber;

  @override
  List<Object?> get props => [
        tableNumber,
        date,
        time,
        partySize,
        customerName,
        specialRequests,
        phoneNumber,
      ];

  Reservation copyWith({
    int? tableNumber,
    DateTime? date,
    TimeOfDay? time,
    int? partySize,
    String? customerName,
    String? specialRequests,
    String? phoneNumber,
  }) {
    return Reservation(
      tableNumber: tableNumber ?? this.tableNumber,
      date: date ?? this.date,
      time: time ?? this.time,
      partySize: partySize ?? this.partySize,
      customerName: customerName ?? this.customerName,
      specialRequests: specialRequests ?? this.specialRequests,
      phoneNumber: phoneNumber ?? this.phoneNumber,
    );
  }
}
