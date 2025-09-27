import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/Transactions.dart';
import 'TransactionView.dart'; // Thêm thư viện intl để định dạng ngày tháng và tiền tệ

// Giả sử bạn có một file Transaction.dart như đã cung cấp


class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Dữ liệu mẫu - Trong ứng dụng thực tế, bạn sẽ lấy dữ liệu này từ database hoặc API
  final List<Transaction> transactions = [
    Transaction(id: 'Tháng 1', amount: 500000, date: DateTime.now(), type: 'income'),
    Transaction(id: 'Tháng 2', amount: 75000, date: DateTime.now().subtract(const Duration(days: 1)), type: 'expense'),
    Transaction(id: 'Tháng 3', amount: 120000, date: DateTime.now().subtract(const Duration(days: 3)), type: 'expense'),
    Transaction(id: 'Tháng 4', amount: 2000000, date: DateTime.now().subtract(const Duration(days: 8)), type: 'income'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản Lý Thu Chi'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Hôm Nay'),
            Tab(text: 'Tuần Này'),
            Tab(text: 'Tháng Này'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Widget hiển thị giao dịch theo ngày
          TransactionView(transactions: transactions, filterType: 'day'),
          // Widget hiển thị giao dịch theo tuần
          TransactionView(transactions: transactions, filterType: 'week'),
          // Widget hiển thị giao dịch theo tháng
          TransactionView(transactions: transactions, filterType: 'month'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Mở màn hình thêm giao dịch mới
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
