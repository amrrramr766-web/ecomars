class Categories {
  int? id;
  String? name;
  String? nameAr;
  String? image;
  String? createdAt;

  Categories({this.id, this.name, this.nameAr, this.image, this.createdAt });

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameAr = json['nameAr'];
    image = json['image'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['nameAr'] = nameAr;
    data['image'] = image;
    data['createdAt'] = createdAt;
    return data;
  }
}