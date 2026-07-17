import 'package:finance_manager/data/database_helper.dart';
import 'package:finance_manager/data/models/transaction_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final transactionsProvider = FutureProvider<List<TransactionModel>>((
  ref,
) async {
  return DatabaseHelper.instance.getAllTransactions();
});
