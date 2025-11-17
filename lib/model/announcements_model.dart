class AnnouncementsModel {
  int? count;
  String? next;
  String? previous;
  List<Results>? results;

  AnnouncementsModel({this.count, this.next, this.previous, this.results});

  AnnouncementsModel.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    next = json['next'];
    previous = json['previous'];
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results!.add(new Results.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    data['next'] = this.next;
    data['previous'] = this.previous;
    if (this.results != null) {
      data['results'] = this.results!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Results {
  int? id;
  String? description;
  String? title;
  String? price;
  Category? category;
  ParentCategory? parentCategory;
  User? user;
  String? address;
  String? phoneNumber;
  Metro? metro;
  String? color;
  String? image;
  String? addedDate;
  String? updatedDate;
  String? pinColor;
  String? pinUntil;
  bool? isPinned;
  bool? isPaid;
  int? views;
  String? liftedDate;
  bool? canLift;
  String? canLiftInDays;

  Results(
      {this.id,
      this.description,
      this.title,
      this.price,
      this.category,
      this.parentCategory,
      this.user,
      this.address,
      this.phoneNumber,
      this.metro,
      this.color,
      this.image,
      this.addedDate,
      this.updatedDate,
      this.pinColor,
      this.pinUntil,
      this.isPinned,
      this.isPaid,
      this.views,
      this.liftedDate,
      this.canLift,
      this.canLiftInDays});

  Results.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    title = json['title'];
    price = json['price'];
    category = json['category'] != null
        ? new Category.fromJson(json['category'])
        : null;
    parentCategory = json['parent_category'] != null
        ? new ParentCategory.fromJson(json['parent_category'])
        : null;
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    address = json['address'];
    phoneNumber = json['phone_number'];
    metro = json['metro'] != null ? new Metro.fromJson(json['metro']) : null;
    color = json['color'];
    image = json['image'];
    addedDate = json['added_date'];
    updatedDate = json['updated_date'];
    pinColor = json['pin_color'];
    pinUntil = json['pin_until'];
    isPinned = json['is_pinned'];
    isPaid = json['is_paid'];
    views = json['views'];
    liftedDate = json['lifted_date'];
    canLift = json['can_lift'];
    canLiftInDays = json['can_lift_in_days'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['description'] = this.description;
    data['title'] = this.title;
    data['price'] = this.price;
    if (this.category != null) {
      data['category'] = this.category!.toJson();
    }
    if (this.parentCategory != null) {
      data['parent_category'] = this.parentCategory!.toJson();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['address'] = this.address;
    data['phone_number'] = this.phoneNumber;
    if (this.metro != null) {
      data['metro'] = this.metro!.toJson();
    }
    data['color'] = this.color;
    data['image'] = this.image;
    data['added_date'] = this.addedDate;
    data['updated_date'] = this.updatedDate;
    data['pin_color'] = this.pinColor;
    data['pin_until'] = this.pinUntil;
    data['is_pinned'] = this.isPinned;
    data['is_paid'] = this.isPaid;
    data['views'] = this.views;
    data['lifted_date'] = this.liftedDate;
    data['can_lift'] = this.canLift;
    data['can_lift_in_days'] = this.canLiftInDays;
    return data;
  }
}

class Category {
  int? id;
  String? name;
  String? color;
  String? image;

  Category({this.id, this.name, this.color, this.image});
  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    color = json['color'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['color'] = this.color;
    data['image'] = this.image;
    return data;
  }
}

class ParentCategory {
  int? id;
  String? name;
  String? color;
  String? image;
  int? order;

  ParentCategory({this.id, this.name, this.color, this.image, this.order});

  ParentCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    color = json['color'];
    image = json['image'];
    order = json['order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['color'] = this.color;
    data['image'] = this.image;
    data['order'] = this.order;
    return data;
  }
}

class User {
  int? id;
  String? fullName;
  String? avatar;
  String? phoneNumber;

  User({this.id, this.fullName, this.avatar, this.phoneNumber});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    avatar = json['avatar'];
    phoneNumber = json['phone_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['id'] = this.id;
    data['full_name'] = this.fullName;
    data['avatar'] = this.avatar;
    data['phone_number'] = this.phoneNumber;
    return data;
  }
}

class Metro {
  int? id;
  String? name;
  String? image;

  Metro({this.id, this.name, this.image});

  Metro.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['image'] = this.image;
    return data;
  }
}