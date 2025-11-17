class PopularModel {
  int? id;
  int? numOfAds;
  String? color;
  String? name;
  bool? isPopular;
  String? image;
  int? order;
  int? isPopularOrder;
  int? parent;

  PopularModel(
      {this.id,
      this.numOfAds,
      this.color,
     required this.name,
      this.isPopular,
      this.image,
      this.order,
      this.isPopularOrder,
      required this.parent});

  PopularModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    numOfAds = json['num_of_ads'];
    color = json['color'];
    name = json['name'];
    isPopular = json['is_popular'];
    image = json['image'];
    order = json['order'];
    isPopularOrder = json['is_popular_order'];
    parent = json['parent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['num_of_ads'] = this.numOfAds;
    data['color'] = this.color;
    data['name'] = this.name;
    data['is_popular'] = this.isPopular;
    data['image'] = this.image;
    data['order'] = this.order;
    data['is_popular_order'] = this.isPopularOrder;
    data['parent'] = this.parent;
    return data;
  }
}