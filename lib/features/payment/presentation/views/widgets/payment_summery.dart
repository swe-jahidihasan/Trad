import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentSummary extends StatelessWidget {
  final double subTotal;
  final double discount;

  const PaymentSummary({
    super.key,
    required this.subTotal,
    required this.discount,
  });

  @override
  Widget build(BuildContext context) {
    final double totalCharge = subTotal - discount;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildSummaryRow(
          title: 'Sub Total',
          amount: '\$${subTotal.toStringAsFixed(2)}',
        ),
        8.verticalSpace,
        _buildSummaryRow(
          title: 'Discount',
          amount: '-\$${discount.toStringAsFixed(2)}',
        ),
        8.verticalSpace,
        const Divider(color: Colors.black26, thickness: 1, height: 1),

        12.verticalSpace,
        _buildSummaryRow(
          title: 'Total Charge',
          amount: '\$${totalCharge.toStringAsFixed(2)}',
          isBold: true,
        ),
      ],
    );
  }
  Widget _buildSummaryRow({
    required String title,
    required String amount,
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isBold ? Colors.black : Colors.black,
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isBold ? Colors.black : Colors.black,
          ),
        ),
      ],
    );
  }
}
