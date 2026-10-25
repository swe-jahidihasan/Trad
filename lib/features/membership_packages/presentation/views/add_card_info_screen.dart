import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_Elevated_button.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/common/widets/custom_text_field.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';

class AddCardInfoScreen extends StatelessWidget {
  const AddCardInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        appBarContent: "Add Card Info",
        onTap: () {
          // AppRouter.pushNamed('homeScreen');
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
                text: "Enter Card Details",
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(
                text: "Card-holder's Name",
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomTextField(hintText: "Basic Copper"),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(text: "Card Number", style: context.tt.titleLarge),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomTextField(hintText: "4585 2658 5236"),
              USizes.spaceBtwItems.verticalSpace,

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: "Expire Date",
                          style: context.tt.titleLarge,
                        ),
                        USizes.spaceBtwItemsS.verticalSpace,
                        CustomTextField(hintText: "08/2026"),
                      ],
                    ),
                  ),
                  USizes.spaceBtwItemsS.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(text: "CVC", style: context.tt.titleLarge),
                        USizes.spaceBtwItemsS.verticalSpace,
                        CustomTextField(hintText: "378"),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: CustomElevatedButton(
            onPressed: () {
              AppRouter.pushNamed('navBar');
            },
            text: AppStrings.continues,
          ),
        ),
      ),
    );
  }
}
