import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jerdesh_moscow/bloc/auth_bloc.dart';
import 'package:jerdesh_moscow/bloc/bloc/category_bloc.dart';
import 'package:jerdesh_moscow/ui/pages/splash/splash_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => AuthBloc()),
      BlocProvider(create: (context)=> CategoryBloc()),
      ],
      child: MaterialApp(home: SplashPage()),
    );
  }
}
