class CARTMODEL {
  int? cartItemId;
  int? cartUserId;
  double? totalPrice;
  int? countItems;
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

  CARTMODEL(
      {this.cartItemId,
      this.cartUserId,
      this.totalPrice,
      this.countItems,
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
      this.categoryId});

  CARTMODEL.fromJson(Map<String, dynamic> json) {
    cartItemId = json['cartItemId'];
    cartUserId = json['cartUserId'];
    totalPrice = json['totalPrice'];
    countItems = json['countItems'];
    itemId = json['itemId'];
    itemName = json['itemName'];
    itemNameAr = json['itemNameAr'];
    itemDescription = json['itemDescription'];
    itemDescriptionAr = json['itemDescriptionAr'];
    itemImage = json['itemImage'];
    itemCount = json['itemCount'];
    itemActive = json['itemActive'];
    itemPrice = json['itemPrice'];
    itemDiscount = json['itemDiscount'];
    itemDate = json['itemDate'];
    categoryId = json['categoryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cartItemId'] = cartItemId;
    data['cartUserId'] = cartUserId;
    data['totalPrice'] = totalPrice;
    data['countItems'] = countItems;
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
    return data;
  }
}