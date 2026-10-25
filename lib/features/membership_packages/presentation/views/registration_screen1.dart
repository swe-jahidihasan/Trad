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

class RegistrationScreen1 extends StatelessWidget {
  const RegistrationScreen1({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> formFields = [
      {"label": AppStrings.name, "isDropdown": false},
      {"label": AppStrings.dateOfBirth, "isDropdown": false},
      {"label": AppStrings.placeOfBirth, "isDropdown": false},
      {"label": AppStrings.licenceNo, "isDropdown": false},
      {"label": AppStrings.passport, "isDropdown": false},
      {"label": AppStrings.email, "isDropdown": false},
      {"label": AppStrings.phoneNumber, "isDropdown": false},
      {"label": AppStrings.profession, "isDropdown": true, "items": ["Businessman", "Service Holder", "Student"]},
      {"label": AppStrings.whatYourReligion, "isDropdown": true, "items": ["Islam", "Hinduism", "Christianity", "Buddhism"]},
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

              ...formFields.map((field) {
                  bool isDropdown = field["isDropdown"] ?? false;

                return Padding(
                  padding: EdgeInsets.only(bottom: USizes.spaceBtwItems.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: field["label"],
                        style: context.tt.titleLarge,
                      ),
                      USizes.spaceBtwItemsS.verticalSpace,

                      isDropdown
                          ? Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            hint: Text("Select ${field["label"]}"),
                            items: (field["items"] as List<String>).map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (newValue) {},
                          ),
                        ),
                      )
                          : const CustomTextField(),
                    ],
                  ),
                );
              }),

              USizes.spaceBtwItems.verticalSpace,

              // todo : next button
              CustomElevatedButton(onPressed: (){
                AppRouter.pushNamed('registrationScreen2');
              }, text: AppStrings.next)
            ],
          ),
        ),
      ),
    );
  }
}