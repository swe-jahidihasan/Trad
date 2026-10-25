import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/common/widets/custom_auth_text_field.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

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
                  text: AppStrings.forgotPassword,
                  style: context.tt.headlineMedium,
                ),
              ),

              USizes.spaceBtwSections.verticalSpace,
              CustomText(
                text: AppStrings.enterYourEmailAndWeWillSendYou,
                style: context.tt.titleMedium,
                maxLines: 2,
              ),

              // Email Field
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

              SizedBox(
                height: 45.h,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    AppRouter.goNamed('otpScreen');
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
