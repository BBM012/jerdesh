import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_bloc.dart';
import 'package:jerdesh_moscow/model/user_register_model.dart';
import 'package:jerdesh_moscow/ui/pages/auth/register_page.dart';
import 'package:jerdesh_moscow/utils/route.dart';

class AuthPage extends StatelessWidget {
  // const AuthPage({super.key});
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
//  TextEditingController fullnameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 80,
            ),
            const Text(
              'Добро пожаловать',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 24,
            ),
            Text(
              'Введите данные для входа в аккаунт:',
              style: TextStyle(
                  fontSize: 16, color: Color.fromRGBO(161, 175, 191, 1)),
            ),
            //  const SizedBox(height: 24,),Text('Номер телефона'),
            SizedBox(
              height: 8,
            ),
            TextField(
              controller: phoneController,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(32)),
                  hintText: 'Номер телефона'),
            ),
            SizedBox(
              height: 16,
            ),
            // Text('Пароль'),
            SizedBox(
              height: 8,
            ),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(32)),
                  hintText: 'Введите пароль'),
            ),
            SizedBox(
              height: 8,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: Text('Забыли пароль?'),
              ),
            ),
            SizedBox(
              height: 24,
            ),
            SizedBox(
              width: double.infinity,
              child: Container(
                width: double.infinity,
                color: Color(0xff24A2E3),
                child: InkWell(
                    onTap: () {
                      // context.read<AuthBloc>().add(AuthRequestOtp(phone:phoneController.text ));
                    },
                    child: Text(
                      'Войти',
                      style: TextStyle(fontSize: 15, color: Colors.white),
                    )),
              ),
            ),
            Spacer(),
            Center(
              child: InkWell(
                  onTap: () {
                    Mroute.push(
                        context,
                        RegisterPage(
                          registerUserModel: RegisterUserModel(
                            phoneNumber: '',
                            password: passwordController.text,
                          ),
                        ));
                  },
                  child: Text('Еще нет аккаунта? Регистрация')),
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
