import 'package:equatable/equatable.dart';

import '../../domain/entities/banner_entity.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/product_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}
class HomeInitial extends HomeState {
  const HomeInitial();
}
class HomeLoading extends HomeState {
  const HomeLoading();
}
class HomeLoaded extends HomeState {
  final List<CategoryEntity> categories;
  final List<ProductEntity> products;
  final List<BannerEntity> banners;

  final String searchQuery;
  final List<ProductEntity> filteredProducts;

  final bool hasMore;
  final bool isLoadingMore;

  const HomeLoaded({
    required this.categories,
    required this.products,
    required this.banners,
    this.searchQuery = '',
    List<ProductEntity>? filteredProducts,
    this.hasMore = true,
    this.isLoadingMore = false,
  }):filteredProducts = filteredProducts ??products;

  HomeLoaded copyWith({
    String? searchQuery,
    List<ProductEntity>? products,
    List<ProductEntity>? filteredProducts,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return HomeLoaded(
      categories: categories,
      products: products ?? this.products,
      banners: banners,
      searchQuery: searchQuery ?? this.searchQuery,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
    categories,
    products,
    banners,
    searchQuery,
    filteredProducts,
    hasMore,
    isLoadingMore,
  ];
}
class HomeError extends HomeState {
  final String message;

  const HomeError({
    required this.message,
  });

  @override
  List<Object?> get props => [
    message,
  ];
}