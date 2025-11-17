import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:jerdesh_moscow/data/shared_pref.dart';
import 'package:jerdesh_moscow/model/user_register_model.dart';

class AuthRepository {
  Future<bool> sendOtpViaWhatsapp(String phoneNumber) async {
    final url = Uri.parse(
      'http://back.jerdeshmoskva.ru/api/v1/auth/request-otp/',
    );

    try {
      print('---phone_number:$phoneNumber');
      final response = await http.post(
        url,
        headers: {'Content-type': 'application/json'},
        body: jsonEncode({'phone_number': phoneNumber, 'method': 'whatsapp'}),
      );
      print('Response body : ${response.body}');
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('Ошибка при отправке ОТР : $e');
      return false;
    }
  }

  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    final response = await http.post(
      Uri.parse('http://back.jerdeshmoskva.ru/api/v1/auth/verify-otp/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'phone_number': phoneNumber, 'otp': otp}),
    );
    // var token = jsonEncode(response.body);

    print('--------------------token$phoneNumber');
    print('--------response:${response.body}');
    print('--------response:${response.statusCode}');
    return response.statusCode == 201 || response.statusCode == 200;
  }

  Future<bool> registerPassword(RegisterUserModel register) async {
    var response = await http.post(
      Uri.parse('http://back.jerdeshmoskva.ru/api/v1/auth/register/'),
      body: jsonEncode({
        "phone_number": register.phoneNumber ?? "",
        "password": register.password ?? "",
        "full_name": register.fullName ?? "",
      }),
      headers: {'Content-Type': 'application/json'},
    );
    print('------registerr');
    if (response.statusCode == 201 || response.statusCode == 200) {
      String resp = response.body;
      Map map = jsonDecode(resp);
      String token = map['token_key'];
      SharedPref.setToken(token);
    }

    print('------response:${response.body}');
    print('-------response:${response.statusCode}');
    return response.statusCode == 201 || response.statusCode == 200;
  }

  Future<bool> loginPassword(String phoneNumber, String password) async {
    var response = await http.post(
      Uri.parse('http://back.jerdeshmoskva.ru/api/v1/auth/login/'),
      body: jsonEncode({'phone_number': phoneNumber, 'password': password}),
      headers: {'Content-Type': 'application/json'},
    );
    print('------login');
    print('------response:${phoneNumber}');
    if (response.statusCode == 201 || response.statusCode == 200) {
      String resp = response.body;
      Map map = jsonDecode(resp);
      String token = map['token_key'];
      SharedPref.setToken(token);
    }
    print('------response:${response.body}');
    print('-------response:${response.statusCode}');
    return response.statusCode == 201 || response.statusCode == 200;
  }
}
