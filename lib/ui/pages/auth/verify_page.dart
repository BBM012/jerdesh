// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_event.dart';
import 'package:jerdesh_moscow/ui/pages/auth/password_register_page.dart';
import 'package:pinput/pinput.dart';

import 'package:jerdesh_moscow/model/user_register_model.dart';
import 'package:jerdesh_moscow/ui/pages/widget/button.dart';
import 'package:jerdesh_moscow/utils/route.dart';

class PhoneRegisterPage extends StatelessWidget {
  TextEditingController _codecontroller = TextEditingController();

  final RegisterUserModel registerUserModel;
  PhoneRegisterPage({
    Key? key,
    required this.registerUserModel,
  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 80,
            ),
            const Text(
              'Верификация',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 24,
            ),
            Text(
              'Код был отправлен${registerUserModel.phoneNumber}  на выбранный мессенджер ',
              style: const TextStyle(
                  fontSize: 16, color: Color.fromRGBO(161, 175, 191, 1)),
            ),
            const Pinput(
              length: 4,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(
              height: 25,
            ),
            Mbutton(
              text: 'Подтвердить',
              onTap: () {
                context.read<AuthBloc>().add(AuthVerifyOtp(
                    phoneNumber: registerUserModel.phoneNumber!,
                    otp: _codecontroller.text));
                    Mroute.push(context, PasswordRegisterPage(registerUserModel: registerUserModel));
              },
            )
          ],
        ),
      ),
    );
  }
}
