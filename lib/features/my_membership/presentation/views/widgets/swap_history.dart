import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class SwapHistory extends StatelessWidget {
  const SwapHistory({
    super.key,
    required this.title,
    required this.date,
    required this.itemFrom,
    required this.itemTo,
  });

  final String title;
  final String date;
  final String itemFrom;
  final String itemTo;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(text: title, style: context.tt.titleSmall),
            CustomText(text: date, style: context.tt.titleSmall),
          ],
        ),
        USizes.spaceBtwItemsS.verticalSpace,
        Row(
          children: [
            CustomText(text: itemFrom, style: context.tt.titleSmall),
            USizes.spaceBtwItems.horizontalSpace,
            Icon(Icons.swap_horiz, color: UColors.primary),
            USizes.spaceBtwItems.horizontalSpace,
            Expanded(
              child: CustomText(
                text: itemTo,
                style: context.tt.titleSmall?.copyWith(
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
