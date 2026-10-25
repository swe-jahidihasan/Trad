import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class SwapHistoryScreen extends StatelessWidget {
  const SwapHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onTap: () {
          AppRouter.pop();
        },
        appBarContent: AppStrings.swapHistory,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: UColors.white200,
                  border: Border.all(color: UColors.gray200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(text: AppStrings.swappedWith,style: context.tt.titleLarge,),
                        CircleAvatar(
                          radius: 12.r,
                          backgroundColor: UColors.white600,
                          child: CustomImage(imageSrc: AppAssets.flag),
                        )
                      
                      ],
                    ),
                    USizes.spaceBtwItemsS.verticalSpace,
                    Row(
                      children: [
                        Container(
                          height: 40.h,
                          width: 40.w,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: UColors.primary,
                              width: 1,
                            ),
                          ),
                          child: Image.asset(AppAssets.kamal),
                        ),
                        5.horizontalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: "Kamal Mia",
                              style: context.tt.titleLarge?.copyWith(
                                color: UColors.primary,
                              ),
                            ),
                            Text("2/5/2026", style: context.tt.bodyLarge),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4.r),
                            border: Border.all(color: UColors.primary),
                          ),
                          child: CustomText(
                            text: AppStrings.review,
                            style: context.tt.bodyLarge?.copyWith(
                              color: UColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    USizes.spaceBtwItemsS.verticalSpace,
                    CustomText(text: "Swap Item", style: context.tt.titleLarge),

                    5.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "Samsung Galaxy G2",
                          style: context.tt.bodyLarge,
                        ),
                        Icon(
                          Icons.swap_horiz,
                          size: 18.sp,
                          color: UColors.primary,
                        ),
                        CustomText(
                          text: "Tecno Kamon pro",
                          style: context.tt.bodyLarge,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
