import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greeno_app/features/checkout/domain/entities/order_entity.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../checkout/presentation/widget/checkout_payment_method.dart';

class PaymentSection extends StatelessWidget {
  const PaymentSection({
    super.key,
    required this.order
  });
  final OrderEntity order;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.payment,
          style: AppTextStyles.title.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 10.h,),
        Text(order.paymentType == PaymentType.cash
            ? l10n.cash
            : l10n.card,
          style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 6.h,),
        Text(_getPaymentStatus(order.paymentStatus, l10n),
          style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
String _getPaymentStatus(
    PaymentStatus status,
    AppLocalizations l10n,
    ) {
  switch (status) {
    case PaymentStatus.pending:
      return l10n.paymentPending;
    case PaymentStatus.paid:
      return l10n.paymentPaid;
    case PaymentStatus.failed:
      return l10n.paymentFailed;
  }
}
