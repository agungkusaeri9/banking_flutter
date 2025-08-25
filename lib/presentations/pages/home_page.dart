import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_images.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/presentations/widgets/custom_bottom_nav.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            color: AppColors.primaryDark,
          ),

          Positioned.fill(
            top: 150,
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.neutral0,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
                  child: Column(
                    children: [
                      bankCard(),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 3,
                        children: [
                          categoryCard(
                              title: "Account and Card",
                              image: AppImages.wallet,
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return const AlertDialog(
                                      title: Text("Account and Card"),
                                      content: Text(
                                          "Ini isi dialog untuk Account and Card."),
                                    );
                                  },
                                );
                              }),
                          categoryCard(
                              title: "Transfer", image: AppImages.transfer),
                          categoryCard(
                              title: "Withdraw", image: AppImages.withdraw),
                          categoryCard(
                              title: "Mobile prepaid",
                              image: AppImages.mobilePrepaid),
                          categoryCard(
                              title: "Pay the bill",
                              image: AppImages.payTheBil),
                          categoryCard(
                              title: "Save online",
                              image: AppImages.saveOnline),
                          categoryCard(
                              title: "Credit card",
                              image: AppImages.creditCard),
                          categoryCard(
                              title: "Transaction report",
                              image: AppImages.transactionReport),
                          categoryCard(
                              title: "Beneficiary",
                              image: AppImages.beneficiary),
                        ],
                      ),
                    ],
                  ),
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
      // bottomNavigationBar: const CustomBottomNav(),
    );
  }

  Row categoryCard({
    required String title,
    required String image,
    void Function()? onTap,
  }) {
    return Row(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 100,
            width: 100,
            padding: const EdgeInsets.all(4.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                    color: AppColors.neutral200,
                    blurRadius: 0.1,
                    spreadRadius: 0.002),
              ],
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    image,
                    height: 28,
                    width: 28,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    title,
                    style: AppTextStyles.caption2,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Container bankCard() {
    return Container(
      height: 221,
      width: 327,
      decoration: BoxDecoration(
        color: AppColors.neutral0,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
              color: AppColors.neutral200, blurRadius: 2.0, spreadRadius: 1.0),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "John Smith",
              style: GoogleFonts.poppins(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              "Amazon Platinium",
              style: GoogleFonts.poppins(
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Row(
              children: [
                Text(
                  "4756",
                  style: AppTextStyles.body2,
                ),
                const SizedBox(
                  width: 20,
                ),
                iconHiden(),
                const SizedBox(
                  width: 20,
                ),
                iconHiden(),
                const SizedBox(
                  width: 20,
                ),
                Text(
                  "4756",
                  style: AppTextStyles.body2,
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              "\$3.469.52",
              style: AppTextStyles.title2,
            ),
          ],
        ),
      ),
    );
  }

  Row iconHiden() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 4,
          backgroundColor: AppColors.neutral900,
        ),
        SizedBox(width: 10),
        CircleAvatar(
          radius: 4,
          backgroundColor: AppColors.neutral900,
        ),
        SizedBox(width: 10),
        CircleAvatar(
          radius: 4,
          backgroundColor: AppColors.neutral900,
        ),
      ],
    );
  }
}
