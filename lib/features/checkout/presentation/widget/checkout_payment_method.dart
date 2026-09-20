import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';

enum PaymentType {
  cash,
  card,
}
enum PaymentStatus{
  pending,
  paid,
  failed,
}

class CheckoutPaymentMethod extends StatelessWidget {
  const CheckoutPaymentMethod({
    super.key,
    required this.selectedMethod,
    required this.onChanged,
  });

  final PaymentType selectedMethod;
  final ValueChanged<PaymentType> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.paymentMethod,
              style: AppTextStyles.title,
            ),

            SizedBox(height: 12.h),

            RadioListTile<PaymentType>(
              value: PaymentType.cash,
              groupValue: selectedMethod,
              onChanged: (value) {
                onChanged(value!);
              },
              title: Text(l10n.cashOnDelivery),
              secondary: const Icon(Icons.payments_outlined),
              contentPadding: EdgeInsets.zero,
            ),

          ],
        ),
      ),
    );
  }
}