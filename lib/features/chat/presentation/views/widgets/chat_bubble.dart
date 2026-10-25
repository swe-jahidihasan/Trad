import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/common/widets/custom_text.dart';
import 'package:trade_app/core/constants/app_assets.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/constants/sizes.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.message,
    required this.time,
    required this.isMe,
  });

  final String message;
  final String time;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!isMe) ...[
          CircleAvatar(
            radius: 20.r,
            backgroundImage: AssetImage(AppAssets.kamal),
          ),
          _buildBubble(context),
          USizes.spaceBtwItemsS.horizontalSpace,
          CustomText(text: time, style: context.tt.bodySmall),
        ],

        if (isMe) ...[
          CustomText(text: time, style: context.tt.bodySmall),
          USizes.spaceBtwItemsS.horizontalSpace,
          _buildBubble(context),
        ],

      ],
    );
  }

  Widget _buildBubble(BuildContext context) {
    return Flexible(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isMe ? UColors.primary : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8.r),
            topRight: Radius.circular(8.r),
            bottomLeft: Radius.circular(isMe ? 8.r : 0),
            bottomRight: Radius.circular(isMe ? 0 : 8.r),
          ),
        ),
        child: Text(
          message,
          style: context.tt.bodyMedium?.copyWith(
            color: isMe ? UColors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}
