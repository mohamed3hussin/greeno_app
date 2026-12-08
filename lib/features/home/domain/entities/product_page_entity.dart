
import 'package:equatable/equatable.dart';
import 'package:greeno_app/features/home/domain/entities/product_entity.dart';

class ProductPageEntity extends Equatable {
  final List<ProductEntity> products;
  final bool hasMore;

  const ProductPageEntity({
    required this.products,
    required this.hasMore,
  });

  @override
  List<Object?> get props => [products, hasMore];
}
