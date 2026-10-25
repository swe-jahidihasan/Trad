import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/common/widets/custom_auth_text_field.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: 44.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CustomText(
                  text: AppStrings.resetPassword,
                  style: context.tt.headlineMedium,
                ),
              ),

              USizes.spaceBtwSections.verticalSpace,
              CustomText(
                text: AppStrings.enterYourEmailAndWeWillSendYou,
                style: context.tt.titleMedium,
                maxLines: 2,
              ),
              USizes.spaceBtwSections.verticalSpace,

              // new password Field
              CustomText(text: AppStrings.enterNewPassword, style: context.tt.titleLarge),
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
                  child: SvgPicture.asset(
                    AppAssets.eyeOff,
                  ),
                ),
              ),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(text: AppStrings.confirmPassword, style: context.tt.titleLarge),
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
                  child: SvgPicture.asset(
                    AppAssets.eyeOff,
                  ),
                ),
              ),

              USizes.spaceBtwItems.verticalSpace,
              SizedBox(
                height: 45.h,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    AppRouter.goNamed('signInScreen');
                  },
                  child: Text(AppStrings.continues),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
