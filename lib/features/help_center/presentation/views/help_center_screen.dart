import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_help_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/app_strings.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';
import 'package:trade_app/core/routes/app_router.dart';
import 'package:trade_app/features/help_center/presentation/views/widgets/question_container.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> faqList = [
      {
        "question": "What is your exchange policy?",
        "answer":
            "You can exchange products by buying subscription plan. Initial stage you can buy only gold membership packages. And you can swap products only with the gold member swaper. You can earn points by swapping products with other swaper. After earning targeted points you will automatically move to the next packages.",
      },
      {
        "question": "How do I exchange a product?",
        "answer":
            "To exchange a product, go to your dashboard, select the product, and click on request swap.",
      },
      {
        "question": "Are there any items that cannot be exchan...?",
        "answer":
            "Yes, personalized and non-returnable items cannot be exchanged.",
      },
      {
        "question": "Do I have to pay for return shipping?",
        "answer": "Shipping fees depend on your membership tier.",
      },
      {
        "question": "How long does the exchange process take?",
        "answer":
            "Usually, the exchange process completes within 3 to 5 business days.",
      },
    ];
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
              CustomText(
                text: AppStrings.frequentlyAskedQuestions,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,
              ...List.generate(faqList.length, (index) {
                final item = faqList[index];
                return Column(
                  children: [
                    QuestionContainer(
                      onTap: () {
                        AppRouter.pushNamed(
                          'helpCenterAnswerScreen',
                          extra: {
                            'question': item["question"]!,
                            'answer': item["answer"]!,
                          },
                        );
                      },
                      question: item["question"]!,
                    ),
                    USizes.spaceBtwItems.verticalSpace,
                  ],
                );
              }),
              USizes.spaceBtwItems.verticalSpace,

              CustomText(
                text: AppStrings.needMoreHelp,
                style: context.tt.titleLarge,
              ),
              USizes.spaceBtwItems.verticalSpace,
              Container(
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.r),
                  border: Border.all(color: UColors.gray200),
                ),
                child: Row(
                  children: [
                    CustomImage(
                      imageSrc: AppAssets.customerSupport,
                      imageType: ImageType.svg,
                    ),
                    USizes.spaceBtwItemsS.horizontalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: "(Call us(+1-252-565-7895)",
                          style: context.tt.titleMedium,
                        ),
                        CustomText(
                          text: "Our help line service is active: 24/7",
                          style: context.tt.bodyLarge,
                        ),
                      ],
                    ),
                    const Spacer(),
                    Icon(Icons.arrow_forward_ios, size: 22),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
