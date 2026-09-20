import 'package:hive/hive.dart';

import '../../../home/data/models/product_model.dart';
import '../../../home/domain/entities/product_entity.dart';

part 'product_hive_model.g.dart';

@HiveType(typeId: 0)
class ProductHiveModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String nameEn;

  @HiveField(2)
  final String nameAr;

  @HiveField(3)
  final String descriptionEn;

  @HiveField(4)
  final String descriptionAr;

  @HiveField(5)
  final double price;

  @HiveField(6)
  final double? discountPrice;

  @HiveField(7)
  final List<String> images;

  @HiveField(8)
  final String categoryId;

  @HiveField(9)
  final int stock;

  @HiveField(10)
  final bool isPopular;

  @HiveField(11)
  final bool isAvailable;

  @HiveField(12)
  final DateTime createdAt;

  @HiveField(13)
  final DateTime updatedAt;

  const ProductHiveModel({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.price,
    this.discountPrice,
    required this.images,
    required this.categoryId,
    required this.stock,
    required this.isPopular,
    required this.isAvailable,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductHiveModel.fromProductModel(ProductModel model) {
    return ProductHiveModel(
      id: model.id,
      nameEn: model.nameEn,
      nameAr: model.nameAr,
      descriptionEn: model.descriptionEn,
      descriptionAr: model.descriptionAr,
      price: model.price,
      discountPrice: model.discountPrice,
      images: model.images,
      categoryId: model.categoryId,
      stock: model.stock,
      isPopular: model.isPopular,
      isAvailable: model.isAvailable,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  ProductEntity toEntity() {
    return ProductEntity(
      id: id,
      nameEn: nameEn,
      nameAr: nameAr,
      descriptionEn: descriptionEn,
      descriptionAr: descriptionAr,
      price: price,
      discountPrice: discountPrice,
      images: images,
      categoryId: categoryId,
      stock: stock,
      isPopular: isPopular,
      isAvailable: isAvailable,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}