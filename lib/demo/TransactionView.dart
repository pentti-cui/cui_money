import 'package:flutter/cupertino.dart';

import 'SummaryCard.dart';
import 'TransactionItem.dart';
import '../models/Transactions.dart';

class TransactionView extends StatelessWidget {
  final List<Transaction> transactions;
  final String filterType; // 'day', 'week', 'month'

  const TransactionView({
    Key? key,
    required this.transactions,
    required this.filterType,}) : super(key: key);

  List<Transaction> _getFilteredTransactions() {
    final now = DateTime.now();
    if (filterType == 'day') {
      return transactions.where((tx) => tx.date.day == now.day && tx.date.month == now.month && tx.date.year == now.year).toList();
    } else if (filterType == 'week') {
      final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      final endOfWeek = startOfWeek.add(const Duration(days: 6));
      return transactions.where((tx) => tx.date.isAfter(startOfWeek) && tx.date.isBefore(endOfWeek)).toList();
    } else if (filterType == 'month') {
      return transactions.where((tx) => tx.date.month == now.month && tx.date.year == now.year).toList();
    }
    return [];
  }

  @override
  Widget build(BuildContext context) {
    final filteredTransactions = _getFilteredTransactions();
    final double totalIncome = filteredTransactions
        .where((tx) => tx.type == 'income')
        .fold(0, (sum, item) => sum + item.amount);
    final double totalExpense = filteredTransactions
        .where((tx) => tx.type == 'expense')
        .fold(0, (sum, item) => sum + item.amount);
    final double balance = totalIncome - totalExpense;

    return Column(
      children: [
        // Widget hiển thị tổng quan thu, chi và số dư
        SummaryCard(
          totalIncome: totalIncome,
          totalExpense: totalExpense,
          balance: balance,
        ),
        // Danh sách các giao dịch
        Expanded(
          child: ListView.builder(
            itemCount: filteredTransactions.length,
            itemBuilder: (ctx, index) {
              return TransactionItem(transaction: filteredTransactions[index]);
            },
          ),
        ),
      ],
    );
  }
}
