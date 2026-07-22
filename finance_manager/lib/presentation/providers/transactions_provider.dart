import 'package:finance_manager/data/database_helper.dart';
import 'package:finance_manager/data/models/transaction_model.dart';
import 'package:finance_manager/presentation/providers/selected_month_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final transactionsProvider = FutureProvider<List<TransactionModel>>((
  ref,
) async {
  final selectedMonth = ref.watch(selectedMonthProvider);
  return DatabaseHelper.instance.getTransactionsByMonth(
    selectedMonth.year,
    selectedMonth.month,
  );
});
