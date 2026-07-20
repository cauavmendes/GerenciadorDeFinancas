import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/transaction_summary.dart';
import 'transactions_provider.dart';

final transactionSummaryProvider = Provider<TransactionSummary>((ref) {
  final summary = ref
      .watch(transactionsProvider)
      .when<TransactionSummary>(
        data: (transactions) {
          return TransactionSummary.fromTransactions(transactions);
        },
        error: (err, stack) {
          return TransactionSummary(
            totalExpense: 0,
            totalIncome: 0,
            balance: 0,
          );
        },
        loading: () {
          return TransactionSummary(
            totalExpense: 0,
            totalIncome: 0,
            balance: 0,
          );
        },
      );

  return summary;
});
