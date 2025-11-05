import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:equatable/equatable.dart';

part 'invoice.freezed.dart';
part 'invoice.g.dart';

@freezed
class ApiInvoice with _$ApiInvoice {
  const factory ApiInvoice({
    required int id,
    @JsonKey(name: 'invoice_id') required String invoiceId,
    @JsonKey(name: 'order_id') required String orderId,
    @JsonKey(name: 'payment_status') required String paymentStatus,
    @JsonKey(name: 'payment_method') required String paymentMethod,
    @JsonKey(name: 'payment_due_date') required DateTime paymentDueDate,
    @JsonKey(name: 'total_amount') required double totalAmount,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _ApiInvoice;

  const ApiInvoice._();

  factory ApiInvoice.fromJson(Map<String, dynamic> json) => _$ApiInvoiceFromJson(json);
}

@freezed
class ApiInvoicesPagination with _$ApiInvoicesPagination {
  const factory ApiInvoicesPagination({
    required int page,
    required int limit,
    required int total,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'has_next') required bool hasNext,
    @JsonKey(name: 'has_prev') required bool hasPrev,
    @JsonKey(name: 'next_page') int? nextPage,
    @JsonKey(name: 'prev_page') int? prevPage,
  }) = _ApiInvoicesPagination;

  const ApiInvoicesPagination._();

  factory ApiInvoicesPagination.fromJson(Map<String, dynamic> json) => _$ApiInvoicesPaginationFromJson(json);
}

@freezed
class ApiInvoicesResponse with _$ApiInvoicesResponse {
  const factory ApiInvoicesResponse({
    required List<ApiInvoice> data,
    required ApiInvoicesPagination pagination,
  }) = _ApiInvoicesResponse;

  const ApiInvoicesResponse._();

  factory ApiInvoicesResponse.fromJson(Map<String, dynamic> json) => _$ApiInvoicesResponseFromJson(json);

  List<ApiInvoice> get invoices => data;
}

/// Payment status enumeration
enum PaymentStatus {
  pending,
  paid,
  overdue,
  cancelled,
}

/// Extension to provide display properties for PaymentStatus
extension PaymentStatusExtension on PaymentStatus {
  String get displayName {
    switch (this) {
      case PaymentStatus.pending:
        return 'Pending';
      case PaymentStatus.paid:
        return 'Paid';
      case PaymentStatus.overdue:
        return 'Overdue';
      case PaymentStatus.cancelled:
        return 'Cancelled';
    }
  }

  bool get isPaid => this == PaymentStatus.paid;
  bool get isOverdue => this == PaymentStatus.overdue;
  bool get isPending => this == PaymentStatus.pending;
}

/// Payment method enumeration
enum PaymentMethod {
  cash,
  card,
  mobilePayment,
  bankTransfer,
}

/// Extension to provide display properties for PaymentMethod
extension PaymentMethodExtension on PaymentMethod {
  String get displayName {
    switch (this) {
      case PaymentMethod.cash:
        return 'Cash';
      case PaymentMethod.card:
        return 'Card';
      case PaymentMethod.mobilePayment:
        return 'Mobile Payment';
      case PaymentMethod.bankTransfer:
        return 'Bank Transfer';
    }
  }
}

/// Invoice entity representing a customer invoice
class Invoice extends Equatable {
  const Invoice({
    required this.id,
    required this.invoiceId,
    required this.orderId,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.paymentDueDate,
    required this.totalAmount,
    this.createdAt,
    this.updatedAt,
    this.restaurantName = 'Kebar Restaurant',
    this.restaurantAddress = '123 Main Street, City',
    this.restaurantPhone = '+1 (555) 123-4567',
    this.restaurantEmail = 'info@kebarrestaurant.com',
  });

  final String id;
  final String invoiceId;
  final String orderId;
  final PaymentStatus paymentStatus;
  final PaymentMethod paymentMethod;
  final DateTime paymentDueDate;
  final double totalAmount;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String restaurantName;
  final String restaurantAddress;
  final String restaurantPhone;
  final String restaurantEmail;

  /// Check if invoice is overdue
  bool get isOverdue => 
      paymentStatus == PaymentStatus.pending && 
      DateTime.now().isAfter(paymentDueDate);

  /// Check if invoice is paid
  bool get isPaid => paymentStatus == PaymentStatus.paid;

  /// Check if invoice is pending
  bool get isPending => paymentStatus == PaymentStatus.pending;

  /// Get days until due (negative if overdue)
  int get daysUntilDue {
    final now = DateTime.now();
    final difference = paymentDueDate.difference(now).inDays;
    return difference;
  }

  /// Get formatted due date
  String get formattedDueDate {
    return '${paymentDueDate.day}/${paymentDueDate.month}/${paymentDueDate.year}';
  }

  /// Get formatted total amount
  String get formattedTotalAmount {
    return '\$${totalAmount.toStringAsFixed(2)}';
  }

  @override
  List<Object?> get props => [
        id,
        invoiceId,
        orderId,
        paymentStatus,
        paymentMethod,
        paymentDueDate,
        totalAmount,
        createdAt,
        updatedAt,
        restaurantName,
        restaurantAddress,
        restaurantPhone,
        restaurantEmail,
      ];

  Invoice copyWith({
    String? id,
    String? invoiceId,
    String? orderId,
    PaymentStatus? paymentStatus,
    PaymentMethod? paymentMethod,
    DateTime? paymentDueDate,
    double? totalAmount,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? restaurantName,
    String? restaurantAddress,
    String? restaurantPhone,
    String? restaurantEmail,
  }) {
    return Invoice(
      id: id ?? this.id,
      invoiceId: invoiceId ?? this.invoiceId,
      orderId: orderId ?? this.orderId,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentDueDate: paymentDueDate ?? this.paymentDueDate,
      totalAmount: totalAmount ?? this.totalAmount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      restaurantName: restaurantName ?? this.restaurantName,
      restaurantAddress: restaurantAddress ?? this.restaurantAddress,
      restaurantPhone: restaurantPhone ?? this.restaurantPhone,
      restaurantEmail: restaurantEmail ?? this.restaurantEmail,
    );
  }

  /// Create Invoice from ApiInvoice
  factory Invoice.fromApiInvoice(ApiInvoice apiInvoice) {
    return Invoice(
      id: apiInvoice.invoiceId,
      invoiceId: apiInvoice.invoiceId,
      orderId: apiInvoice.orderId,
      paymentStatus: _paymentStatusFromString(apiInvoice.paymentStatus),
      paymentMethod: _paymentMethodFromString(apiInvoice.paymentMethod),
      paymentDueDate: apiInvoice.paymentDueDate,
      totalAmount: apiInvoice.totalAmount,
      createdAt: apiInvoice.createdAt,
      updatedAt: apiInvoice.updatedAt,
    );
  }

  /// Convert string to PaymentStatus
  static PaymentStatus _paymentStatusFromString(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return PaymentStatus.paid;
      case 'overdue':
        return PaymentStatus.overdue;
      case 'cancelled':
        return PaymentStatus.cancelled;
      case 'pending':
      default:
        return PaymentStatus.pending;
    }
  }

  /// Convert string to PaymentMethod
  static PaymentMethod _paymentMethodFromString(String method) {
    switch (method.toLowerCase()) {
      case 'cash':
        return PaymentMethod.cash;
      case 'card':
        return PaymentMethod.card;
      case 'bank_transfer':
        return PaymentMethod.bankTransfer;
      case 'mobile_payment':
      default:
        return PaymentMethod.mobilePayment;
    }
  }
}