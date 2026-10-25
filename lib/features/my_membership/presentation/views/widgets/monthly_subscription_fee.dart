import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_Elevated_button.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class MonthlySubscriptionFee extends StatelessWidget {
  const MonthlySubscriptionFee({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(USizes.md.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: UColors.white200,
        border: Border.all(color: UColors.gray200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomText(
            text: "Monthly Subscription fee",
            style: context.tt.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          USizes.spaceBtwItemsS.verticalSpace,
          CustomText(
            text: "\$19.99",
            style: context.tt.headlineSmall?.copyWith(
              color: UColors.primary,
            ),
          ),
          USizes.spaceBtwItemsS.verticalSpace,
          CustomElevatedButton(
            onPressed: () {
              AppRouter.pushNamed("paymentScreen");
            },
            text: AppStrings.payNow,
          ),
          USizes.spaceBtwItemsS.verticalSpace,
          CustomText(
            text:
            "Pay your subscription fee in time otherwise \nyou may lose your points or downgrade your \nmembership.",
            style: context.tt.bodyMedium,
          ),
        ],
      ),
    );
  }
}
