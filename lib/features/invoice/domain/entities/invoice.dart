import 'package:equatable/equatable.dart';
import 'invoice_item.dart';

/// Invoice entity representing a complete invoice with all details
class Invoice extends Equatable {
  const Invoice({
    required this.id,
    required this.invoiceNumber,
    required this.invoiceDate,
    required this.items,
    required this.subtotal,
    required this.taxAmount,
    required this.totalAmount,
    this.tableNumber,
    this.paymentMethod,
    this.restaurantName = 'Kebar Restaurant',
    this.restaurantAddress = '123 Main Street, City',
    this.restaurantPhone = '+1 (555) 123-4567',
    this.restaurantEmail = 'info@kebarrestaurant.com',
  });

  final String id;
  final String invoiceNumber;
  final DateTime invoiceDate;
  final List<InvoiceItem> items;
  final double subtotal;
  final double taxAmount;
  final double totalAmount;
  final int? tableNumber;
  final String? paymentMethod;
  final String restaurantName;
  final String restaurantAddress;
  final String restaurantPhone;
  final String restaurantEmail;

  /// Get total number of items in the invoice
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  /// Calculate tax rate as percentage
  double get taxRate => subtotal > 0 ? (taxAmount / subtotal) * 100 : 0;

  @override
  List<Object?> get props => [
        id,
        invoiceNumber,
        invoiceDate,
        items,
        subtotal,
        taxAmount,
        totalAmount,
        tableNumber,
        paymentMethod,
        restaurantName,
        restaurantAddress,
        restaurantPhone,
        restaurantEmail,
      ];

  Invoice copyWith({
    String? id,
    String? invoiceNumber,
    DateTime? invoiceDate,
    List<InvoiceItem>? items,
    double? subtotal,
    double? taxAmount,
    double? totalAmount,
    int? tableNumber,
    String? paymentMethod,
    String? restaurantName,
    String? restaurantAddress,
    String? restaurantPhone,
    String? restaurantEmail,
  }) {
    return Invoice(
      id: id ?? this.id,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      invoiceDate: invoiceDate ?? this.invoiceDate,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      taxAmount: taxAmount ?? this.taxAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      tableNumber: tableNumber ?? this.tableNumber,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      restaurantName: restaurantName ?? this.restaurantName,
      restaurantAddress: restaurantAddress ?? this.restaurantAddress,
      restaurantPhone: restaurantPhone ?? this.restaurantPhone,
      restaurantEmail: restaurantEmail ?? this.restaurantEmail,
    );
  }
}
