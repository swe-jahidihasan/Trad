import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_membership_card.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/features/my_membership/presentation/views/widgets/swap_history.dart';

class GoldTabCard extends StatelessWidget {
  const GoldTabCard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> swapHistory = [
      {
        "title": "Earned 25 swap points",
        "date": "2/5/2026",
        "itemFrom": "OnePlus V2 Android TV",
        "to": "Armani W233 Watch",
      },
      {
        "title": "Earned 25 swap points",
        "date": "2/5/2026",
        "itemFrom": "OnePlus V2 Android TV",
        "to": "Armani W233 Watch",
      },
      {
        "title": "Earned 25 swap points",
        "date": "2/5/2026",
        "itemFrom": "OnePlus V2 Android TV",
        "to": "Armani W233 Watch",
      },
      {
        "title": "Earned 25 swap points",
        "date": "2/5/2026",
        "itemFrom": "OnePlus V2 Android TV",
        "to": "Armani W233 Watch",
      },
    ];
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: USizes.sm.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomMembershipCard(),
          USizes.spaceBtwItems.verticalSpace,
          CustomText(
            text: AppStrings.swapPointsHistory,
            style: context.tt.titleLarge,
          ),
          USizes.defaultSpace.verticalSpace,
          ...List.generate(swapHistory.length, (index) {
            final item = swapHistory[index];
            return Column(
              children: [
                SwapHistory(
                  title: item["title"],
                  date: item["date"],
                  itemFrom: item["itemFrom"],
                  itemTo: item["to"],
                ),
                 Divider(
                   thickness: 1,
                 )
              ],
            );
          }),
        ],
      ),
    );
  }
}
