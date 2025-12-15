import "package:flutter/material.dart";

class GuideToLayout extends StatelessWidget {
  const GuideToLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- 1. Header Icons ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.notifications_none,
                        color: Colors.black,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.settings_outlined,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // --- 2. Greeting Text ---
                const Text(
                  'Welcome,',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
                const Text(
                  'Charlie',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 25),

                // --- 3. Search Bar ---
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Colors.grey[400]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                    filled: true,
                    fillColor: Colors.grey[100],
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: const BorderSide(
                        color: Colors.blue,
                        width: 1.5,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // --- 4. Section Title ---
                const Text(
                  'Saved Places',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),

                // --- 5. Staggered Image Grid (Lưới ảnh so le) ---
                // --- 5. Staggered Image Grid (Lưới ảnh so le) ---
                Column(
                  children: [
                    // Hàng 1
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Ảnh 1: Sửa thành thấp (160) để tạo hiệu ứng so le
                        _buildImageCard(
                          height: 220, // 👈 SỬA Ở ĐÂY
                          imageAsset: "images/anhHaLong.jpg",
                        ),
                        const SizedBox(width: 15),
                        // Ảnh 2: Giữ nguyên cao (220)
                        _buildImageCard(
                          height: 220,
                          imageAsset: "images/anhHoGuom.jpg",
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),

                    // Hàng 2
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Ảnh 3: Giữ nguyên cao (220)
                        _buildImageCard(
                          height: 220,
                          imageAsset: "images/chuaBaiDinh.jpg",
                        ),
                        const SizedBox(width: 15),
                        // Ảnh 4: Sửa thành thấp (160)
                        _buildImageCard(
                          height: 220, // 👈 SỬA Ở ĐÂY
                          imageAsset: "images/MuCangChai.jpg",
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Helper Widget: Không thay đổi ---
  Widget _buildImageCard({required String imageAsset, required double height}) {
    return Expanded(
      child: Container(
        height: height, // Chiều cao được truyền vào sẽ quyết định kích thước
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          // Bỏ comment nếu muốn có bóng đổ nhẹ
          /*
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
          */
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            imageAsset,
            fit: BoxFit.cover,
            // Nếu đường dẫn ảnh sai, nó sẽ hiện icon báo lỗi
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey[300],
                height: height,
                child: const Center(
                  child: Icon(Icons.broken_image, color: Colors.grey),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
