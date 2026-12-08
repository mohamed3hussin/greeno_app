import 'package:greeno_app/features/home/domain/entities/product_entity.dart';

class SearchProductsUseCase {
  List<ProductEntity> call({
    required List<ProductEntity> products,
    required String query,
}){
    final normalizedQuery = query.trim().toLowerCase();
    if(normalizedQuery.isEmpty){
      return products;
    }
    return products.where(
            (product){
              final nameEn = product.nameEn.toLowerCase();
              final nameAr = product.nameAr.toLowerCase();
              return nameEn.contains(normalizedQuery)||nameAr.contains(normalizedQuery);
            }).toList();
  }
}