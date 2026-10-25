import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';
import 'package:trade_app/features/membership_packages/presentation/views/widgets/registration_button2.dart';

class RegistrationScreen2 extends StatelessWidget {
  const RegistrationScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> questions = [
      {
        "question": "Do you have children?",
        "options": ["Yes", "No"],
        "type": "radio",
      },
      {
        "question": "Do you have pets?",
        "options": ["Yes", "No"],
        "type": "radio",
      },
      {
        "question": "Do you own a vehicle?",
        "options": ["Yes", "No"],
        "type": "radio",
      },
      {
        "question": "Are you willing to swap your vehicles?",
        "options": ["Yes", "No"],
        "type": "radio",
      },
      {
        "question": "Are you owner or leasing your property?",
        "options": ["Owner", "Leasing"],
        "type": "radio",
      },
      {
        "question":
            "Will you able to provide approval from owner for temp swap?",
        "options": ["Yes", "No"],
        "type": "radio",
      },
      {
        "question": "Is your property insured?",
        "options": ["Yes", "No"],
        "type": "radio",
      },
      {
        "question": "What do you want to swap and for how long?",
        "type": "text", // <-- টেক্সটফিল্ডের জন্য টাইপ 'text'
      },
      {
        "question": "Do you want to arrive on departure or depart on arrival?",
        "options": ["Yes", "No"],
        "type": "radio",
      },
    ];

    return Scaffold(
      appBar: CustomAppBar(
        appBarContent: AppStrings.preApprovalQuestions,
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
                text: AppStrings.pleaseFillUpThisForm,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,

              ...questions.asMap().entries.map((entry) {
                var qData = entry.value;
                String type = qData["type"];

                return Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: qData["question"],
                        style: context.tt.titleMedium,
                      ),
                      USizes.spaceBtwItemsS.verticalSpace,

                      // radio
                      if (type == "radio")
                        ...((qData["options"] as List<String>).map((option) {
                          return SizedBox(
                            height: 36.h,
                            child: RadioListTile<String>(
                              title: Text(option, style: context.tt.bodyLarge),
                              value: option,
                              groupValue: null,
                              onChanged: (value) {},
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                            ),
                          );
                        }))
                      // text field
                      else if (type == "text")
                        TextField(
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: "Enter details...",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            contentPadding: EdgeInsets.all(12.w),
                          ),
                        ),
                    ],
                  ),
                );
              }),

              // todo: back and next button
              RegistrationButton2(),
            ],
          ),
        ),
      ),
    );
  }
}

