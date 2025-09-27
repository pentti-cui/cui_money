import 'package:flutter/material.dart';
import 'demo/HomePage.dart'; // 1. Import file HomePage.dart của bạn

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quản Lý Thu Chi',
      theme: ThemeData(
        primarySwatch: Colors.blue, // Bạn có thể thay đổi màu chủ đạo ở đây
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false, // Tùy chọn: Ẩn banner "Debug"
      home: const HomePage(), // 2. Đặt HomePage làm màn hình chính
    );
  }
}
