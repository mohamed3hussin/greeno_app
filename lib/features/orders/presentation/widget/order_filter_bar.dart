import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greeno_app/core/theme/app_colors.dart';
import 'package:greeno_app/features/orders/presentation/enums/order_filter.dart';

import '../../../../l10n/app_localizations.dart';

class OrderFilterBar extends StatelessWidget {
  const OrderFilterBar({
    super.key,
    required this.selectedFilter,
    required this.onChanged,
  });
  final OrderFilter selectedFilter;
  final ValueChanged<OrderFilter> onChanged;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SizedBox(
      height: 45.h,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          itemBuilder: (context,index){
            final filter = OrderFilter.values[index];
            return ChoiceChip(
                label: Text(_getFilterName(filter,l10n)),
                selectedColor: AppColors.primary,
                selected: selectedFilter == filter,
                onSelected: (_){
                  print('CHIP CLICKED: $filter');
                  onChanged(filter);
                },
            );
          },
          separatorBuilder: (context,index) => SizedBox(width: 8.w,),
          itemCount: OrderFilter.values.length,
      ),
    );
  }
  String _getFilterName(
      OrderFilter filter,
      AppLocalizations l10n,
      ) {
    switch (filter) {
      case OrderFilter.all:
        return l10n.allOrders;
      case OrderFilter.pending:
        return l10n.pending;
      case OrderFilter.confirmed:
        return l10n.confirmed;
      case OrderFilter.shipping:
        return l10n.shipping;
      case OrderFilter.delivered:
        return l10n.delivered;
      case OrderFilter.cancelled:
        return l10n.cancelled;
    }
  }
}

