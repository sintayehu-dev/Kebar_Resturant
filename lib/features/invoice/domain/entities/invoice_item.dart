import 'package:equatable/equatable.dart';

/// Invoice item entity representing a line item in an invoice
class InvoiceItem extends Equatable {
  const InvoiceItem({
    required this.name,
    required this.quantity,
    required this.unitPrice,
    this.customizations = const [],
  });

  final String name;
  final int quantity;
  final double unitPrice;
  final List<String> customizations;

  /// Calculate total price for this invoice item
  double get totalPrice => unitPrice * quantity;

  /// Get formatted customizations string
  String get customizationsText {
    if (customizations.isEmpty) return '';
    return customizations.join(', ');
  }

  @override
  List<Object?> get props => [
        name,
        quantity,
        unitPrice,
        customizations,
      ];

  InvoiceItem copyWith({
    String? name,
    int? quantity,
    double? unitPrice,
    List<String>? customizations,
  }) {
    return InvoiceItem(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      customizations: customizations ?? this.customizations,
    );
  }
}
