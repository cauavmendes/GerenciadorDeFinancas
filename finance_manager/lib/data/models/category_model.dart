import 'package:finance_manager/data/models/transaction_model.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  final int? id;
  final String name;
  final int iconCodePoint;
  final int colorValue;
  final TransactionType type;
  CategoryModel({
    required this.id,
    required this.name,
    required this.iconCodePoint,
    required this.colorValue,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'icon_code_point': iconCodePoint,
      'color_value': colorValue,
      'type': type.name,
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      iconCodePoint: map['icon_code_point'] as int,
      colorValue: map['color_value'] as int,
      type: TransactionType.values.firstWhere((e) => e.name == map['type']),
    );
  }

  // IconData has a const constructor which can trigger analyzer warnings when
  // passed a non-const code point. Suppress that specific warning here.
  // ignore: non_const_argument_for_const_parameter
  IconData get icon => IconData(iconCodePoint, fontFamily: 'MaterialIcons');

  Color get color => Color(colorValue);
}
