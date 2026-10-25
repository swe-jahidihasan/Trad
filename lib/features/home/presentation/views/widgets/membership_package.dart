import 'package:flutter/material.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class MemberShipPackage extends StatelessWidget {
  const MemberShipPackage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: AppStrings.membershipPackages,
              style: context.tt.titleSmall,
            ),
            GestureDetector(
              onTap: () {
                AppRouter.pushNamed('membershipPackagesScreen');
              },
              child: CustomText(
                text: AppStrings.viewAll,
                style: context.tt.titleSmall?.copyWith(
                  color: UColors.blue500,
                ),
              ),
            ),
          ],
        ),
        GridView.builder(
          itemCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 0.0,
            mainAxisSpacing: 0.0,
            mainAxisExtent: 110,
          ),
          itemBuilder: (context, index) {
            return Container(
              width: double.infinity,
              margin: EdgeInsets.all(8),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: UColors.warning,
              ),
              // alignment: Alignment.center,
              child: Column(
                children: [
                  CustomText(
                    text: "7 Days Free Trial",
                    style: context.tt.bodyLarge?.copyWith(
                      color: UColors.white,
                    ),
                  ),
                  CustomText(
                    text: "\$10.99",
                    style: context.tt.headlineSmall?.copyWith(
                      color: UColors.white,
                    ),
                  ),
                  CustomText(
                    text: "Free plan for all users",
                    style: context.tt.labelLarge?.copyWith(
                      color: UColors.white,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
