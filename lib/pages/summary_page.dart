import 'package:flutter/material.dart';
import '../data/summary_data.dart';

class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final summary = summaryByMonth();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Summary'),
        backgroundColor: const Color(0xFFE4118C),
      ),
      body: summary.isEmpty
          ? const Center(
              child: Text('Belum ada transaksi'),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: summary.entries.map((entry) {
                final income = entry.value['income']!;
                final expense = entry.value['expense']!;
                final balance = income - expense;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text('Bulan ${entry.key}'),
                    subtitle: Text(
                      'Income: Rp $income\nExpense: Rp $expense',
                    ),
                    trailing: Text(
                      'Rp $balance',
                      style: TextStyle(
                        color:
                            balance >= 0 ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
    );
  }
}
