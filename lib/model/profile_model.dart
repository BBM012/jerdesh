class ProfileModel {
  int? id;
  String? phoneNumber;
  String? email;
  String? fullName;
  String? avatar;
  String? whatsappNumber;
  String? telegramNumber;
  bool? phoneNumberVerified;
  bool? emailConfirmed;
  bool? isSuperuser;

  ProfileModel(
      {this.id,
      this.phoneNumber,
      this.email,
      this. fullName,
      this.avatar,
      this.whatsappNumber,
      this.telegramNumber,
      this.phoneNumberVerified,
      this.emailConfirmed,
      this.isSuperuser});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    phoneNumber = json['phone_number'];
    email = json['email'];
    fullName = json['full_name'];
    avatar = json['avatar'];
    whatsappNumber = json['whatsapp_number'];
    telegramNumber = json['telegram_number'];
    phoneNumberVerified = json['phone_number_verified'];
    emailConfirmed = json['email_confirmed'];
    isSuperuser = json['is_superuser'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['phone_number'] = this.phoneNumber;
    data['email'] = this.email;
    data['full_name'] = this.fullName;
    data['avatar'] = this.avatar;
    data['whatsapp_number'] = this.whatsappNumber;
    data['telegram_number'] = this.telegramNumber;
    data['phone_number_verified'] = this.phoneNumberVerified;
    data['email_confirmed'] = this.emailConfirmed;
    data['is_superuser'] = this.isSuperuser;
    return data;
  }
}