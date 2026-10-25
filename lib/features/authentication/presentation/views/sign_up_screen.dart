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

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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

            // first name
            CustomText(
              text: AppStrings.firstName,
              style: context.tt.titleLarge,
            ),
            USizes.spaceBtwItemsS.verticalSpace,
            CustomAuthTextField(
              textInputAction: TextInputAction.next,
              hintText: AppStrings.enterYourFirstName,
              prefixIcon: Padding(
                padding: EdgeInsets.all(USizes.sm),
                child: CustomImage(imageSrc: AppAssets.person),
              ),
            ),
            USizes.spaceBtwItems.verticalSpace,

            //last name
            CustomText(text: AppStrings.lastName, style: context.tt.titleLarge),
            USizes.spaceBtwItemsS.verticalSpace,
            CustomAuthTextField(
              textInputAction: TextInputAction.next,
              hintText: AppStrings.enterYourLastName,
              prefixIcon: Padding(
                padding: EdgeInsets.all(USizes.sm),
                child: CustomImage(imageSrc: AppAssets.person, size: 24.h),
              ),
            ),
            USizes.spaceBtwItemsS.verticalSpace,

            // email
            CustomText(text: AppStrings.email, style: context.tt.titleLarge),
            USizes.spaceBtwItemsS.verticalSpace,
            CustomAuthTextField(
              textInputAction: TextInputAction.next,
              hintText: AppStrings.enterYourEmail,
              prefixIcon: Padding(
                padding: EdgeInsets.all(USizes.md),
                child: CustomImage(imageSrc: AppAssets.mail, size: 16.h),
              ),
            ),
            USizes.spaceBtwItems.verticalSpace,

            //number
            CustomText(
              text: AppStrings.mobileNumber,
              style: context.tt.titleLarge,
            ),
            USizes.spaceBtwItemsS.verticalSpace,
            CustomAuthTextField(
              textInputAction: TextInputAction.next,
              hintText: AppStrings.enterYourNumber,
              prefixIcon: Padding(
                padding: EdgeInsets.all(USizes.md),
                child: CustomImage(imageSrc: AppAssets.call, size: 16.h),
              ),
            ),
            USizes.spaceBtwItems.verticalSpace,

            // address
            CustomText(text: AppStrings.address, style: context.tt.titleLarge),
            USizes.spaceBtwItemsS.verticalSpace,
            CustomAuthTextField(
              textInputAction: TextInputAction.next,
              hintText: AppStrings.enterYourAddress,
              prefixIcon: Padding(
                padding: EdgeInsets.all(USizes.md),
                child: CustomImage(
                  imageSrc: AppAssets.locationHome,
                  size: 16.h,
                ),
              ),
            ),
            USizes.spaceBtwItems.verticalSpace,

            // Email Field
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
                padding: const EdgeInsets.all(12),
                child: SvgPicture.asset(AppAssets.eyeOff),
              ),
            ),
            USizes.spaceBtwItems.verticalSpace,

            // Email Field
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
                padding: const EdgeInsets.all(12),
                child: SvgPicture.asset(AppAssets.eyeOff),
              ),
            ),
            USizes.spaceBtwItems.verticalSpace,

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
                  text: AppStrings.iAgreeWithTheTermsAnd,
                  style: context.tt.titleSmall?.copyWith(
                    overflow: TextOverflow.ellipsis,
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
                onPressed: () {},
                child: Text(AppStrings.signUp),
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
                    AppRouter.pushNamed('signInScreen');
                  },
                  child: CustomText(
                    text: AppStrings.signIn,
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
