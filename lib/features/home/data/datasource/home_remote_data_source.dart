import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:greeno_app/features/home/data/models/banner_model.dart';
import 'package:greeno_app/features/home/data/models/category_model.dart';
import '../models/product_page_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<ProductPageModel> getProducts({
    required int limit,
    QueryDocumentSnapshot<Map<String, dynamic>>? lastDocument,
  });
  Future<List<BannerModel>> getBanners();
}