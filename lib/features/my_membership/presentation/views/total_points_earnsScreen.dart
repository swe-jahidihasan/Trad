import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class TotalPointsEarnsScreen extends StatelessWidget {
  const TotalPointsEarnsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> swapHistory = [
      {
        "title": "Earned 25 swap points",
        "date": "2/5/2026",
        "points": "+25638 Points",
      },
      {
        "title": "Earned 25 swap points",
        "date": "2/5/2026",
        "points": "+25638 Points",
      },
      {
        "title": "Earned 25 swap points",
        "date": "2/5/2026",
        "points": "+25638 Points",
      },
      {
        "title": "Earned 25 swap points",
        "date": "2/5/2026",
        "points": "+25638 Points",
      },
    ];

    return Scaffold(
      appBar: CustomAppBar(onTap: () {
        AppRouter.pop();
      }, appBarContent: AppStrings.pointsEarn),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: UColors.white200,
                  border: Border.all(color: UColors.gray200),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      text: AppStrings.totalPointsEarn,
                      style: context.tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    CustomText(
                      text: "22,850",
                      style: context.tt.titleLarge?.copyWith(
                        color: UColors.primary,
                      ),
                    ),
                  ],
                ),
              ),

              USizes.spaceBtwItems.verticalSpace,
              CustomText(
                text: AppStrings.totalPointsEarn,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: swapHistory.length,
                separatorBuilder: (context, index) => const Divider(
                  height: 1,
                  thickness: 0.5,
                  color: Colors.grey,
                ),
                itemBuilder: (context, index) {
                  final item = swapHistory[index];
                  return ListTile(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 2.h,
                    ),
                    title: Text(
                      item["title"],
                      style: context.tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    subtitle: Text(item["date"], style: context.tt.bodyLarge),
                    trailing: Text(item["points"], style: context.tt.bodyLarge),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
