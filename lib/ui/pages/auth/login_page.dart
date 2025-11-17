import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_event.dart';
import 'package:jerdesh_moscow/model/user_register_model.dart';
import 'package:jerdesh_moscow/ui/pages/auth/register_page.dart';
import 'package:jerdesh_moscow/ui/pages/home/state_page.dart';
import 'package:jerdesh_moscow/ui/pages/utils/mroute.dart';
import 'package:jerdesh_moscow/ui/pages/widget/button.dart';
import 'package:jerdesh_moscow/ui/pages/widget/text_field.dart';

class LoginPage extends StatelessWidget {
  TextEditingController phonecontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController namecontroller = TextEditingController();

  LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 100),
              Text('Добро пожаловать'),
              SizedBox(height: 10),
              Text(
                'Введите данные для входа в аккаунт',
                
              ),
              SizedBox(height: 25),
              MTextfield(
                hint: 'Номер телефона',
                controller: phonecontroller,
              ),
              SizedBox(height: 15),
              MTextfield(
                hint: 'Пароль',
                controller: passwordcontroller,
                password: false,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Забыли пароль?',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
                ),
              ),
              SizedBox(height: 25),
              Mbutton(
                text: 'Войти',
                onTap: () {
                  context.read<AuthBloc>().add(
                    AuthLoginpasswordEvent(
                      phoneNumber: phonecontroller.text,
                      password: passwordcontroller.text,
                    ),
                  );
                  MRoute.push(context, StatePage());
                },
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Еще нет аккаунта?', ),
                  InkWell(
                    onTap: () {
                      MRoute.pushReplace(context, RegisterPage(registerUserModel: RegisterUserModel(),));
                    },
                    child: Text('Регистрация', ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}