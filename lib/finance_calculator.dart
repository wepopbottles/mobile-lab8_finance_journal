import 'finance_operation.dart';

class FinanceTotals {
  double income = 0;
  double expense = 0;
  final expenseByCategory = <String, double>{};

  FinanceTotals(List<FinanceOperation> operations) {
    for (final operation in operations) {
      if (operation.type == OperationType.income) {
        income += operation.amount;
      } else {
        expense += operation.amount;
        final category = operation.category;
        expenseByCategory[category] =
            (expenseByCategory[category] ?? 0) + operation.amount;
      }
    }
  }

  double get balance => income - expense;
}
