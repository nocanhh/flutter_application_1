import 'package:flutter/material.dart';

class CountApp extends StatefulWidget {
  const CountApp({super.key});

  @override
  State<CountApp> createState() => _CountAppState();
}

class _CountAppState extends State<CountApp> {
  int counter = 7; // Giá trị ban đầu như trong hình

  // Hàm tăng số
  void _increment() {
    setState(() {
      counter++;
    });
  }

  // Hàm giảm số
  void _decrement() {
    setState(() {
      counter--;
    });
  }

  // Hàm reset về 0
  void _reset() {
    setState(() {
      counter = 0;
    });
  }

  // Hàm xác định màu chữ dựa trên giá trị
  Color _getTextColor() {
    if (counter > 0) {
      return Colors.red; // Số dương - màu đỏ
    } else if (counter < 0) {
      return Colors.blue; // Số âm - màu xanh
    } else {
      return Colors.black; // Số 0 - màu đen
    }
  }

  Widget myBody() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: const Color.fromARGB(
        255,
        213,
        228,
        234,
      ), // Màu nền xanh nhạt như trong hình
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Text "Giá trị hiện tại:"
          const Text(
            "Giá trị hiện tại:",
            style: TextStyle(fontSize: 18, color: Colors.black87),
          ),
          const SizedBox(height: 20),

          // Hiển thị số với màu thay đổi
          Text(
            counter.toString(),
            style: TextStyle(
              fontSize: 120,
              fontWeight: FontWeight.bold,
              color: _getTextColor(),
            ),
          ),
          const SizedBox(height: 40),

          // Row chứa 3 nút
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Nút Giảm (màu đỏ)
              ElevatedButton(
                onPressed: _decrement,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.remove, size: 18),
                    SizedBox(width: 4),
                    Text("Giảm", style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),

              // Nút Đặt lại (màu xám)
              ElevatedButton(
                onPressed: _reset,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[600],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.refresh, size: 18),
                    SizedBox(width: 4),
                    Text("Đặt lại", style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),

              // Nút Tăng (màu xanh lá)
              ElevatedButton(
                onPressed: _increment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add, size: 18),
                    SizedBox(width: 4),
                    Text("Tăng", style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.calculate, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text(
              "Ứng dụng Đếm Số",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
        backgroundColor: Colors.blue[700],
      ),
      body: myBody(),
    );
  }
}
