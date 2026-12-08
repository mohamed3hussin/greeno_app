import 'package:dartz/dartz.dart';
import 'package:greeno_app/core/errors/failures.dart';
import 'package:greeno_app/features/home/domain/entities/banner_entity.dart';
import 'package:greeno_app/features/home/domain/entities/category_entity.dart';
import '../entities/product_page_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure,List<CategoryEntity>>> getCategories();
  Future<Either<Failure, ProductPageEntity>> getProducts({
    required int limit,
    bool loadMore = false,
  });
  Future<Either<Failure,List<BannerEntity>>> getBanners();
}