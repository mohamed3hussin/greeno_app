import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greeno_app/core/routes/route_names.dart';
import 'package:greeno_app/core/theme/app_text_styles.dart';
import 'package:greeno_app/features/home/presentation/cubit/home_cubit.dart';
import 'package:greeno_app/features/home/presentation/cubit/home_state.dart';
import 'package:greeno_app/features/home/presentation/widgets/category_item.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../favorite/presentation/cubit/favorite_cubit.dart';

class HomeCategoriesSection extends StatelessWidget {
  const HomeCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocBuilder<HomeCubit,HomeState>(
        builder: (context,state){
          if (state is! HomeLoaded) {
            return const SizedBox();
          }
          final categories = state.categories;
          if(categories.isEmpty){
            return const SizedBox();
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.categories,
                    style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
                  ),
                  TextButton(
                    onPressed: () {
                      final favoriteCubit = context.read<FavoriteCubit>();
                      final cartCubit = context.read<CartCubit>();
                      context.push(
                          RouteNames.allCategories,
                          extra: {
                            'categories': state.categories,
                            'products': state.products,
                            'favoriteCubit': favoriteCubit,
                            'cartCubit': cartCubit,
                          }
                      );
                    },
                    child: Text(l10n.seeAll),
                  ),
                ],
              ),

              SizedBox(
                height: 100.h,
                child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context,index) {
                      final category = categories[index];
                      return CategoryItem(
                        category: category,
                        onTap: () {
                          final categoryProducts = state.products
                              .where((product) => product.categoryId == category.id)
                              .toList();

                          final favoriteCubit = context.read<FavoriteCubit>();
                          final cartCubit = context.read<CartCubit>();

                          context.push(
                            RouteNames.categoryProducts,
                            extra: {
                              'category': category,
                              'products': categoryProducts,
                              'favoriteCubit': favoriteCubit,
                              'cartCubit': cartCubit,
                            },
                          );
                        },
                      );
                    },
                  separatorBuilder: (_, __) => SizedBox(width: 12.w),
                    itemCount: categories.length,
                ),
              ),
            ],
          );
        });
  }
}
