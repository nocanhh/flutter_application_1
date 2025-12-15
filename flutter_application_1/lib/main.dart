import 'package:flutter/material.dart';
import 'package:flutter_application_1/guide_to_layout.dart';
import 'package:flutter_application_1/my_bai_kiem_tra.dart';
import 'package:flutter_application_1/my_newpaper_show_details.dart';

void main() {
  runApp(const MyApp());
}

//stl nhan enter
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const MyBaiKiemTra());
  }
}
