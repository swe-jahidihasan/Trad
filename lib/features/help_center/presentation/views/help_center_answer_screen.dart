import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_help_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class HelpCenterAnswerScreen extends StatelessWidget {
  const HelpCenterAnswerScreen({super.key, required this.question, required this.answer});
  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomHelpAppBar(
        onTap: () {
          AppRouter.pop();
        },
        appBarContent: AppStrings.helpCenter,
        appBarBgColor: UColors.primary,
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
              USizes.spaceBtwItems.verticalSpace,
              CustomText(text: question,style: context.tt.titleLarge,),
              USizes.spaceBtwItemsS.verticalSpace,
              const Divider(
                thickness: 1,
              ),
              USizes.spaceBtwItems.verticalSpace,
              Text(answer,style: context.tt.bodyLarge,textAlign: TextAlign.start,)
            ],
          ),
        ),
      ),
    );
  }
}
