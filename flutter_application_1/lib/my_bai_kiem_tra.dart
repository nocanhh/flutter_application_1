import 'package:flutter/material.dart';
import 'package:flutter_application_1/bo_dem_thoi_gian.dart';
import 'package:flutter_application_1/change_color_app.dart';
import 'package:flutter_application_1/form_BMI.dart';
import 'package:flutter_application_1/form_gui_phan_hoi.dart';
import 'package:flutter_application_1/form_login.dart';
import 'package:flutter_application_1/form_register.dart';
import 'package:flutter_application_1/guide_to_layout.dart';
import 'package:flutter_application_1/my_classroom.dart';
import 'package:flutter_application_1/my_home_page.dart';
import 'package:flutter_application_1/my_newpaper_show_details.dart';
import 'package:flutter_application_1/my_place.dart';
import 'package:flutter_application_1/my_product.dart';
import 'package:flutter_application_1/trang_chu_classroom.dart';
import 'package:flutter_application_1/ung_dung_dem_so.dart';

class MyBaiKiemTra extends StatefulWidget {
  const MyBaiKiemTra({Key? key}) : super(key: key);

  @override
  State<MyBaiKiemTra> createState() => _MyBaiKiemTraState();
}

class _MyBaiKiemTraState extends State<MyBaiKiemTra> {
  int _selectedIndex = 0;

  // Danh sách các trang đã làm
  final List<Map<String, dynamic>> _pages = [
    {
      'title': 'Hello World',
      'subtitle': 'Trang chủ',
      'page': const MyHomePage(),
    },
    {
      'title': 'MyClassroom',
      'subtitle': 'Classroom',
      'page': const MyClassroom(),
    },
    {
      'title': 'Trang chủ Classroom',
      'subtitle': 'Trang chủ Classroom',
      'page': const TrangChuClassroom(),
    },
    {'title': 'MyPlace', 'subtitle': 'Địa điểm', 'page': const MyPlace()},
    {
      'title': 'Guide to Layout',
      'subtitle': 'Flutter Layout Guide',
      'page': const GuideToLayout(),
    },
    {
      'title': 'ChangeColorApp',
      'subtitle': 'Đổi màu ứng dụng',
      'page': MychangeColorApp(),
    },
    {'title': 'CountApp', 'subtitle': 'Counter App', 'page': const CountApp()},
    {
      'title': 'BoDemThoiGian',
      'subtitle': 'Timer',
      'page': const BoDemThoiGian(),
    },
    {'title': 'FormBMI', 'subtitle': 'BMI Calculator', 'page': const FormBMI()},
    {
      'title': 'FormRegisterPage',
      'subtitle': 'Form đăng ký',
      'page': const FormRegisterPage(),
    },
    {
      'title': 'FormLoginPage',
      'subtitle': 'Form đăng nhập',
      'page': const FormLoginPage(),
    },
    {
      'title': 'MyProduct',
      'subtitle': 'Product API',
      'page': const MyProduct(),
    },
    {
      'title': 'MyNewspaperShowDetails',
      'subtitle': 'News API',
      'page': const MyNewspaperShowDetails(),
    },
    {
      'title': 'FormLogin and Profile',
      'subtitle': 'Authentication',
      'page': const FormLoginPage(),
    },
    {
      'title': 'FormGuiPhanHoi',
      'subtitle': 'Feedback Form',
      'page': const FormGuiPhanHoi(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header (Global) - Full width pink bar
          Container(
            height: 70,
            decoration: BoxDecoration(
              color: Color(0xFFF48FB1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                // Left: Flutter Exercises (sidebar width)
                Container(
                  width: 250,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Flutter Exercises',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                // Right: Page title (content area)
                Expanded(
                  child: Center(
                    child: Text(
                      _pages[_selectedIndex]['title'],
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Body - Sidebar + Content
          Expanded(
            child: Row(
              children: [
                // Sidebar
                Container(
                  width: 250,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    border: Border(
                      right: BorderSide(color: Colors.grey[300]!, width: 1),
                    ),
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    itemCount: _pages.length,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedIndex == index;
                      return InkWell(
                        onTap: () {
                          setState(() {
                            _selectedIndex = index;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Color(0xFFF48FB1).withOpacity(0.1)
                                : Colors.transparent,
                            border: Border(
                              left: BorderSide(
                                color: isSelected
                                    ? Color(0xFFF48FB1)
                                    : Colors.transparent,
                                width: 3,
                              ),
                            ),
                          ),
                          child: Text(
                            _pages[index]['title'],
                            style: TextStyle(
                              fontSize: 14,
                              color: isSelected
                                  ? Color(0xFFF48FB1)
                                  : Colors.grey[700],
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Main content area
                Expanded(
                  child: Container(
                    color: Colors.grey[50],
                    child: Center(
                      child: Container(
                        constraints: BoxConstraints(maxWidth: 800),
                        child: _pages[_selectedIndex]['page'],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
