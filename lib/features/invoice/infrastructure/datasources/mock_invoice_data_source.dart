import '../../domain/entities/invoice.dart';
import '../../domain/entities/invoice_item.dart';

/// Mock data source for invoice data
class MockInvoiceDataSource {
  static List<Invoice> get mockInvoices => [
        Invoice(
          id: 'inv_001',
          invoiceNumber: 'INV-2024-001',
          invoiceDate: DateTime.now().subtract(const Duration(hours: 2)),
          tableNumber: 12,
          paymentMethod: 'Credit Card',
          subtotal: 45.50,
          taxAmount: 4.55,
          totalAmount: 50.05,
          items: [
            const InvoiceItem(
              name: 'Grilled Chicken Breast',
              quantity: 1,
              unitPrice: 18.99,
              customizations: ['No sauce', 'Extra vegetables'],
            ),
            const InvoiceItem(
              name: 'Caesar Salad',
              quantity: 1,
              unitPrice: 12.99,
            ),
            const InvoiceItem(
              name: 'Chocolate Lava Cake',
              quantity: 1,
              unitPrice: 8.99,
            ),
            const InvoiceItem(
              name: 'Fresh Orange Juice',
              quantity: 2,
              unitPrice: 4.99,
            ),
          ],
        ),
        Invoice(
          id: 'inv_002',
          invoiceNumber: 'INV-2024-002',
          invoiceDate: DateTime.now().subtract(const Duration(days: 1)),
          tableNumber: 8,
          paymentMethod: 'Cash',
          subtotal: 32.50,
          taxAmount: 3.25,
          totalAmount: 35.75,
          items: [
            const InvoiceItem(
              name: 'Margherita Pizza',
              quantity: 1,
              unitPrice: 16.99,
              customizations: ['Extra cheese'],
            ),
            const InvoiceItem(
              name: 'Garlic Bread',
              quantity: 1,
              unitPrice: 6.99,
            ),
            const InvoiceItem(
              name: 'Tiramisu',
              quantity: 1,
              unitPrice: 7.99,
            ),
            const InvoiceItem(
              name: 'Espresso',
              quantity: 1,
              unitPrice: 3.99,
            ),
          ],
        ),
        Invoice(
          id: 'inv_003',
          invoiceNumber: 'INV-2024-003',
          invoiceDate: DateTime.now().subtract(const Duration(days: 3)),
          tableNumber: 5,
          paymentMethod: 'Debit Card',
          subtotal: 67.80,
          taxAmount: 6.78,
          totalAmount: 74.58,
          items: [
            const InvoiceItem(
              name: 'Ribeye Steak',
              quantity: 1,
              unitPrice: 28.99,
              customizations: ['Medium rare', 'Garlic butter'],
            ),
            const InvoiceItem(
              name: 'Lobster Bisque',
              quantity: 1,
              unitPrice: 14.99,
            ),
            const InvoiceItem(
              name: 'Grilled Asparagus',
              quantity: 1,
              unitPrice: 9.99,
            ),
            const InvoiceItem(
              name: 'Red Wine',
              quantity: 2,
              unitPrice: 12.99,
              customizations: ['Cabernet Sauvignon'],
            ),
          ],
        ),
      ];

  /// Get invoice by ID
  static Invoice? getInvoiceById(String id) {
    try {
      return mockInvoices.firstWhere((invoice) => invoice.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get invoice by invoice number
  static Invoice? getInvoiceByNumber(String invoiceNumber) {
    try {
      return mockInvoices.firstWhere(
        (invoice) => invoice.invoiceNumber == invoiceNumber,
      );
    } catch (e) {
      return null;
    }
  }

  /// Get all invoices
  static List<Invoice> getAllInvoices() {
    return List.from(mockInvoices);
  }

  /// Get invoices for a specific table
  static List<Invoice> getInvoicesForTable(int tableNumber) {
    return mockInvoices
        .where((invoice) => invoice.tableNumber == tableNumber)
        .toList();
  }

  /// Get invoices within a date range
  static List<Invoice> getInvoicesInDateRange(
    DateTime startDate,
    DateTime endDate,
  ) {
    return mockInvoices
        .where((invoice) =>
            invoice.invoiceDate.isAfter(startDate) &&
            invoice.invoiceDate.isBefore(endDate))
        .toList();
  }
}
