import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SummaryCard extends StatelessWidget {
  final double totalIncome;
  final double totalExpense;  final double balance;

  const SummaryCard({
    Key? key,
    required this.totalIncome,
    required this.totalExpense,
    required this.balance,
  }) : super(key: key);

  // Hàm định dạng tiền tệ
  String _formatCurrency(double amount) {
    final formatter = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');
    return formatter.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16.0),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Tổng thu:', style: TextStyle(fontSize: 16)),
                Text(
                  _formatCurrency(totalIncome),
                  style: const TextStyle(fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Tổng chi:', style: TextStyle(fontSize: 16)),
                Text(
                  _formatCurrency(totalExpense),
                  style: const TextStyle(fontSize: 16, color: Colors.red, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Số dư:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(
                  _formatCurrency(balance),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: balance >= 0 ? Colors.blue : Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
