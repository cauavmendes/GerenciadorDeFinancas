import 'package:finance_manager/data/models/category_model.dart';
import 'package:finance_manager/data/models/transaction_model.dart';
import 'package:flutter/material.dart';

final defaultCategories = <CategoryModel>[
  CategoryModel(
    id: null,
    name: 'Alimentação',
    iconCodePoint: Icons.restaurant.codePoint,
    colorValue: Colors.orange.value,
    type: TransactionType.expense,
  ),

  CategoryModel(
    id: null,
    name: 'Transporte',
    iconCodePoint: Icons.directions_car.codePoint,
    colorValue: Colors.blue.value,
    type: TransactionType.expense,
  ),

  CategoryModel(
    id: null,
    name: 'Lazer',
    iconCodePoint: Icons.movie.codePoint,
    colorValue: Colors.purple.value,
    type: TransactionType.expense,
  ),

  CategoryModel(
    id: null,
    name: 'Salário',
    iconCodePoint: Icons.attach_money.codePoint,
    colorValue: Colors.green.value,
    type: TransactionType.income,
  ),

  CategoryModel(
    id: null,
    name: 'Investimentos',
    iconCodePoint: Icons.trending_up.codePoint,
    colorValue: Colors.teal.value,
    type: TransactionType.income,
  ),
];
