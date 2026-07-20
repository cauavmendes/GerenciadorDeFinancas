import 'package:finance_manager/data/models/transaction_model.dart';

class TransactionSummary {
  final double totalIncome;
  final double totalExpense;
  final double balance;

  TransactionSummary({
    required this.totalExpense,
    required this.totalIncome,
    required this.balance,
  });

  factory TransactionSummary.fromTransactions(
    List<TransactionModel> transactions,
  ) {
    double income = 0;
    double expense = 0;
    for (var transaction in transactions) {
      if (transaction.type == TransactionType.income) {
        income += transaction.amount;
      } else if (transaction.type == TransactionType.expense) {
        expense += transaction.amount;
      }
    }
    final balance = income - expense;
    return TransactionSummary(
      totalExpense: expense,
      totalIncome: income,
      balance: balance,
    );
  }
}
