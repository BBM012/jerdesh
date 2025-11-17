// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_event.dart';

import 'package:jerdesh_moscow/model/user_register_model.dart';
import 'package:jerdesh_moscow/ui/pages/widget/button.dart';
import 'package:jerdesh_moscow/ui/pages/widget/text_field.dart';
import 'package:jerdesh_moscow/utils/route.dart';

class PasswordRegisterPage extends StatelessWidget {
  TextEditingController passwordController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  RegisterUserModel registerUserModel;
  PasswordRegisterPage({
    Key? key,
    required this.registerUserModel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
              onPressed: () {
                Mroute.pop(context);
              },
              icon: Icon(Icons.arrow_back_ios_new_rounded)),
          SizedBox(
            height: 45,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Создать пароль'),
              SizedBox(
                height: 10,
              ),
              Text('  Длина пароля должна составлять не менее 6 символов '),
              SizedBox(
                height: 20,
              ),
              MTextfield(
                controller: passwordController,
                hint: 'Новый пароль',
              ),
              SizedBox(
                height: 10,
              ),
              MTextfield(
                controller: _passwordController,
                hint: 'Подтвердите пароль',
              ),
              SizedBox(
                height: 20,
              ),
              Mbutton(
                text: 'Подтвердить',
                onTap: () {
                  registerUserModel.password = _passwordController.text;
                  context.read<AuthBloc>().add(AuthRegisterpasswordEvent(
                      registerUserModel: registerUserModel));
                },
              )
            ],
          ),
        ],
      )),
    );
  }
}
