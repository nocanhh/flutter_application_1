import 'dart:math';

import 'package:flutter/material.dart';

class MychangeColorApp extends StatefulWidget {
  MychangeColorApp({super.key});

  @override
  State<MychangeColorApp> createState() => _MychangeColorAppState();
}

class _MychangeColorAppState extends State<MychangeColorApp> {
  Color bgColor = Colors.purple;
  List<Color> ListColor = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.pink,
  ]; //Khoi tao 1 danh sach mau sac
  List<String> ListColorName = [
    "đỏ",
    "xanh dương",
    "xanh lá",
    "vàng",
    "cam",
    "tím",
    "hồng",
  ]; //Khoi tao 1 danh sach ten mau sac
  String CurrentColorName = "tím";

  void _changeColor() {
    var rand = Random();
    var numberRandom = rand.nextInt(ListColor.length);
    setState(() {
      bgColor = ListColor[numberRandom];
      CurrentColorName = ListColorName[numberRandom];
    });
  }

  Widget myBody() {
    return Container(
      decoration: BoxDecoration(color: bgColor),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Màu hiện tại:",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Text(
              CurrentColorName,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _changeColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Đổi màu ngẫu nhiên",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      bgColor = Colors.purple;
                      CurrentColorName = "tím";
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text("Đặt lại", style: TextStyle(fontSize: 16)),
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
        title: Text(
          "Ứng dụng đổi màu nền",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: myBody(),
    );
  }
}
