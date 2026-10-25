import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_Elevated_button.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/common/widets/custom_text_field.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class AccountInfoScreen extends StatelessWidget {
  const AccountInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(onTap: () {
        AppRouter.pop();
      }, appBarContent: AppStrings.settings),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: AppStrings.uploadPhoto,style: context.tt.titleLarge,),
              USizes.spaceBtwItems.verticalSpace,
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 40.r,
                      backgroundColor: UColors.gray400,
                      child: CircleAvatar(
                        radius: 38.r,
                        backgroundImage: AssetImage(AppAssets.kamal),
                      ),
                    ),

                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () {},
                        child: CircleAvatar(
                          radius: 14.r,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 12.r,
                            backgroundColor: UColors.primary,
                            child: Icon(
                              Icons.camera_alt_outlined,
                              size: 14.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              USizes.defaultSpace.verticalSpace,
              CustomText(
                text: AppStrings.firstName,
                style: context.tt.titleMedium,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomTextField(hintText: "Rakib"),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(
                text: AppStrings.lastName,
                style: context.tt.titleMedium,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomTextField(hintText: "Hossain"),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(
                text: AppStrings.email,
                style: context.tt.titleMedium,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomTextField(hintText: "rakib@gmail.com"),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(
                text: AppStrings.phoneNumber,
                style: context.tt.titleMedium,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomTextField(hintText: "+8801387562"),
              USizes.defaultSpace.verticalSpace,

              CustomElevatedButton(onPressed: () {}, text: AppStrings.update),
            ],
          ),
        ),
      ),
    );
  }
}
