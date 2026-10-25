import 'package:flutter/material.dart';
import 'package:trade_app/core/common/widets/custom_product_container.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class PopularProducts extends StatelessWidget {
  const PopularProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: AppStrings.popularCategory,
              style: context.tt.titleSmall,
            ),
            GestureDetector(
              onTap: () {},
              child: CustomText(
                text: AppStrings.viewAll,
                style: context.tt.titleSmall?.copyWith(color: UColors.blue500),
              ),
            ),
          ],
        ),
        GridView.builder(
          itemCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 0.0,
            mainAxisSpacing: 0.0,
            mainAxisExtent: 210,
          ),
          itemBuilder: (context, index) {
            return CustomProductContainer(
              onTap: (){},
              image: AppAssets.car,
              title: "Mercedes-Benz cl..",
              price: 25000.toString(),
            );
          },
        ),
      ],
    );
  }
}
