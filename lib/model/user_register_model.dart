class RegisterUserModel {
  String? phoneNumber;
  String? password;
  // String? email;
  String? fullName;

  RegisterUserModel({this.phoneNumber, this.password, this.fullName});

  RegisterUserModel.fromJson(Map<String, dynamic> json) {
    phoneNumber = json['phone_number'];
    password = json['password'];
    fullName = json['full_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone_number'] = this.phoneNumber;
    data['password'] = this.password;
    data['full_name'] = this.fullName;
    return data;
  }
}
