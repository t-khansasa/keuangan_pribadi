import 'package:flutter/material.dart';
import '../data/transaction_data.dart';
import '../models/transaction_model.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  bool isIncome = true;

  
  void saveTransaction() {
    if (titleController.text.isEmpty || amountController.text.isEmpty) return;

    final amount = int.tryParse(amountController.text);
    if (amount == null || amount <= 0) return;

    addTransaction(
      TransactionModel(
        title: titleController.text,
        amount: amount,
        isIncome: isIncome,
        category: '', // akan ditentukan otomatis
        date: DateTime.now(),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Judul'),
            ),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Jumlah'),
            ),
            SwitchListTile(
              title: Text(isIncome ? 'Income' : 'Expense'),
              value: isIncome,
              onChanged: (value) {
                setState(() {
                  isIncome = value;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveTransaction,
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
