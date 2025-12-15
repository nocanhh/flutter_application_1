import 'dart:async';
import 'package:flutter/material.dart';

class BoDemThoiGian extends StatefulWidget {
  const BoDemThoiGian({super.key});

  @override
  State<BoDemThoiGian> createState() => _BoDemThoiGianState();
}

class _BoDemThoiGianState extends State<BoDemThoiGian> {
  final TextEditingController _controller = TextEditingController();
  Timer? _timer;
  int _secondsLeft = 0;
  bool _isRunning = false;
  bool _isFinished = false;

  @override
  void initState() {
    super.initState();
    _controller.text = "100"; // Giá trị mặc định như trong hình
  }

  @override
  void dispose() {
    _timer?.cancel(); // Hủy Timer để tránh rò ri bộ nhớ
    _controller.dispose();
    super.dispose();
  }

  // Hàm bắt đầu đếm ngược
  void _startCountdown() {
    final inputSeconds = int.tryParse(_controller.text);
    if (inputSeconds == null || inputSeconds <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập số giây hợp lệ!')),
      );
      return;
    }

    setState(() {
      _secondsLeft = inputSeconds;
      _isRunning = true;
      _isFinished = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsLeft > 0) {
          _secondsLeft--;
        } else {
          _isRunning = false;
          _isFinished = true;
          timer.cancel();
          // Hiển thị thông báo "Hết thời gian!"
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Hết thời gian!'),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 3),
            ),
          );
        }
      });
    });
  }

  // Hàm đặt lại
  void _reset() {
    _timer?.cancel();
    setState(() {
      _secondsLeft = 0;
      _isRunning = false;
      _isFinished = false;
    });
  }

  // Chuyển đổi giây thành định dạng MM:SS
  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  Widget myBody() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.lightBlue[100], // Màu nền xanh nhạt như trong hình
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text "Nhập số giây cần đếm:"
            const Text(
              "Nhập số giây cần đếm:",
              style: TextStyle(
                fontSize: 18,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),

            // TextField để nhập số giây
            Container(
              width: 200,
              child: TextField(
                controller: _controller,
                enabled: !_isRunning, // Vô hiệu hóa khi đang chạy
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Hiển thị thời gian đếm ngược (MM:SS)
            Text(
              _formatTime(_secondsLeft),
              style: TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: _isFinished
                    ? Colors.red
                    : _isRunning
                    ? Colors.green
                    : Colors.black54,
              ),
            ),
            const SizedBox(height: 40),

            // Row chứa 2 nút
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Nút Bắt đầu
                ElevatedButton(
                  onPressed: _isRunning ? null : _startCountdown,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isRunning ? Colors.grey : Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.play_arrow, size: 18),
                      SizedBox(width: 6),
                      Text("Bắt đầu", style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ),

                // Nút Đặt lại
                ElevatedButton(
                  onPressed: _reset,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[600],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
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
                      SizedBox(width: 6),
                      Text("Đặt lại", style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.timer, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text(
              "Bộ đếm thời gian",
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
