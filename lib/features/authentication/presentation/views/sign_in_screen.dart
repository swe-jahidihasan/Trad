import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/common/widets/custom_auth_text_field.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: USizes.md.w,
          vertical: USizes.md.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 70.h),

            // Title
            Align(
              alignment: Alignment.center,
              child: CustomText(
                text: AppStrings.signIn,
                style: context.tt.headlineMedium,
              ),
            ),

            USizes.spaceBtwSections.verticalSpace,

            // Welcome Back
            Row(
              children: [
                CustomText(
                  text: AppStrings.welcomeBack,
                  style: context.tt.headlineSmall,
                ),
                5.horizontalSpace,
                const CustomImage(imageSrc: AppAssets.emoji),
              ],
            ),
            USizes.spaceBtwItemsS.verticalSpace,

            // Subtitle
            CustomText(
              text: AppStrings.pleaseSignInToContinueAccess,
              style: context.tt.titleSmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            USizes.defaultSpace.verticalSpace,

            // Email Field
            CustomText(text: AppStrings.email, style: context.tt.titleLarge),
            USizes.spaceBtwItemsS.verticalSpace,
            CustomAuthTextField(
              textInputAction: TextInputAction.next,
              hintText: AppStrings.enterYourEmail,
              prefixIcon: Padding(
                padding: EdgeInsets.all(USizes.md),
                child: CustomImage(
                  imageSrc: AppAssets.mail,
                  size: 16.h,
                ),
              ),
            ),
            USizes.spaceBtwItems.verticalSpace,

            // Password Field
            CustomText(text: AppStrings.password, style: context.tt.titleLarge),
            USizes.spaceBtwItemsS.verticalSpace,
            CustomAuthTextField(
              textInputAction: TextInputAction.next,
              hintText: AppStrings.enterYourPassword,
              prefixIcon: Padding(
                padding: EdgeInsets.all(USizes.md),
                child: CustomImage(imageSrc: AppAssets.lock, size: 16.h),
              ),
              suffixIcon: Padding(
                padding:  EdgeInsets.all(12.r),
                child: CustomImage(imageSrc: AppAssets.eyeOff, size: 16.h),
              ),
            ),
            USizes.spaceBtwItemsS.verticalSpace,

            // Remember Me & Forgot Password
            Row(
              children: [
                Checkbox(
                  visualDensity: const VisualDensity(
                    horizontal: VisualDensity.minimumDensity,
                    vertical: VisualDensity.minimumDensity,
                  ),

                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  value: false,
                  onChanged: (value) {},
                ),
                CustomText(
                  text: AppStrings.rememberMe,
                  style: context.tt.titleSmall,
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    AppRouter.pushNamed('forgotPasswordScreen');
                  },
                  child: CustomText(
                    text: AppStrings.forgotPassword,
                    style: context.tt.titleSmall,
                  ),
                ),
              ],
            ),
            USizes.defaultSpace.verticalSpace,

            // todo :Sign In Button / Loading
            SizedBox(
              height: 45.h,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  AppRouter.goNamed('navBar');
                },
                child: Text(AppStrings.signIn),
              ),
            ),
            USizes.spaceBtwItems.verticalSpace,

            // Sign Up Navigation
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  text: AppStrings.dontHaveAnAccount,
                  style: context.tt.titleSmall,
                ),
                5.horizontalSpace,

                /// <============================== Sign Up ==============================>
                GestureDetector(
                  onTap: () {
                    AppRouter.pushNamed('signUpScreen');
                  },
                  child: CustomText(
                    text: AppStrings.signUp,
                    style: context.tt.titleMedium?.copyWith(
                      color: UColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
