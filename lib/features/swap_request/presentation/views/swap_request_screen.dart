import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class SwapRequestScreen extends StatelessWidget {
  const SwapRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onTap: () {
          AppRouter.pop();
        },
        appBarContent: AppStrings.swapRequests,
      ),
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
                      children: [
                        Container(
                          height: 40.h,
                          width: 40.w,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: UColors.primary,
                              width: 1
                            )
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
                        CustomText(
                          text: AppStrings.viewDetails,
                          style: context.tt.titleLarge?.copyWith(
                            color: UColors.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                    USizes.spaceBtwItems.verticalSpace,
                    CustomText(text: "Swap Item", style: context.tt.titleLarge),

                   5.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "Samsung Galaxy G2",
                          style: context.tt.bodyLarge,
                        ),
                        Icon(Icons.swap_horiz, size: 18 .sp,color: UColors.primary,),
                        CustomText(
                          text: "Tecno Kamon pro",
                          style: context.tt.bodyLarge,
                        ),
                      ],
                    ),
                    USizes.spaceBtwItems.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                color: UColors.green500
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                              minimumSize: Size(0, 30.h),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: () {},
                            child: Text("Accept",style: context.tt.titleLarge?.copyWith(color: UColors.green500)),
                          ),
                        ),
                        8.horizontalSpace,
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                  color: UColors.red500
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                              minimumSize: Size(0, 30.h),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: () {},
                            child: Text("Reject",style: context.tt.titleLarge?.copyWith(color: UColors.red500)),
                          ),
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
