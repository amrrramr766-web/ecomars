class favoriteM {
  int? favoriteId;
  int? favoriteUsersId;
  int? favoriteItemId;
  int? itemId;
  String? itemName;
  String? itemNameAr;
  String? itemDescription;
  String? itemDescriptionAr;
  String? itemImage;
  int? itemCount;
  bool? itemActive;
  double? itemPrice; // Change to double to handle decimal values
  double? itemDiscount; // Change to double to handle decimal values
  String? itemDate;
  int? categoryId;
  int? userId;

  favoriteM({
    this.favoriteId,
    this.favoriteUsersId,
    this.favoriteItemId,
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
    this.userId,
  });

  favoriteM.fromJson(Map<String, dynamic> json) {
    favoriteId = json['favoriteId'];
    favoriteUsersId = json['favoriteUsersId'];
    favoriteItemId = json['favoriteItemId'];
    itemId = json['itemId'];
    itemName = json['itemName'];
    itemNameAr = json['itemNameAr'];
    itemDescription = json['itemDescription'];
    itemDescriptionAr = json['itemDescriptionAr'];
    itemImage = json['itemImage'];
    itemCount = json['itemCount'];
    itemActive = json['itemActive'];
    itemPrice = (json['itemPrice'] is double) ? json['itemPrice'] : (json['itemPrice'] as num?)?.toDouble();
    itemDiscount = (json['itemDiscount'] is double) ? json['itemDiscount'] : (json['itemDiscount'] as num?)?.toDouble();
    itemDate = json['itemDate'];
    categoryId = json['categoryId'];
    userId = json['userId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['favoriteId'] = favoriteId;
    data['favoriteUsersId'] = favoriteUsersId;
    data['favoriteItemId'] = favoriteItemId;
    data['itemId'] = itemId;
    data['itemName'] = itemName;
    data['itemNameAr'] = itemNameAr;
    data['itemDescription'] = itemDescription;
    data['itemDescriptionAr'] = itemDescriptionAr;
    data['itemImage'] = itemImage;
    data['itemCount'] = itemCount;
    data['itemActive'] = itemActive;
    data['itemPrice'] = itemPrice;
    data['itemDiscount'] = itemDiscount;
    data['itemDate'] = itemDate;
    data['categoryId'] = categoryId;
    data['userId'] = userId;
    return data;
  }
}
