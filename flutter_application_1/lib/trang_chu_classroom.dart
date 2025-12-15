import 'package:flutter/material.dart';

class TrangChuClassroom extends StatelessWidget {
  const TrangChuClassroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              _buildCourseCard(
                title: 'XML và ứng dụng - Nhóm 1',
                year: '2025-2026, LTH446403.004',
                students: '68 học viên',
                color: Colors.blueGrey[800]!,
                imageAsset: 'images/anhHoGuom.jpg',
              ),
              const SizedBox(height: 16),
              _buildCourseCard(
                title: 'Lập trình ứng dụng cho các thiết bị di động',
                year: '2025-2026, LTH446403.004',
                students: '53 học viên',
                color: Colors.blueGrey,
                imageAsset: 'images/anhHaLong.jpg',
              ),
              const SizedBox(height: 16),
              _buildCourseCard(
                title: 'Lập trình ứng dụng cho các thiết bị di động',
                year: '2025-2026, LTH446403.004',
                students: '52 học viên',
                color: Colors.blueGrey[400]!,
                imageAsset: 'images/anhHoGuom.jpg',
              ),
              const SizedBox(height: 16),
              _buildCourseCard(
                title: 'Lập trình ứng dụng cho các thiết bị di động',
                year: '2025-2026, LTH446403.004',
                students: '60 học viên',
                color: Colors.blueGrey[400]!,
                imageAsset: 'images/anhHaLong.jpg',
              ),
              const SizedBox(height: 16),
              _buildCourseCard(
                title: 'Lập trình ứng dụng cho các thiết bị di động',
                year: '2025-2026, LTH446403.004',
                students: '52 học viên',
                color: Colors.blueGrey[400]!,
                imageAsset: 'images/anhHoGuom.jpg',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCourseCard({
    required String title,
    required String year,
    required String students,
    required Color color,
    String? imageAsset,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        image: imageAsset != null
            ? DecorationImage(
                image: AssetImage(imageAsset),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.4),
                  BlendMode.darken,
                ),
              )
            : null,
        color: imageAsset == null ? color : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  year,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  students,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert, color: Colors.white, size: 24),
        ],
      ),
    );
  }
}
