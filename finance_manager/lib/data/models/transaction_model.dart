class TransactionModel {
  final int? id;
  final String title;
  final double amount;
  final int categoryId;
  final DateTime date;
  final TransactionType type;

  TransactionModel({
    this.id,
    required this.title,
    required this.amount,
    required this.categoryId,
    required this.date,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category_id': categoryId,
      'date': date.toIso8601String(),
      'type': type.name,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      amount: (map['amount'] as num).toDouble(),
      categoryId: map['category_id'] as int,
      date: DateTime.parse(map['date'] as String),
      type: TransactionType.values.firstWhere((e) => e.name == map['type']),
    );
  }
}

enum TransactionType { income, expense }
