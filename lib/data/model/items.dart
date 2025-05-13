class ItemsModel {
  int? itemId;
  String? itemName;
  String? itemNameAr;
  String? itemDescription;
  String? itemDescriptionAr;
  String? itemImage;
  int? itemCount;
  bool? itemActive;
  double? itemPrice;
  double? itemDiscount;
  String? itemDate;
  int? categoryId;
  String? categoriesName;
  String? categoriesNameAr;
  String? categoriesImage;
  bool? fav;
  double? itemdisPrice;

  ItemsModel({
    this.itemId,
    this.itemName,
    this.itemNameAr,
    this.itemDescription,
    this.itemDescriptionAr,
    this.itemImage,
    this.itemCount,
    this.itemActive,
    this.itemPrice,
    this.itemDiscount,
    this.itemDate,
    this.categoryId,
    this.categoriesName,
    this.categoriesNameAr,
    this.categoriesImage,
    this.fav,
    this.itemdisPrice,
  });

  factory ItemsModel.fromJson(Map<String, dynamic> json) {
    return ItemsModel(
      itemId: json['itemId'] as int?,
      itemName: json['itemName'] as String?,
      itemNameAr: json['itemNameAr'] as String?,
      itemDescription: json['itemDescription'] as String?,
      itemDescriptionAr: json['itemDescriptionAr'] as String?,
      itemImage: json['itemImage'] as String?,
      itemCount: json['itemCount'] as int?,
      itemActive: json['itemActive'] as bool?,
      itemPrice: (json['itemPrice'] is int) 
          ? (json['itemPrice'] as int).toDouble() 
          : json['itemPrice'] as double?,
      itemDiscount: json['itemDiscount'] as double?,
      itemDate: json['itemDate'] as String?,
      categoryId: json['categoryId'] as int?,
      categoriesName: json['categoriesName'] as String?,
      categoriesNameAr: json['categoriesNameAr'] as String?, // Fixed naming
      categoriesImage: json['categoriesImage'] as String?,
      fav: json["fave"] as bool,
      itemdisPrice:(json['itemdisPrice'] is int) 
          ? (json['itemdisPrice'] as int).toDouble() 
          : json['itemdisPrice'] as double?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'itemId': itemId,
      'itemName': itemName,
      'itemNameAr': itemNameAr,
      'itemDescription': itemDescription,
      'itemDescriptionAr': itemDescriptionAr,
      'itemImage': itemImage,
      'itemCount': itemCount,
      'itemActive': itemActive,
      'itemPrice': itemPrice,
      'itemDiscount': itemDiscount,
      'itemDate': itemDate,
      'categoryId': categoryId,
      'categoriesName': categoriesName,
      'categoriesNameAr': categoriesNameAr, // Fixed naming
      'categoriesImage': categoriesImage,
      'fave':fav,
      'itemdisPrice':itemdisPrice,
    };
  }
}
