import '../models/transaction_model.dart';
// import '../models/budget_model.dart';
import 'budget_data.dart';

List<TransactionModel> transactionList = [];

void addTransaction(TransactionModel tx) {
  final category = detectCategory(tx.title);

  final newTx = TransactionModel(
    title: tx.title,
    amount: tx.amount,
    isIncome: tx.isIncome,
    category: category,
    date: tx.date,
  );

  transactionList.add(newTx);

  if (!newTx.isIncome) {
    for (var budget in budgetList) {
      if (budget.category == newTx.category) {
        budget.spent += newTx.amount;
        break;
      }
    }
  }
}


Future<void> loadTransactions() async {
  // sementara kosong
}
int totalIncome() {
  return transactionList
      .where((tx) => tx.isIncome)
      .fold(0, (sum, tx) => sum + tx.amount);
}

int totalExpense() {
  return transactionList
      .where((tx) => !tx.isIncome)
      .fold(0, (sum, tx) => sum + tx.amount);
}

String detectCategory(String title) {
  final text = title.toLowerCase();

  if (text.contains('makan') ||
      text.contains('minum') ||
      text.contains('sarapan') ||
      text.contains('jajan')) {
    return 'Makan';
  }

  if (text.contains('transport') ||
      text.contains('bensin') ||
      text.contains('ojol') ||
      text.contains('angkot')) {
    return 'Transport';
  }

  if (text.contains('hiburan') ||
      text.contains('nonton') ||
      text.contains('game') ||
      text.contains('film')) {
    return 'Hiburan';
  }

  return 'Lainnya';
}
