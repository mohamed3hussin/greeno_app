import 'package:dartz/dartz.dart';
import 'package:greeno_app/core/errors/failures.dart';
import 'package:greeno_app/features/home/domain/repositories/home_repository.dart';

import '../entities/product_page_entity.dart';

class GetProductsUseCase {
  final HomeRepository homeRepository;

  const GetProductsUseCase({required this.homeRepository});

  Future<Either<Failure, ProductPageEntity>> call({
    required int limit,
    bool loadMore = false,
  }) {
    return homeRepository.getProducts(
      limit: limit,
      loadMore: loadMore,
    );
  }
}