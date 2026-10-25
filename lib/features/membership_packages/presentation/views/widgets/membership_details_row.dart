import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class MembershipDetailsRow extends StatelessWidget {
  const MembershipDetailsRow({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(Icons.check_circle, color: UColors.primary),
            USizes.spaceBtwItemsS.horizontalSpace,
            CustomText(text: title, style: context.tt.titleSmall),
          ],
        ),
        USizes.spaceBtwItemsS.verticalSpace,
      ],
    );
  }
}
