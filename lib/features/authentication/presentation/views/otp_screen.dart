import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});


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
                  text: AppStrings.verificationCode,
                  style: context.tt.headlineMedium,
                ),
              ),

              USizes.spaceBtwSections.verticalSpace,
              CustomText(
                text: AppStrings.weSendYouAVerificationCode,
                style: context.tt.titleMedium,
                maxLines: 2,
              ),
              USizes.defaultSpace.verticalSpace,

              // Email Field
              CustomText(
                text: AppStrings.enterYourCodeHere,
                style: context.tt.titleLarge,
              ),

              USizes.spaceBtwItems .verticalSpace,

              PinCodeTextField(
                appContext: context,
                length: 4,
                keyboardType: TextInputType.number,
                animationType: AnimationType.none,
                autoFocus: true,
                cursorColor: UColors.blue500,
                enablePinAutofill: true,

                textStyle: TextStyle(color: UColors.black500, fontSize: 24.h),
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(12),
                  fieldHeight: 56.h,
                  fieldWidth: 56.w,
                  activeFillColor: UColors.blue50,
                  selectedFillColor: UColors.blue50,
                  inactiveFillColor: UColors.white50,
                  borderWidth: 0.5,
                  errorBorderColor: Colors.red,
                  activeBorderWidth: 0.8,
                  selectedColor: UColors.blue50,
                  inactiveColor: UColors.blue50,
                  activeColor: UColors.blue800,
                ),
                animationDuration: const Duration(milliseconds: 200),
                backgroundColor: Colors.transparent,
                enableActiveFill: true,
                onChanged: (value) {},
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              Center(
                child: CustomText(
                  text: AppStrings.resendOtp,
                  style: context.tt.titleLarge,
                ),
              ),
              USizes.spaceBtwItems.verticalSpace,
              SizedBox(
                height: 45.h,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    AppRouter.goNamed('resetPasswordScreen');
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
