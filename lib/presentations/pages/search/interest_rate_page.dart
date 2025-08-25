import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';

class InterestRatePage extends StatelessWidget {
  const InterestRatePage({super.key});

  @override
  Widget build(BuildContext context) {
    // dummy data
    final List<Map<String, String>> rates = [
      {"kind": "Individual customers", "deposit": "1m", "rate": "4.50%"},
      {"kind": "Corporate customers", "deposit": "2m", "rate": "5.50%"},
      {"kind": "Individual customers", "deposit": "1m", "rate": "4.50%"},
      {"kind": "Corporate customers", "deposit": "6m", "rate": "2.50%"},
      {"kind": "Individual customers", "deposit": "1m", "rate": "4.50%"},
      {"kind": "Corporate customers", "deposit": "8m", "rate": "6.50%"},
      {"kind": "Individual customers", "deposit": "1m", "rate": "4.50%"},
      {"kind": "Individual customers", "deposit": "1m", "rate": "4.50%"},
      {"kind": "Corporate customers", "deposit": "7m", "rate": "6.80%"},
      {"kind": "Individual customers", "deposit": "12m", "rate": "5.90%"},
      {"kind": "Individual customers", "deposit": "1m", "rate": "4.50%"},
      {"kind": "Corporate customers", "deposit": "2m", "rate": "5.50%"},
      {"kind": "Individual customers", "deposit": "3m", "rate": "3.20%"},
      {"kind": "Corporate customers", "deposit": "4m", "rate": "6.80%"},
      {"kind": "Individual customers", "deposit": "5m", "rate": "4.10%"},
      {"kind": "Corporate customers", "deposit": "6m", "rate": "2.50%"},
      {"kind": "Individual customers", "deposit": "7m", "rate": "5.90%"},
      {"kind": "Corporate customers", "deposit": "8m", "rate": "6.50%"},
      {"kind": "Individual customers", "deposit": "9m", "rate": "4.70%"},
      {"kind": "Corporate customers", "deposit": "10m", "rate": "5.30%"},
      {"kind": "Individual customers", "deposit": "11m", "rate": "6.20%"},
      {"kind": "Corporate customers", "deposit": "12m", "rate": "5.10%"},
      {"kind": "Individual customers", "deposit": "1m", "rate": "4.60%"},
      {"kind": "Corporate customers", "deposit": "2m", "rate": "6.10%"},
      {"kind": "Individual customers", "deposit": "3m", "rate": "5.40%"},
      {"kind": "Corporate customers", "deposit": "4m", "rate": "2.90%"},
      {"kind": "Individual customers", "deposit": "5m", "rate": "4.20%"},
      {"kind": "Corporate customers", "deposit": "6m", "rate": "7.10%"},
      {"kind": "Individual customers", "deposit": "7m", "rate": "3.80%"},
      {"kind": "Corporate customers", "deposit": "8m", "rate": "5.70%"},
      {"kind": "Individual customers", "deposit": "9m", "rate": "4.30%"},
      {"kind": "Corporate customers", "deposit": "10m", "rate": "6.20%"},
      {"kind": "Individual customers", "deposit": "11m", "rate": "5.00%"},
      {"kind": "Corporate customers", "deposit": "12m", "rate": "4.80%"},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.go(AppRoutes.home),
        ),
        title: Text("Interest rate", style: AppTextStyles.title2),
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
                    "Interest kind",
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
                        "Deposit",
                        style: AppTextStyles.title3.copyWith(
                          color: AppColors.neutral600,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 80,
                      child: Text(
                        "Rate",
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
                        // Interest kind
                        SizedBox(
                          width: 180,
                          child: Text(
                            item["kind"]!,
                            style: AppTextStyles.title3.copyWith(
                              color: AppColors.neutral700,
                            ),
                          ),
                        ),
                        // Deposit + Rate
                        Row(
                          children: [
                            SizedBox(
                              width: 80,
                              child: Text(
                                item["deposit"]!,
                                style: AppTextStyles.title3.copyWith(
                                  color: AppColors.neutral700,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 80,
                              child: Text(
                                item["rate"]!,
                                style: AppTextStyles.title3.copyWith(
                                  color: AppColors.primaryDark,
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
