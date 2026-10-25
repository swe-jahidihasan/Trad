import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onTap: () {
          AppRouter.pop();
        },
        appBarContent: AppStrings.myProductDetails,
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
                height: 200,
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Image.asset(
                  "assets/images/phone.png",
                  fit: BoxFit.cover,
                ),
              ),
              USizes.spaceBtwItems.verticalSpace,
              Container(
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: UColors.gray100,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Samsung Galaxy S22 Ultra 5G",
                      style: context.tt.titleLarge,
                    ),
                    USizes.spaceBtwItemsS.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "\$850+",
                          style: context.tt.titleLarge,
                        ),
                        CustomText(
                          text: "Posted on 21 Mar 2:45 PM",
                          style: context.tt.bodyLarge,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              USizes.spaceBtwItems.verticalSpace,
              Container(
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: UColors.gray100,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      text: "Condition:",
                      style: context.tt.titleLarge,
                    ),
                    CustomText(text: "Used", style: context.tt.titleMedium),
                  ],
                ),
              ),

              USizes.spaceBtwItems.verticalSpace,
              Container(
                width: double.infinity,
                clipBehavior: Clip.antiAlias,
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: UColors.gray100,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: "Description",
                      style: context.tt.bodyLarge,
                    ),
                    USizes.spaceBtwItemsS.verticalSpace,

                    Text(
                      "Galaxy S22 Ultra, a powerhouse of performance and aesthetics. Its sleek design features a smooth curved display, crafted from premium armor aluminum. With the option of dual SIM, the S22 Ultra marries style and functionality seamlessly. The integrated stylus ensures precise input, while the vibrant 6.8 Dynamic AMOLED 2X display offers stunning visuals with HDR10+ support.",
                      style: context.tt.bodyMedium,
                    ),
                  ],
                ),
              ),
              USizes.defaultSpace.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.edit),
                          5.horizontalSpace,
                          CustomText(text: AppStrings.edit),
                        ],
                      ),
                    ),
                  ),
                  8.horizontalSpace,
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.delete),
                          5.horizontalSpace,
                          CustomText(text: AppStrings.delete),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
