import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_membership_card.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/routes/app_router.dart';
import 'package:trade_app/features/my_membership/presentation/views/widgets/membership_benefits.dart';
import 'package:trade_app/features/my_membership/presentation/views/widgets/monthly_subscription_fee.dart';
import 'package:trade_app/features/my_membership/presentation/views/widgets/total_points.dart';

class MyMembershipScreen extends StatelessWidget {
  const MyMembershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        onTap: () {
          AppRouter.pop();
        },
        appBarContent: AppStrings.myMembership,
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
              // membership card
              CustomMembershipCard(),
              USizes.spaceBtwItems.verticalSpace,
              TotalPoints(),
              USizes.spaceBtwItems.verticalSpace,
              MonthlySubscriptionFee(),
              USizes.spaceBtwItems.verticalSpace,

              MembershipBenefits(),
            ],
          ),
        ),
      ),
    );
  }
}

