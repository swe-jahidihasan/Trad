import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class PopularCategory extends StatelessWidget {
  const PopularCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: AppStrings.popularCategory,
              style: context.tt.titleMedium,
            ),
            GestureDetector(
              onTap: () {},
              child: CustomText(
                text: AppStrings.viewAll,
                style: context.tt.titleMedium?.copyWith(color: UColors.blue500),
              ),
            ),
          ],
        ),
        USizes.spaceBtwItemsS.verticalSpace,
        SizedBox(
          height: 85.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 8,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Column(
                  children: [
                    Container(
                      width: 50.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          USizes.borderRadiusSm,
                        ),
                        border: Border.all(
                            width: 1,
                            color: Color(0xffD7D7D7)
                        ),
                        image: DecorationImage(
                          image: AssetImage(AppAssets.electronic),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    CustomText(text: "House", style: context.tt.labelLarge),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
