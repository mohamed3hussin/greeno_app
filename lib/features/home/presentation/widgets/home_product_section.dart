import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greeno_app/features/home/presentation/widgets/product_item.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';

class HomeProductSection extends StatelessWidget {
  const HomeProductSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<HomeCubit,HomeState>(
        builder: (context,state){
          if (state is! HomeLoaded) {
            return const SizedBox();
          }
          final products = state.filteredProducts;
          if(products.isEmpty){
            return const SizedBox();
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.allProducts,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 20.h,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                    childAspectRatio: 0.55,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ProductItem(product: product);
                  },
                ),
              ),
              if(state.isLoadingMore)
                Padding(
                    padding: EdgeInsetsGeometry.symmetric(vertical: 20.h),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                ),
            ],
          );
        });
  }
}
