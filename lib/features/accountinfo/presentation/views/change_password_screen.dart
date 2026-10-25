import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trade_app/core/common/widets/custom_Elevated_button.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_auth_text_field.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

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
              CustomText(
                text: AppStrings.setYourNewPassword,
                style: context.tt.titleLarge,
              ),
              USizes.defaultSpace.verticalSpace,
              CustomText(
                text: AppStrings.enterCurrentPassword,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomAuthTextField(
                textInputAction: TextInputAction.next,
                hintText: AppStrings.enterCurrentPassword,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(USizes.md),
                  child: CustomImage(imageSrc: AppAssets.lock, size: 16.h),
                ),
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(AppAssets.eyeOff),
                ),
              ),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(
                text: AppStrings.enterNewPassword,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomAuthTextField(
                textInputAction: TextInputAction.next,
                hintText: AppStrings.enterNewPassword,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(USizes.md),
                  child: CustomImage(imageSrc: AppAssets.lock, size: 16.h),
                ),
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(AppAssets.eyeOff),
                ),
              ),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(
                text: AppStrings.retypeNewPassword,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomAuthTextField(
                textInputAction: TextInputAction.next,
                hintText: AppStrings.retypeNewPassword,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(USizes.md),
                  child: CustomImage(imageSrc: AppAssets.lock, size: 16.h),
                ),
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(AppAssets.eyeOff),
                ),
              ),
              USizes.defaultSpace.verticalSpace,
              CustomElevatedButton(
                onPressed: () {},
                text: AppStrings.changePassword,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
