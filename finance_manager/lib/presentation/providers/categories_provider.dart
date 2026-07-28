import 'package:finance_manager/data/database_helper.dart';
import 'package:finance_manager/data/models/category_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final categoriesProvider = FutureProvider<List<CategoryModel>>((ref) async {
  return DatabaseHelper.instance.getCategories();
});
