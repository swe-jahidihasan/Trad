import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/routes/app_router.dart';
import 'package:trade_app/features/my_membership/presentation/views/widgets/diamond_tab_card.dart';
import 'package:trade_app/features/my_membership/presentation/views/widgets/gold_tab_card.dart';
import 'package:trade_app/features/my_membership/presentation/views/widgets/platinum_tab_card.dart';

class MembershipTapScreen extends StatelessWidget {
  const MembershipTapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: CustomAppBar(
          onTap: () {
            AppRouter.pop();
          },
          appBarContent: AppStrings.myMembership,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const TabBar(
                  indicatorColor: Colors.blue,
                  indicatorWeight: 3,
                  labelColor: Colors.blue,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  tabs: [
                    Tab(text: "Gold"),
                    Tab(text: "Platinum"),
                    Tab(text: "Diamond"),
                  ],
                ),
                USizes.spaceBtwItems.verticalSpace,
                Expanded(
                  child: TabBarView(
                    children: [
                      GoldTabCard(),
                      PlatinumTabCard(isComplete: false),
                      DiamondTabCard(isComplete: false),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
