import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';

class ExchangeRatePage extends StatelessWidget {
  const ExchangeRatePage({super.key});

  @override
  Widget build(BuildContext context) {
    // dummy data
    final List<Map<String, String>> rates = [
      {
        "image": "assets/images/VN.png",
        "name": "Vietnam",
        "buy": "1.403",
        "sell": "1.746"
      },
      {
        "image": "assets/images/NI.png",
        "name": "Nicaragua",
        "buy": "9.123",
        "sell": "12.09"
      },
      {
        "image": "assets/images/KR.png",
        "name": "Korea",
        "buy": "9.123",
        "sell": "12.09"
      },
      {
        "image": "assets/images/RU.png",
        "name": "Rusia",
        "buy": "9.123",
        "sell": "12.09"
      },
      {
        "image": "assets/images/CN.png",
        "name": "China",
        "buy": "9.123",
        "sell": "12.09"
      },
      {
        "image": "assets/images/PT.png",
        "name": "Portuguese",
        "buy": "9.123",
        "sell": "12.09"
      },
      {
        "image": "assets/images/IN.png",
        "name": "India",
        "buy": "9.123",
        "sell": "12.09"
      },
      {
        "image": "assets/images/FR.png",
        "name": "France",
        "buy": "9.123",
        "sell": "12.09"
      },
      {
        "image": "assets/images/AT.png",
        "name": "Austria",
        "buy": "9.123",
        "sell": "12.09"
      },
      {
        "image": "assets/images/JP.png",
        "name": "Japan",
        "buy": "9.123",
        "sell": "12.09"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.go(AppRoutes.home),
        ),
        title: Text("Exchange rate", style: AppTextStyles.title2),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header table
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 180,
                  child: Text(
                    "Country",
                    style: AppTextStyles.title3.copyWith(
                      color: AppColors.neutral600,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Row(
                  children: [
                    SizedBox(
                      width: 80,
                      child: Text(
                        "Buy",
                        style: AppTextStyles.title3.copyWith(
                          color: AppColors.neutral600,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 80,
                      child: Text(
                        "Sell",
                        style: AppTextStyles.title3.copyWith(
                          color: AppColors.neutral600,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),

            // List isi table
            Expanded(
              child: ListView.separated(
                itemCount: rates.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = rates[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              item["image"]!,
                              width: 40,
                              height: 30,
                            ),
                            const SizedBox(width: 15),
                            Text("${item["name"]}",
                                style: AppTextStyles.title3),
                          ],
                        ),
                        // Deposit + Rate
                        Row(
                          children: [
                            SizedBox(
                              width: 80,
                              child: Text(
                                item["buy"]!,
                                style: AppTextStyles.title3.copyWith(
                                  color: AppColors.neutral900,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 80,
                              child: Text(
                                item["sell"]!,
                                style: AppTextStyles.title3.copyWith(
                                  color: AppColors.neutral900,
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
