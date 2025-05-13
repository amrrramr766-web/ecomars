
class CouponModel {
int? couponID;
  String? couponName;
  int? couponCount;
  int? couponDiscount;
  String? couponExpireDate;


  CouponModel(
       {this.couponID,
      this.couponName,
      this.couponCount,
      this.couponDiscount,
      this.couponExpireDate});

  CouponModel.fromJson(Map<String, dynamic> json) {
    couponID = json['couponID'];
    couponName = json['couponName'];
    couponCount = json['couponCount'];
    couponDiscount = json['couponDiscount'];
    couponExpireDate = json['couponExpireDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['couponID'] = couponID;
    data['couponName'] = couponName;
    data['couponCount'] = couponCount;
    data['couponDiscount'] = couponDiscount;
    data['couponExpireDate'] = couponExpireDate;
    return data;
  }
}
