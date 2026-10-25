import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_app_bar.dart';
import 'package:trade_app/core/common/widets/custom_image.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/routes/app_router.dart';
import 'package:trade_app/features/chat/presentation/views/widgets/chat_bubble.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Color(0xFFEBF1FE),
      appBar: CustomAppBar(onTap: () {
        AppRouter.pop();
      }, appBarContent: "Jabir Hasan"),
      body: SafeArea(
        child: ListView(
          children: [
            ChatBubble(
              message: "Hello, good morning",
              time: "10.30AM",
              isMe: true,
            ),
            ChatBubble(
              message: "Hello, good morning",
              time: "10.30AM",
              isMe: false,
            ),
            ChatBubble(
              message: "Hello, good morning",
              time: "10.30AM",
              isMe: false,
            ),
            ChatBubble(
              message: "Hello, good morning",
              time: "10.30AM",
              isMe: true,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: USizes.md.w,
              vertical: USizes.md.h,
            ),
            decoration: BoxDecoration(color: UColors.white),
            child: Row(
              children: [
                CustomImage(
                  imageSrc: AppAssets.photoCamera,
                  imageType: ImageType.svg,
                ),
                USizes.spaceBtwItemsS.horizontalSpace,
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(color: UColors.gray300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(22),
                        borderSide: BorderSide(color: UColors.gray300),
                      ),
                      hintText: "Write a message",
                    ),
                  ),
                ),
                IconButton(icon: Icon(Icons.send), onPressed: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
