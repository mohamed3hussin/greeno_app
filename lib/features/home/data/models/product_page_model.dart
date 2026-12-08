import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:greeno_app/features/home/data/models/product_model.dart';

class ProductPageModel {
  final List<ProductModel> products;
  final QueryDocumentSnapshot<Map<String, dynamic>>? lastDocument;
  final bool hasMore;

  const ProductPageModel({
    required this.products,
    required this.lastDocument,
    required this.hasMore,
  });
}