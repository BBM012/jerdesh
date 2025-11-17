import 'package:flutter/material.dart';
import 'package:jerdesh_moscow/data/shared_pref.dart';
import 'package:jerdesh_moscow/ui/pages/auth/auth_page.dart';
import 'package:jerdesh_moscow/ui/pages/auth/login_page.dart';
import 'package:jerdesh_moscow/ui/pages/home/home_page.dart';
import 'package:jerdesh_moscow/ui/pages/utils/mroute.dart';
import 'package:jerdesh_moscow/utils/route.dart';

class SplashPage extends StatelessWidget {
   SplashPage({super.key});


  @override
  Widget build(BuildContext context) {
    checAuth(context);
    return Scaffold();
  }

  checAuth(context) async {
    await SharedPref.init();
    SharedPref.clear();
    if (SharedPref.getToken().isEmpty) {
      MRoute.pushReplace(
        context,
        LoginPage(
         
        ),
      );
    } else {
      MRoute.push(
        context,
       HomePage()
      );
    }
  }
}