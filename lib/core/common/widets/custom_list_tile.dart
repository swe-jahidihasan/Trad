import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class CustomListItemTile extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final String time;
  final VoidCallback? onTap;

  const CustomListItemTile({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.time,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 25.r,
        backgroundImage: AssetImage(imagePath),
      ),
      title: Text(
        title,
        style: context.tt.titleLarge?.copyWith(
          overflow: TextOverflow.ellipsis,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: context.tt.bodyLarge?.copyWith(
          overflow: TextOverflow.ellipsis,
        ),
      ),
      trailing: Padding(
        padding: EdgeInsets.only(top: 30.h),
        child: Text(
          time,
          style: context.tt.bodyLarge,
        ),
      ),
    );
  }
}