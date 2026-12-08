import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:greeno_app/core/theme/app_colors.dart';
import 'package:greeno_app/core/theme/app_text_styles.dart';
import 'package:greeno_app/features/home/domain/entities/category_entity.dart';
import 'package:greeno_app/features/home/domain/entities/product_entity.dart';
import 'package:greeno_app/features/home/presentation/widgets/product_item.dart';

import '../../../../core/constants/app_images.dart';
import '../../../../l10n/app_localizations.dart';

class CategoryProductsPage extends StatelessWidget {
  const CategoryProductsPage({
    super.key,
    required this.category,
    required this.products,
  });
  final CategoryEntity category;
  final List<ProductEntity> products;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isEnglish = Localizations.localeOf(context).languageCode =='en';
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEnglish ? category.nameEn : category.nameAr,
        ),
        centerTitle: true,
      ),
      body: products.isEmpty ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(AppImages.category,),
            Text(
              l10n.noProductsInCategory,
              style: AppTextStyles.body.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.primary
              ),
            ),
          ],
        ),
      )
          :GridView.builder(
          padding: EdgeInsets.all(16.r),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 16.h,
              childAspectRatio: 0.57,
          ),
          itemBuilder: (context,index){
            return ProductItem(
                product: products[index],
                width: double.infinity,
            );
          },
      ),
    );
  }
}
