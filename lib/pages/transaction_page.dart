import 'package:flutter/material.dart';
import '../data/transaction_data.dart';
import 'add_transaction_page.dart';

class TransactionPage extends StatefulWidget {
  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaksi'),
        backgroundColor: const Color(0xFFE4118C),
      ),
      body: ListView.builder(
        itemCount: transactionList.length,
        itemBuilder: (context, index) {
          final tx = transactionList[index];
          return ListTile(
            title: Text(tx.title),
            subtitle: Text(tx.isIncome ? 'Income' : 'Expense'),
            trailing: Text(
              'Rp ${tx.amount}',
              style: TextStyle(
                color: tx.isIncome ? Colors.green : Colors.red,
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTransactionPage()),
          );
          setState(() {}); // refresh setelah tambah
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
