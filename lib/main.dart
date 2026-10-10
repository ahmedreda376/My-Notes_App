import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/Auth/Data/repo/autth_repo.dart';
import 'package:flutter_application_1/features/Auth/Presentation/Manager/auth_cubit.dart';
import 'package:flutter_application_1/features/Home/Data/repo/notes_repo.dart';
import 'package:flutter_application_1/features/Home/presentation/manager/notescubit.dart';
import 'package:flutter_application_1/features/Home/presentation/screens/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => Notescubit(noterepo: NotesRepo()),),
        BlocProvider(create: (context) => AuthCubit(authRepo: AuthRepo()),),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:  HomePage(),
      ),
    );
  }
}

