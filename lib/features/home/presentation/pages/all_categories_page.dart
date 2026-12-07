import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:greeno_app/features/home/domain/entities/category_entity.dart';
import 'package:greeno_app/features/home/domain/entities/product_entity.dart';

import '../../../../core/routes/route_names.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../favorite/presentation/cubit/favorite_cubit.dart';
import '../widgets/category_item.dart';

class AllCategoriesPage extends StatelessWidget {
  const AllCategoriesPage({
    super.key,
    required this.categories,
    required this.products,
  });

  final List<CategoryEntity>categories;
  final List<ProductEntity>products;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.categories),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16.r),
        itemCount: categories.length,
        separatorBuilder: (_, __) => SizedBox(height: 16.h),
        itemBuilder: (context, index) {
          final category = categories[index];

          return CategoryItem(
            category: category,
            onTap: () {
              final categoryProducts = products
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
      ),
    );
  }
}
