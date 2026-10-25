import 'package:flutter/material.dart';
import 'package:trade_app/core/constants/colors.dart';
import 'package:trade_app/core/extensions/context_extension.dart';

class CardListTile extends StatelessWidget {
  const CardListTile({
    super.key,
    required this.cardImg,
    required this.userName,
    required this.cardNumber,
    this.isSelect = false,
  });

  final String cardImg;
  final String userName;
  final String cardNumber;
  final bool isSelect;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: EdgeInsets.all(4),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: UColors.blue50,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Image.asset(cardImg, fit: BoxFit.cover),
      ),
      title: Text(userName, style: context.tt.titleMedium),
      subtitle: Text(cardNumber, style: context.tt.titleMedium),
      trailing: Icon(
        isSelect ? Icons.check_circle : Icons.circle_outlined,
        color: UColors.primary,
        size: 18,
      ),
    );
  }
}
