import 'dart:convert';

class ProfileModel {
  int id;
  String firstName;
  String lastName;
  String? email;
  String nationalId;
  String dialCountryCode;
  String phone;
  Gender gender;
  IDcard avatar;
  IDcard? iDcard;
  int? customerId;
  int? rate;
  int? ordersCnt;
  int? points;
  int? pointsInSp;
  ProviderModel? provider;
  ProfileModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.email,
    required this.nationalId,
    required this.dialCountryCode,
    required this.phone,
    required this.gender,
    required this.avatar,
    this.iDcard,
    this.customerId,
    this.rate,
    this.ordersCnt,
    this.points,
    this.pointsInSp,
    this.provider,
  });

  factory ProfileModel.fromRawJson(String str) =>
      ProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        email: json["email"],
        nationalId: json["nationalID"],
        dialCountryCode: json["dial_country_code"],
        phone: json["phone"],
        gender: Gender.fromJson(json["gender"]),
        avatar: IDcard.fromJson(json["avatar"]),
        iDcard: IDcard.fromJson(json["IDcard"]),
        customerId: json["customer_id"],
        rate: json["rate"],
        ordersCnt: json["orders_cnt"],
        points: json["points"],
        pointsInSp: json["points_in_sp"],
        provider: json["provider"] != null
            ? ProviderModel.fromJson(json["provider"])
            : null,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "nationalID": nationalId,
        "dial_country_code": dialCountryCode,
        "phone": phone,
        "gender": gender.toJson(),
        "avatar": avatar.toJson(),
        "IDcard": iDcard!.toJson(),
        "customer_id": customerId,
        "rate": rate,
        "orders_cnt": ordersCnt,
        "points": points,
        "points_in_sp": pointsInSp,
        if (provider != null) "provider": provider!.toJson(),
      };
}

class IDcard {
  String originalUrl;

  IDcard({
    required this.originalUrl,
  });

  factory IDcard.fromRawJson(String str) => IDcard.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory IDcard.fromJson(Map<String, dynamic> json) => IDcard(
        originalUrl: json["original_url"],
      );

  Map<String, dynamic> toJson() => {
        "original_url": originalUrl,
      };
}

class Gender {
  int id;
  String name;

  Gender({
    required this.id,
    required this.name,
  });

  factory Gender.fromRawJson(String str) => Gender.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Gender.fromJson(Map<String, dynamic> json) => Gender(
        id: json["id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class ProviderModel {
  int id;
  String name;
  String description;
  String dialCountryCode;
  String phone;
  String email;
  dynamic gender;
  int userId;
  FullAvatar avatar;
  List<FullAvatar> gallery;
  List<Category>? categories;
  List<dynamic> regions;
  double? rate;
  String startAt;
  String endAt;
  ReviewCountByRate reviewCntByRate;
  int reviewsCnt;
  int pendingOrdersCnt;
  int completedOrdersCnt;
  int balance;
  SimpleAddress address;
  int canHaveAChat;
  String status;
  String? rejectReason;

  ProviderModel({
    required this.id,
    required this.name,
    required this.description,
    required this.dialCountryCode,
    required this.phone,
    required this.email,
    required this.gender,
    required this.userId,
    required this.avatar,
    required this.gallery,
    this.categories,
    required this.regions,
    required this.rate,
    required this.startAt,
    required this.endAt,
    required this.reviewCntByRate,
    required this.reviewsCnt,
    required this.pendingOrdersCnt,
    required this.completedOrdersCnt,
    required this.balance,
    required this.address,
    required this.canHaveAChat,
    required this.status,
    this.rejectReason,
  });

  factory ProviderModel.fromJson(Map<String, dynamic> json) => ProviderModel(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        dialCountryCode: json["dial_country_code"].toString(),
        phone: json["phone"].toString(),
        email: json["email"],
        gender: json["gender"],
        userId: json["user_id"],
        avatar: FullAvatar.fromJson(json["avatar"]),
        gallery: List<FullAvatar>.from(
            json["gallery"].map((x) => FullAvatar.fromJson(x))),
        categories: json["categories"] != null
            ? List<Category>.from(
                json["categories"].map((x) => Category.fromJson(x)))
            : [],
        regions: List<dynamic>.from(json["regions"]),
        rate: json["rate"] != null ? (json["rate"] as num).toDouble() : null,
        startAt: json["start_at"],
        endAt: json["end_at"],
        reviewCntByRate: ReviewCountByRate.fromJson(json["review_cnt_by_rate"]),
        reviewsCnt: json["reviews_cnt"],
        pendingOrdersCnt: json["pending_orders_cnt"],
        completedOrdersCnt: json["completed_orders_cnt"],
        balance: json["balance"],
        address: SimpleAddress.fromJson(json["address"]),
        canHaveAChat: json["can_have_a_chat"],
        status: json["status"],
        rejectReason: json["reject_reason"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "dial_country_code": dialCountryCode,
        "phone": phone,
        "email": email,
        "gender": gender,
        "user_id": userId,
        "avatar": avatar.toJson(),
        "gallery": List<dynamic>.from(gallery.map((x) => x.toJson())),
        "categories": categories != null
            ? List<dynamic>.from(categories!.map((x) => x.toJson()))
            : [],
        "regions": List<dynamic>.from(regions),
        "rate": rate,
        "start_at": startAt,
        "end_at": endAt,
        "review_cnt_by_rate": reviewCntByRate.toJson(),
        "reviews_cnt": reviewsCnt,
        "pending_orders_cnt": pendingOrdersCnt,
        "completed_orders_cnt": completedOrdersCnt,
        "balance": balance,
        "address": address.toJson(),
        "can_have_a_chat": canHaveAChat,
        "status": status,
        "reject_reason": rejectReason,
      };
}

class FullAvatar {
  String uuid;
  String originalUrl;
  String mediumUrl;
  String smallUrl;
  String thumbUrl;

  FullAvatar({
    required this.uuid,
    required this.originalUrl,
    required this.mediumUrl,
    required this.smallUrl,
    required this.thumbUrl,
  });

  factory FullAvatar.fromJson(Map<String, dynamic> json) => FullAvatar(
        uuid: json["uuid"],
        originalUrl: json["original_url"],
        mediumUrl: json["medium_url"],
        smallUrl: json["small_url"],
        thumbUrl: json["thumb_url"],
      );
  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "original_url": originalUrl,
        "medium_url": mediumUrl,
        "small_url": smallUrl,
        "thumb_url": thumbUrl,
      };
}

class Category {
  int id;
  String title;
  String svg;
  int minPrice;
  int maxPrice;
  List<dynamic>? description;
  int prvCnt;
  List<dynamic> keywords;

  Category({
    required this.id,
    required this.title,
    required this.svg,
    required this.minPrice,
    required this.maxPrice,
    this.description,
    required this.prvCnt,
    required this.keywords,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["id"],
        title: json["title"],
        svg: json["svg"],
        minPrice: json["min_price"],
        maxPrice: json["max_price"],
        description: json["description"] != null
            ? List<dynamic>.from(json["description"])
            : null,
        prvCnt: json["prv_cnt"],
        keywords: List<dynamic>.from(json["keywords"]),
      );
  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "svg": svg,
        "min_price": minPrice,
        "max_price": maxPrice,
        "description":
            description != null ? List<dynamic>.from(description!) : null,
        "prv_cnt": prvCnt,
        "keywords": List<dynamic>.from(keywords),
      };
}

class ReviewCountByRate {
  int poor;
  int belowAverage;
  int average;
  int good;
  int excellent;

  ReviewCountByRate({
    required this.poor,
    required this.belowAverage,
    required this.average,
    required this.good,
    required this.excellent,
  });

  factory ReviewCountByRate.fromJson(Map<String, dynamic> json) =>
      ReviewCountByRate(
        poor: json["poor"],
        belowAverage: json["below average"],
        average: json["average"],
        good: json["good"],
        excellent: json["excellent"],
      );
  Map<String, dynamic> toJson() => {
        "poor": poor,
        "below average": belowAverage,
        "average": average,
        "good": good,
        "excellent": excellent,
      };
}

class SimpleAddress {
  int id;
  String? title;

  SimpleAddress({
    required this.id,
    this.title,
  });

  factory SimpleAddress.fromJson(Map<String, dynamic> json) =>
      SimpleAddress(id: json["id"], title: json["title"]);
  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
      };
}
