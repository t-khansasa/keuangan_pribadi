import 'package:flutter/material.dart';
import '../data/budget_data.dart';

class BudgetPage extends StatelessWidget {
  const BudgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budgets'),
        backgroundColor: const Color(0xFFE4118C),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: budgetList.length,
        itemBuilder: (context, index) {
          final budget = budgetList[index];
          final remaining = budget.limit - budget.spent;
          final progress =
              budget.spent / budget.limit.clamp(1, budget.limit);

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    budget.category,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    color: progress >= 0.9 ? Colors.red : Colors.blue,
                    backgroundColor: Colors.grey.shade300,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rp ${budget.spent} / Rp ${budget.limit}',
                  ),
                  Text(
                    'Sisa: Rp $remaining',
                    style: TextStyle(
                      color: remaining < 0 ? Colors.red : Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
