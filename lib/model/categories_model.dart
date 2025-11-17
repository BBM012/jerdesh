class CategoryModel {
   int? id;             
   int? numOfAds;       
   String name;         
   String? icon;        
   String? image;       
   String? color;        
   int? order;           

  CategoryModel({
    this.id,
    this.numOfAds,
    required this.name,
    this.icon,
    this.image,
    this.color,
    this.order,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? 0,
      numOfAds: json['num_of_ads'] ?? 0,
      name: json['name'] ?? "",
      icon: json['icon'],
      image: json['image'],
      color: json['color'] ?? "#FFFFFF",
      order: json['order'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "num_of_ads": numOfAds,
      "name": name,
      "icon": icon,
      "image": image,
      "color": color,
      "order": order,
    };
  }
}