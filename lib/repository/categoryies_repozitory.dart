import 'dart:convert';
import 'dart:io';

import 'package:jerdesh_moscow/data/shared_pref.dart';
import 'package:jerdesh_moscow/model/announcements_model.dart';
import 'package:jerdesh_moscow/model/categories_model.dart';



import 'package:http/http.dart' as http;
import 'package:jerdesh_moscow/model/popular_model.dart';
import 'package:jerdesh_moscow/model/profile_model.dart';

class CategoryRepository {
  Future<List<CategoryModel>> getCategory() async {
    final response = await http.get(
      Uri.parse('http://back.jerdeshmoskva.ru/api/v1/categories/'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // "categories" массив болсо
      final List categories = data;

      return categories.map((e) => CategoryModel.fromJson(e)).toList();
    } else {
      throw Exception("Маалымат алуу мүмкүн эмес");
    }
  }

  Future<List<PopularModel>> getPapular() async {
    final response = await http.get(
      Uri.parse('http://back.jerdeshmoskva.ru/api/v1/child-categories/'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List popularies = data;

      return popularies.map((e) => PopularModel.fromJson(e)).toList();
    } else {
      throw Exception('Маалымат алуу мүмкүн эмес');
    }
  }

  Future<AnnouncementsModel> getAnnouncements() async {
    final response = await http.get(
      Uri.parse('http://back.jerdeshmoskva.ru/api/v1/ads/'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return AnnouncementsModel.fromJson(data);
    } else {
      throw Exception('Маалымат алуу мүмкүн эмес');
    }
  }

  Future<ProfileModel?> getProfile() async {
    var response = await http.get(
      Uri.parse('http://back.jerdeshmoskva.ru/api/v1/auth/profile/'),
      headers: {
        HttpHeaders.authorizationHeader: 'token ${SharedPref.getToken()}',
      },
    );

    print('---------profile: ${response.body}');
    print('---------profile: ${SharedPref.getToken()}');

    if (response.statusCode == 200) {
      return ProfileModel.fromJson(jsonDecode(response.body));
    }
  }
}