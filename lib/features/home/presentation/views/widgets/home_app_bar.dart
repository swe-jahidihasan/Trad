import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/common/widets/custom_auth_text_field.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/routes/app_router.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(AppAssets.logo, width: 125.w, height: 44.h),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.sp),
                    border: Border.all(width: 1, color: UColors.gray300),
                  ),
                  child: Row(
                    children: [
                      CustomText(
                        text: "22,740",
                        color: UColors.black500,
                        fontWeight: FontWeight.w600,
                      ),
                      2.horizontalSpace,
                      CustomImage(imageSrc: AppAssets.cLogo, size: 24.sp,imageColor: UColors.primary,),
                    ],
                  ),
                ),
                USizes.spaceBtwItemsS.horizontalSpace,

                // notification
                GestureDetector(
                  onTap: (){
                    AppRouter.pushNamed('notificationScreen');
                  },
                  child: Container(
                    padding: EdgeInsets.all(4.sp),
                    decoration: BoxDecoration(
                      border: Border.all(width: 1, color: UColors.gray300),
                      shape: BoxShape.circle,
                    ),
                    child: CustomImage(imageSrc: AppAssets.notifications),
                  ),
                ),
              ],
            ),
          ],
        ),
        USizes.spaceBtwItemsS.verticalSpace,
        CustomAuthTextField(
          onTap: () {},
          fieldBorderColor: UColors.gray300,
          fillColor: UColors.white200,
          onChanged: (val) {},
          readOnly: false,
          hintText: AppStrings.search,
          isPrefixIcon: true,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(12.0),
            child: CustomImage(imageSrc: AppAssets.search, size: 10.sp),
          ),
        ),
      ],
    );
  }
}
