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

  // Build navigation menu items
  Widget _buildMenuItem(int index, {bool inDrawer = false}) {
    final isSelected = _selectedIndex == index;
    return ListTile(
      leading: Icon(
        _getIconForPage(index),
        color: isSelected ? const Color(0xFFF48FB1) : Colors.grey[600],
      ),
      title: Text(
        _pages[index]['title'],
        style: TextStyle(
          fontSize: 14,
          color: isSelected ? const Color(0xFFF48FB1) : Colors.grey[800],
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      subtitle: Text(
        _pages[index]['subtitle'],
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
      selected: isSelected,
      selectedTileColor: const Color(0xFFF48FB1).withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: isSelected ? const Color(0xFFF48FB1) : Colors.transparent,
          width: 2,
        ),
      ),
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
        if (inDrawer) {
          Navigator.pop(context); // Close drawer on mobile
        }
      },
    );
  }

  // Get icon for each page
  IconData _getIconForPage(int index) {
    switch (index) {
      case 0:
        return Icons.home;
      case 1:
      case 2:
        return Icons.school;
      case 3:
        return Icons.place;
      case 4:
        return Icons.grid_view;
      case 5:
        return Icons.color_lens;
      case 6:
        return Icons.add_circle_outline;
      case 7:
        return Icons.timer;
      case 8:
        return Icons.monitor_weight;
      case 9:
      case 10:
        return Icons.login;
      case 11:
        return Icons.shopping_bag;
      case 12:
        return Icons.article;
      case 13:
        return Icons.account_circle;
      case 14:
        return Icons.feedback;
      default:
        return Icons.apps;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 768;

    return Scaffold(
      appBar: AppBar(
        elevation: 4,
        backgroundColor: const Color(0xFFF48FB1),
        title: Row(
          children: [
            const Icon(Icons.flutter_dash, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _pages[_selectedIndex]['title'],
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        leading: isDesktop
            ? null
            : null, // Let Scaffold handle the drawer icon automatically
      ),
      drawer: !isDesktop
          ? Drawer(
              child: Column(
                children: [
                  // Drawer header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFFF48FB1), Color(0xFFEC407A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.flutter_dash,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Flutter Exercises',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_pages.length} bài tập',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Menu items
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 8,
                      ),
                      itemCount: _pages.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: _buildMenuItem(index, inDrawer: true),
                        );
                      },
                    ),
                  ),
                ],
              ),
            )
          : null,
      body: isDesktop
          ? Row(
              children: [
                // Desktop sidebar
                Container(
                  width: 280,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(2, 0),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFF48FB1), Color(0xFFEC407A)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.flutter_dash,
                              size: 50,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Flutter Exercises',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '${_pages.length} bài tập',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 8,
                          ),
                          itemCount: _pages.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: _buildMenuItem(index),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                // Main content
                Expanded(
                  child: Container(
                    color: Colors.grey[50],
                    child: Center(
                      child: Container(
                        constraints: const BoxConstraints(maxWidth: 1200),
                        child: _pages[_selectedIndex]['page'],
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Container(
              color: Colors.grey[50],
              child: SafeArea(child: _pages[_selectedIndex]['page']),
            ),
    );
  }
}
