import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class MembershipBenefits extends StatelessWidget {
  const MembershipBenefits({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: AppStrings.yourMembershipBenefits,
          style: context.tt.titleLarge,
        ),
        USizes.spaceBtwItems.verticalSpace,
        buildRow(context, text: "Can exchange products"),
        5.verticalSpace,
        buildRow(context, text: "Can exchange products"),
      ],
    );
  }

  Widget buildRow(BuildContext context, {required String text}) {
    return Padding(
      padding:  EdgeInsets.only(left: 10),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: UColors.primary, size: 20),
          5.horizontalSpace,
          CustomText(text: text, style: context.tt.titleSmall),
        ],
      ),
    );
  }
}
