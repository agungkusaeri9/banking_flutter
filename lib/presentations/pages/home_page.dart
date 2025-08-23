import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_images.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🔵 Background biru (header)
          Container(
            height: double.infinity, // tinggi header
            color: AppColors.primaryDark,
          ),

          /// 🟡 Container kuning full ke bawah dengan radius atas
          Positioned.fill(
            top: 150, // mulai dari bawah header biru
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      "Hello",
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ListView.builder(
                      shrinkWrap: true, // biar tinggi mengikuti isi
                      physics:
                          const NeverScrollableScrollPhysics(), // biar gak bentrok scroll
                      itemCount: 105,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Container(
                            height: 30,
                            width: double.infinity,
                            color: Colors.amber,
                          ),
                        );
                      },
                    )
                  ],
                ),
              ),
            ),
          ),

          /// 🔵 Konten header di atas biru
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 150,
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        AppImages.avatar,
                        height: 50,
                        width: 50,
                      ),
                      const SizedBox(width: 16),
                      Text(
                        "Hi, Push Puttichai",
                        style: AppTextStyles.body1.copyWith(
                          color: AppColors.neutral0,
                        ),
                      ),
                    ],
                  ),
                  Stack(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.notifications,
                          color: AppColors.neutral0,
                        ),
                        onPressed: () {},
                      ),
                      Positioned(
                        top: 8,
                        right: 10,
                        child: Container(
                          width: 16,
                          height: 18,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              "3",
                              style: GoogleFonts.poppins(
                                color: AppColors.neutral0,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
