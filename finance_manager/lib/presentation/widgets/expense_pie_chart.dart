import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:finance_manager/presentation/providers/category_expense_provider.dart';

class ExpensePieChart extends ConsumerWidget {
  const ExpensePieChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesByCategory = ref.watch(categoryExpenseProvider);
    final currencyFormatter = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    if (expensesByCategory.isEmpty) {
      return const SizedBox.shrink(); // sem despesas no mês, não mostra nada
    }

    final total = expensesByCategory.values.fold(0.0, (a, b) => a + b);

    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PieChart(
            PieChartData(
              sections: expensesByCategory.entries.map((entry) {
                final percent = (entry.value / total) * 100;
                return PieChartSectionData(
                  value: entry.value,
                  color: entry.key.color,
                  title: '${percent.toStringAsFixed(0)}%',
                  radius: 60,
                );
              }).toList(),
              sectionsSpace: 2,
              centerSpaceRadius: 30,
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Legenda
        ...expensesByCategory.entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              children: [
                Container(width: 12, height: 12, color: entry.key.color),
                const SizedBox(width: 8),
                Expanded(child: Text(entry.key.name)),
                Text(currencyFormatter.format(entry.value)),
              ],
            ),
          );
        }),
      ],
    );
  }
}