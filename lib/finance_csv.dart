import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:intl/intl.dart';

import 'finance_operation.dart';

Future<void> shareFinanceCsv(List<FinanceOperation> operations) async {
  final dateFormat = DateFormat('dd.MM.yyyy');
  final rows = <List<dynamic>>[
    ['Дата', 'Тип', 'Сумма', 'Категория', 'Описание'],
    ...operations.map(
      (item) => [
        dateFormat.format(item.date),
        item.type.label,
        item.amount,
        item.category,
        item.description,
      ],
    ),
  ];

  final csvText = const ListToCsvConverter().convert(rows);

  final directory = await getTemporaryDirectory();

  final file = File('${directory.path}/finance_journal.csv');

  await file.writeAsString('\uFEFF$csvText');

  await SharePlus.instance.share(
    ShareParams(files: [XFile(file.path)], text: 'Мой финансовый журнал'),
  );
}
