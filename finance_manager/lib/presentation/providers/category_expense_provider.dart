import 'package:collection/collection.dart';
import 'package:finance_manager/data/models/category_model.dart';
import 'package:finance_manager/data/models/transaction_model.dart';
import 'package:finance_manager/presentation/providers/categories_provider.dart';
import 'package:finance_manager/presentation/providers/transactions_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final categoryExpenseProvider = Provider<Map<CategoryModel, double>>((ref) {
  final transactions = ref.watch(transactionsProvider).value ?? [];
  final categories = ref.watch(categoriesProvider).value ?? [];

  final expenses = transactions.where(
    (transaction) => transaction.type == TransactionType.expense,
  );

  final Map<CategoryModel, double> result = {};

  for (final transaction in expenses) {
    final category = categories.firstWhereOrNull(
      (category) => category.id == transaction.categoryId,
    );

    if (category == null) {
      continue;
    }

    result[category] = (result[category] ?? 0) + transaction.amount;
  }

  return result;
});
