import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:greeno_app/features/home/domain/usecases/search_products_use_case.dart';
import 'package:greeno_app/features/home/presentation/cubit/home_state.dart';

import '../../domain/usecases/get_banners_use_case.dart';
import '../../domain/usecases/get_categories_use_case.dart';
import '../../domain/usecases/get_products_use_case.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetCategoriesUseCase getCategoriesUseCase;
  final GetProductsUseCase getProductsUseCase;
  final GetBannersUseCase getBannersUseCase;
  final SearchProductsUseCase searchProductsUseCase;

  HomeCubit({
    required this.getCategoriesUseCase,
    required this.getProductsUseCase,
    required this.getBannersUseCase,
    required this.searchProductsUseCase
  }) : super(const HomeInitial());

  void searchProducts(String query){
    final currentState = state;
    if(currentState is! HomeLoaded) return;
    final result = searchProductsUseCase(
      products: currentState.products,
      query: query,
    );
    emit(currentState.copyWith(
      searchQuery: query,
      filteredProducts: result,
    ));
  }
  Future<void> loadHome() async {
    emit(const HomeLoading());

    final categoriesResult = await getCategoriesUseCase();
    final productsResult = await getProductsUseCase(
      limit: 10,
    );
    final bannersResult = await getBannersUseCase();

    categoriesResult.fold(
          (failure) {
        emit(HomeError(message: failure.message));
        return;
      },
          (categories) {
        productsResult.fold(
              (failure) {
            emit(HomeError(message: failure.message));
            return;
          },
              (productPage) {
            bannersResult.fold(
                  (failure) {
                emit(HomeError(message: failure.message));
                return;
              },
                  (banners) {
                emit(
                  HomeLoaded(
                    categories: categories,
                    products: productPage.products,
                    banners: banners,
                    hasMore: productPage.hasMore,
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Future<void> loadMoreProducts() async {
    final currentState = state;

    if (currentState is! HomeLoaded) return;

    if (!currentState.hasMore || currentState.isLoadingMore) {
      return;
    }

    emit(currentState.copyWith(isLoadingMore: true));

    final result = await getProductsUseCase(
      limit: 10,
      loadMore: true,
    );

    result.fold(
          (failure) {
        emit(currentState.copyWith(isLoadingMore: false));
      },
          (productPage) {
        final updatedProducts = [
          ...currentState.products,
          ...productPage.products,
        ];

        final updatedFilteredProducts = searchProductsUseCase(
          products: updatedProducts,
          query: currentState.searchQuery,
        );

        emit(
          currentState.copyWith(
            products: updatedProducts,
            filteredProducts: updatedFilteredProducts,
            hasMore: productPage.hasMore,
            isLoadingMore: false,
          ),
        );
      },
    );
  }

}