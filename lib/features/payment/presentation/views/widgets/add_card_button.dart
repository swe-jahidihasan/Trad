import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:trade_app/core/routes/app_router.dart';

class AddCardButton extends StatelessWidget {
  final VoidCallback? onTap;

  const AddCardButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    const double borderRadiusValue = 12.0;

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadiusValue),
      child: InkWell(
        onTap: onTap ?? () {
          AppRouter.pushNamed("addNewCardScreen");
        },
        borderRadius: BorderRadius.circular(borderRadiusValue),
        child: DottedBorder(
          color: Colors.black54,
          strokeWidth: 1.2,
          dashPattern: const [5, 4],
          customPath: (size) {
            return Path()
              ..addRRect(
                RRect.fromRectAndRadius(
                  Rect.fromLTWH(0, 0, size.width, size.height),
                  const Radius.circular(borderRadiusValue),
                ),
              );
          },
          child: Container(
            width: double.infinity,
            height: 52,
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.add_circle_outline,
                  color: Colors.blue,
                  size: 22,
                ),
                SizedBox(width: 8),
                Text(
                  'Add New Card',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}