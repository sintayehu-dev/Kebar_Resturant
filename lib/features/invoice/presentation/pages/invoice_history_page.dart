import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/dependancy_manager.dart';
import '../../application/bloc/invoice_bloc.dart';

class InvoiceHistoryPage extends StatefulWidget {
  const InvoiceHistoryPage({super.key});

  @override
  State<InvoiceHistoryPage> createState() => _InvoiceHistoryPageState();
}

class _InvoiceHistoryPageState extends State<InvoiceHistoryPage> {
  final ScrollController _scrollController = ScrollController();
  late final InvoiceBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<InvoiceBloc>();

    // Dispatch initial fetch after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(const InvoiceEvent.fetchRequested(page: 1, limit: 5));
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
        _bloc.add(const InvoiceEvent.loadMoreRequested());
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<InvoiceBloc>.value(
      value: _bloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Invoices')),
        body: BlocBuilder<InvoiceBloc, InvoiceState>(
          builder: (context, state) {
            if (state.isLoading && state.invoices.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.hasError && state.invoices.isEmpty) {
              return Center(child: Text(state.errorMessage.isEmpty ? 'Failed to load invoices' : state.errorMessage));
            }

            if (state.invoices.isEmpty) {
              return const Center(child: Text('No invoices found'));
            }

            return RefreshIndicator(
              onRefresh: () async {
                _bloc.add(InvoiceEvent.refreshRequested(limit: state.pageSize));
              },
              child: ListView.separated(
                controller: _scrollController,
                padding: EdgeInsets.all(AppSpacing.md),
                itemCount: state.invoices.length + (state.isLoadingMore ? 1 : 0),
                separatorBuilder: (_, __) => SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  if (index >= state.invoices.length) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  final inv = state.invoices[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: Text(inv.invoiceId),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 4),
                          Text('Order: ${inv.orderId}'),
                          SizedBox(height: 2),
                          Text('Status: ${inv.paymentStatus}'),
                          SizedBox(height: 2),
                          Text('Amount: \$${inv.totalAmount.toStringAsFixed(2)}'),
                        ],
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        // Navigate to existing invoice detail page if mapped, or show basic details.
                        // For now, just show a simple dialog with raw details.
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text(inv.invoiceId),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Order: ${inv.orderId}'),
                                Text('Method: ${inv.paymentMethod}'),
                                Text('Due: ${inv.paymentDueDate.toLocal()}'),
                                Text('Status: ${inv.paymentStatus}'),
                                Text('Total: \$${inv.totalAmount.toStringAsFixed(2)}'),
                              ],
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('Close'),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}


