class SubCategoryModel {
  int id;
  String title;
  dynamic svg;
  int minPrice;
  int maxPrice;
  dynamic description;
  int prvCnt;
  List<Keyword> keywords;

  SubCategoryModel({
    required this.id,
    required this.title,
    required this.svg,
    required this.minPrice,
    required this.maxPrice,
    required this.description,
    required this.prvCnt,
    required this.keywords,
  });

  factory SubCategoryModel.fromJson(Map<String, dynamic> json) =>
      SubCategoryModel(
        id: json["id"],
        title: json["title"],
        svg: json["svg"],
        minPrice: json["min_price"],
        maxPrice: json["max_price"],
        description: json["description"],
        prvCnt: json["prv_cnt"],
        keywords: List<Keyword>.from(
            json["keywords"].map((x) => Keyword.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "svg": svg,
        "min_price": minPrice,
        "max_price": maxPrice,
        "description": description,
        "prv_cnt": prvCnt,
        "keywords": List<dynamic>.from(keywords.map((x) => x.toJson())),
      };
}

class Keyword {
  String title;

  Keyword({
    required this.title,
  });

  factory Keyword.fromJson(Map<String, dynamic> json) => Keyword(
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
        "title": title,
      };
}
