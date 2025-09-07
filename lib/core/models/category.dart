import 'package:renvo/core/models/SubCatedory.dart';

class CategoriesModel {
  int id;
  String title;
  String? svg;
  int minPrice;
  int maxPrice;
  List<String>? description;
  List<SubCategoryModel> subCategories;
  int prvCnt;
  List<String> keywords;

  CategoriesModel({
    required this.id,
    required this.title,
    this.svg,
    required this.minPrice,
    required this.maxPrice,
    this.description,
    required this.subCategories,
    required this.prvCnt,
    required this.keywords,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) =>
      CategoriesModel(
        id: json["id"],
        title: json["title"],
        svg: json["svg"],
        minPrice: json["min_price"],
        maxPrice: json["max_price"],
        description: json["description"] != null
            ? List<String>.from(json["description"])
            : null,
        subCategories: List<SubCategoryModel>.from(
            json["subCategories"].map((x) => SubCategoryModel.fromJson(x))),
        prvCnt: json["prv_cnt"],
        keywords: List<String>.from(json["keywords"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "svg": svg,
        "min_price": minPrice,
        "max_price": maxPrice,
        "description": description,
        "subCategories": subCategories.map((x) => x.toJson()).toList(),
        "prv_cnt": prvCnt,
        "keywords": keywords,
      };
}
