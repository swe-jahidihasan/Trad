import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_Elevated_button.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';
import 'package:trade_app/features/membership_packages/presentation/views/widgets/membership_details_row.dart';

class MembershipDetailsScreen extends StatelessWidget {
  const MembershipDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> benefits = [
      "Can Exchange products",
      "25 points for each swap",
      "10 points for positive comments",
      "Partner benefits",
    ];
    return Scaffold(
      appBar: CustomAppBar(
        appBarContent: "Gold Membership",
        onTap: () {
          AppRouter.pop();
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "1. Gold Membership",
                style: context.tt.titleLarge,
              ),
              Container(
                height: 140,
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: UColors.primary,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomText(
                      text: "Gold",
                      style: context.tt.titleLarge?.copyWith(
                        color: UColors.white50,
                      ),
                    ),
                    USizes.spaceBtwItemsS.verticalSpace,
                    CustomText(
                      text: "\$19.99",
                      style: context.tt.headlineMedium?.copyWith(
                        color: UColors.white50,
                      ),
                    ),
                    USizes.spaceBtwItemsS.verticalSpace,
                    CustomText(
                      text: "per month",
                      style: context.tt.bodyLarge?.copyWith(
                        color: UColors.white50,
                      ),
                    ),
                  ],
                ),
              ),
              Center(
                child: CustomText(
                  text: "From 100-100000 points",
                  style: context.tt.bodyLarge,
                ),
              ),
              USizes.spaceBtwItems.verticalSpace,
              CustomText(
                text: "Gold Membership Benefits:",
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,

              // benefits
              ...List.generate(benefits.length, (index) {
                return MembershipDetailsRow(title: benefits[index]);
              }),
            ],
          ),
        ),
      ),

      // todo: bottom nav bar
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: CustomElevatedButton(
            onPressed: () {
              AppRouter.pushNamed('registrationScreen1');
            },
            text: AppStrings.applyForMembership,
          ),
        ),
      ),
    );
  }
}
