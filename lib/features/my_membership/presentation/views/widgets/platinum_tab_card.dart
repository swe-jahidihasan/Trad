import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_membership_card.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/features/my_membership/presentation/views/widgets/lock_membership_card.dart';

class PlatinumTabCard extends StatelessWidget {
  const PlatinumTabCard({super.key, required this.isComplete});

  final bool isComplete;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: USizes.sm.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          isComplete
              ? CustomMembershipCard()
              : LockMembershipCard(title: "platinum"),
        ],
      ),
    );
  }
}
