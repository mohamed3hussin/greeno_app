import 'package:greeno_app/features/home/domain/entities/category_entity.dart';

class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.nameEn,
    required super.nameAr,
    required super.image,
  });

  factory CategoryModel.fromJson(Map<String,dynamic> json, String id){
    return CategoryModel(
        id: id,
        nameEn: json['nameEn'] as String,
        nameAr: json['nameAr'] as String,
        image: json['image'] as String,
    );
  }

  Map<String,dynamic> toJson(){
    return{
      'id':id,
      'nameEn':nameEn,
      'nameAr':nameAr,
      'image':image,
    };

  }

  factory CategoryModel.fromEntity(CategoryEntity entity){
    return CategoryModel(
        id: entity.id,
        nameEn: entity.nameEn,
        nameAr: entity.nameAr,
        image: entity.image,
    );
  }
}