import 'package:flutter/material.dart';
import 'package:ibanking_flutter/core/themes/app_colors.dart';
import 'package:ibanking_flutter/core/themes/app_text_styles.dart';
import 'package:ibanking_flutter/routes/app_routes.dart';
import 'package:go_router/go_router.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              context.go(AppRoutes.home);
            },
          ),
          title: Text("Search", style: AppTextStyles.title2),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              cardSearch(
                title: "Branch",
                subTitle: "Search for branch",
                image: "assets/images/branch.png",
                onTap: () {
                  context.go(AppRoutes.branchPage);
                },
              ),
              const SizedBox(
                height: 20,
              ),
              cardSearch(
                title: "Interest rate",
                subTitle: "Search for interest rate",
                image: "assets/images/interest_rate.png",
                onTap: () {
                  context.push(AppRoutes.interestRatePage);
                },
              ),
              const SizedBox(
                height: 20,
              ),
              cardSearch(
                title: "Exchange rate",
                subTitle: "Search for exchange rate",
                image: "assets/images/exchange_rate.png",
                onTap: () {
                  context.push(AppRoutes.exchangeRatePage);
                },
              ),
              const SizedBox(
                height: 20,
              ),
              cardSearch(
                title: "Exchange",
                subTitle: "Exchange amount of money",
                image: "assets/images/exchange.png",
                onTap: () {},
              )
            ],
          ),
        ));
  }

  GestureDetector cardSearch({
    required String title,
    required String subTitle,
    required String image,
    void Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 110,
        padding: const EdgeInsets.all(15),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 0.4,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.title3),
                const SizedBox(height: 15),
                Text(subTitle, style: AppTextStyles.caption2),
              ],
            ),
            Image.asset(image, height: 100),
          ],
        ),
      ),
    );
  }
}
