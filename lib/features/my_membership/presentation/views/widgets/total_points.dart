import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class TotalPoints extends StatelessWidget {
  const TotalPoints({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        AppRouter.pushNamed("totalPointsEarnScreen");
      },
      child: Container(
        padding: EdgeInsets.all(USizes.md.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: UColors.white200,
          border: Border.all(color: UColors.gray200),
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: AppStrings.totalPointsEarn,
                  style: context.tt.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                CustomText(
                  text: "22,850",
                  style: context.tt.titleLarge?.copyWith(
                    color: UColors.primary,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios,size: 18,)
          ],
        ),
      ),
    );
  }
}
