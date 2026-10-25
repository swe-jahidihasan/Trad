import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class MembershipPackagesScreen extends StatelessWidget {
  const MembershipPackagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> package = [
      {
        "packageTitle": "1. Free Trail",
        "days": "7 Days Free Trail",
        "price": "\$0",
        "time": "Free plan for all users",
        "point": "No point need",
        "color": UColors.blue,
      },
      {
        "packageTitle": "2. Gold Membership",
        "days": "7 Days Free Trail",
        "price": "\$0",
        "time": "Free plan for all users",
        "point": "From 0-20,000 points",
        "color": UColors.gold,
      },
      {
        "packageTitle": "3. Platinum Membership",
        "days": "7 Days Free Trail",
        "price": "\$0",
        "time": "Free plan for all users",
        "point": "From 100-10,000 points",
        "color": UColors.warning,
      },
      {
        "packageTitle": "4. Diamond Membership",
        "days": "7 Days Free Trail",
        "price": "\$0",
        "time": "Free plan for all users",
        "point": "From 0-20,000 points",
        "color": UColors.yellow,
      },
    ];

    return Scaffold(
      appBar: CustomAppBar(
        appBarContent: AppStrings.membershipPackages,
        onTap: () {
          AppRouter.pushNamed('homeScreen');
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            children: List.generate(package.length, (index) {
              final item = package[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: item["packageTitle"],
                    style: context.tt.titleLarge,
                  ),
                  GestureDetector(
                    onTap: (){
                      AppRouter.pushNamed('membershipDetailsScreen');
                    },
                    child: Container(
                      height: 140,
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.symmetric(
                        vertical: 16.h,
                        horizontal: 16.h,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: item["color"],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomText(
                            text: item["days"],
                            style: context.tt.titleLarge?.copyWith(
                              color: UColors.white50,
                            ),
                          ),
                          USizes.spaceBtwItemsS.verticalSpace,
                          CustomText(
                            text: item["price"],
                            style: context.tt.headlineMedium?.copyWith(
                              color: UColors.white50,
                            ),
                          ),
                          USizes.spaceBtwItemsS.verticalSpace,
                          CustomText(
                            text: item["time"],
                            style: context.tt.bodyLarge?.copyWith(
                              color: UColors.white50,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: CustomText(
                      text: item["point"],
                      style: context.tt.bodyLarge,
                    ),
                  ),
                  USizes.spaceBtwItems.verticalSpace,
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
