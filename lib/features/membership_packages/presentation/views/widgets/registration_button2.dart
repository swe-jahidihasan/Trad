import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class RegistrationButton2 extends StatelessWidget {
  const RegistrationButton2({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              minimumSize: Size(double.infinity, 40.h),
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
                side: BorderSide(color: UColors.red50),
              ),
            ),
            onPressed: () {
              AppRouter.pop();
            },
            child: _buttonRow(
              context,
              text: AppStrings.back,
              icon: Icons.arrow_back,
            ),
          ),
        ),
        USizes.spaceBtwItemsS.horizontalSpace,
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 40.h),
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
                side: BorderSide(color: UColors.red50),
              ),
            ),
            onPressed: () {
              AppRouter.pushNamed('registrationScreen3');
            },
            child: _buttonRow(
              context,
              text: AppStrings.next,
              icon: Icons.arrow_forward_rounded,
              isNext: true,
            ),
          ),
        ),
      ],
    );
  }

  Row _buttonRow(
    BuildContext context, {
    required String text,
    required IconData icon,
    bool isNext = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if(!isNext)...[
          Icon(icon, size: 16, color: isNext ? UColors.white : UColors.primary),
        ],
        5.horizontalSpace,
        Text(
          text,
          style: context.tt.titleLarge?.copyWith(
            color: isNext ? UColors.white : UColors.primary,
          ),
        ),
        5.horizontalSpace,
        if(isNext)...[
          Icon(icon, size: 16, color: isNext ? UColors.white : UColors.primary),
        ],
      ],
    );
  }
}
