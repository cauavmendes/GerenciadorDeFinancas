import 'package:finance_manager/data/models/transaction_model.dart';
import 'package:finance_manager/presentation/providers/selected_month_provider.dart';
import 'package:finance_manager/presentation/providers/transaction_summary_provider.dart';
import 'package:finance_manager/presentation/providers/transactions_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:finance_manager/presentation/screens/add_transaction_screen.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'R\$',
    );
    final transactions = ref.watch(transactionsProvider);
    final summary = ref.watch(transactionSummaryProvider);
    final selectedMonth = ref.watch(selectedMonthProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Finance manager')),
      body: transactions.when(
        data: (transactions) {
          if (transactions.isEmpty) {
            return const Center(
              child: Text(
                'Nenhuma transação ainda. \nToque no + para começar',
                textAlign: TextAlign.center,
              ),
            );
          }
          return Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {
                              final previousMonth = DateTime(
                                selectedMonth.year,
                                selectedMonth.month - 1,
                                1,
                              );
                              ref.read(selectedMonthProvider.notifier).state =
                                  previousMonth;
                            },
                            icon: const Icon(Icons.chevron_left),
                          ),
                          Text(
                            DateFormat(
                              'MMMM yyyy',
                              'pt_BR',
                            ).format(selectedMonth),
                          ),
                          IconButton(
                            onPressed: () {
                              final nextMonth = DateTime(
                                selectedMonth.year,
                                selectedMonth.month + 1,
                                1,
                              );
                              ref.read(selectedMonthProvider.notifier).state =
                                  nextMonth;
                            },
                            icon: const Icon(Icons.chevron_right),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Saldo'),
                          Text(currencyFormatter.format(summary.balance)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  const Text('Receitas'),
                                  Text(
                                    currencyFormatter.format(
                                      summary.totalIncome,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  const Text('Despesas'),
                                  Text(
                                    currencyFormatter.format(
                                      summary.totalExpense,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = transactions[index];
                    final valorFormatado =
                        transaction.type == TransactionType.income
                        ? "+${currencyFormatter.format(transaction.amount)}"
                        : "-${currencyFormatter.format(transaction.amount)}";
                    final corValor = transaction.type == TransactionType.income
                        ? Colors.green
                        : Colors.red;
                    final icone = transaction.type == TransactionType.income
                        ? Icons.arrow_upward
                        : Icons.arrow_downward;
                    return ListTile(
                      leading: Icon(icone, color: corValor),
                      title: Text(transaction.title),
                      subtitle: Text(transaction.category),
                      trailing: Text(
                        valorFormatado,
                        style: TextStyle(color: corValor),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddTransactionScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
