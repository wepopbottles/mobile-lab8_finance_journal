import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'finance_state.dart';

class StatisticsScreen extends StatelessWidget {
  final FinanceState state;
  final String currency;

  const StatisticsScreen({
    super.key,
    required this.state,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Статистика')),
      body: AnimatedBuilder(
        animation: state,
        builder: (context, child) {
          final totals = state.totals;
          final expenses = totals.expenseByCategory;
          final total = totals.expense;

          if (expenses.isEmpty) {
            return const Center(child: Text('За этот месяц расходов пока нет'));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Расходы за месяц'),
                      const SizedBox(height: 8),
                      Text(
                        '${NumberFormat('#,##0.00', 'ru').format(total)} $currency',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'По категориям',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              ...expenses.entries.map((entry) {
                final percent = total == 0 ? 0.0 : entry.value / total;

                return Card(
                  child: ListTile(
                    title: Text(entry.key),
                    subtitle: LinearProgressIndicator(value: percent),
                    trailing: Text(
                      '${NumberFormat('#,##0.00', 'ru').format(entry.value)} $currency',
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
