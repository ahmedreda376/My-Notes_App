import 'package:flutter/material.dart';
import 'package:flutter_application_1/Core/themes/app_thems.dart';
import 'package:flutter_application_1/Core/widgets/custom_button.dart';
import 'package:flutter_application_1/features/Auth/Presentation/Manager/auth_cubit.dart';
import 'package:flutter_application_1/features/Auth/Presentation/Manager/auth_states.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_formfield.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_have_account.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_show_snakbar.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_top_image.dart';
import 'package:flutter_application_1/features/Auth/Presentation/screens/signup_screen.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_validation.dart';
import 'package:flutter_application_1/features/Home/presentation/screens/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final name_controller = TextEditingController();

  final email_controller = TextEditingController();

  final password_controller = TextEditingController();

  final form_key = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthCubit>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomTopImage(title: 'Login'),

            Form(
              key: form_key,
              child: Column(
                children: [
                  //Email Field
                  CustomFormfield(
                    validator: (value) {
                      return validate(value);
                    },
                    controller: email_controller,
                    hintText: 'Email',
                    prefexIcon: Icons.email,
                  ),

                  //Password Field
                  BlocBuilder<AuthCubit, AuthStates>(
                    builder: (context, state) {
                      return CustomFormfield(
                        validator: (value) {
                          return validate(value);
                        },
                        controller: password_controller,
                        hintText: 'Password',
                        prefexIcon: Icons.lock,
                        isSecure: auth.showLoginPassword,
                        suffixIcon: IconButton(
                          onPressed: () {
                            auth.toggleLoginPassword(); 
                          },
                          icon: Icon(
                            auth.showLoginPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      );
                    },
                  ),
                  //Forget your password
                  Text(
                    'Forget your password?',
                    style: TextStyle(
                      color: AppThems.PrimaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  //SignUp Button
                  BlocConsumer<AuthCubit, AuthStates>(
                    listener: (context, state) {
                      if (state is FaliareSignin) {
                        showsnakbar(
                          context: context,
                          title: state.errMsg,
                          color: Colors.red,
                        );
                      } else if (state is SuccessSignin) {
                        showsnakbar(
                          context: context,
                          title: 'Welcome To Home Page',
                          color: Colors.green,
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => HomePage()),
                        );
                      }
                    },
                    builder: (context, state) {
                      return CustomButton(
                        name: state is LoadingSignin
                            ? 'Loading....'
                            : 'Sign in',
                        onpressed: () {
                          if (form_key.currentState!.validate() &&
                              state is! LoadingSignin) {
                            auth.signIn(
                              email: email_controller.text,
                              password: password_controller.text,
                            );
                          }
                        },
                      );
                    },
                  ),
                  //dO you have account
                  CustomHaveAccount(
                    have_account: 'Don\'t have an account?',
                    signin_or_signup: 'Sign Up',
                    onpressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignupScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),

            //Name field
          ],
        ),
      ),
    );
  }
}
