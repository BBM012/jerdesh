// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:jerdesh_moscow/model/user_register_model.dart';

class AuthEvent {}

class AuthRequestOtp extends AuthEvent {
  String phoneNumber;
  AuthRequestOtp({
    required this.phoneNumber,
  });
}

class AuthVerifyOtp extends AuthEvent {
  String phoneNumber;
  String otp;
  AuthVerifyOtp({
    required this.phoneNumber,
    required this.otp,
  });
}

class AuthRegisterpasswordEvent extends AuthEvent {
  RegisterUserModel registerUserModel;
  AuthRegisterpasswordEvent({required this.registerUserModel});
}

class AuthLoginpasswordEvent extends AuthEvent {
  String phoneNumber;
  String password;
  AuthLoginpasswordEvent({required this.phoneNumber, required this.password});
}
