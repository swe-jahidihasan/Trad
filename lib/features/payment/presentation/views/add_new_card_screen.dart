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

class AddNewCardScreen extends StatelessWidget {
  const AddNewCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(onTap: () {
        AppRouter.pop();
      }, appBarContent: "Add New Card"),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: "Enter add card", style: context.tt.titleLarge),
              USizes.spaceBtwItems.verticalSpace,
              CustomText(
                text: "Card holder's Name",
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomTextField(hintText: "rahim"),

              USizes.spaceBtwItems.verticalSpace,
              CustomText(text: "Card Number", style: context.tt.titleLarge),
              USizes.spaceBtwItemsS.verticalSpace,
              CustomTextField(hintText: "2562 2568 5566"),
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
                        CustomTextField(hintText: "0/2/2026 "),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(text: "CVC", style: context.tt.titleLarge),
                        USizes.spaceBtwItemsS.verticalSpace,
                        CustomTextField(hintText: "0/2/2026"),
                      ],
                    ),
                  ),
                ],
              ),
              USizes.spaceBtwItems.verticalSpace,
              Row(
                children: [
                  Checkbox(value: false, onChanged: (v) {}),
                  CustomText(text: "Save this card"),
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
            onPressed: () {},
            text: AppStrings.continues,
          ),
        ),
      ),
    );
  }
}
