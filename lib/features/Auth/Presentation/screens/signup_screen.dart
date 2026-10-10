import 'package:flutter/material.dart';
import 'package:flutter_application_1/Core/widgets/custom_button.dart';
import 'package:flutter_application_1/features/Auth/Presentation/Manager/auth_cubit.dart';
import 'package:flutter_application_1/features/Auth/Presentation/Manager/auth_states.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_formfield.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_have_account.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_show_snakbar.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_top_image.dart';
import 'package:flutter_application_1/features/Auth/Presentation/screens/signin_screen.dart';
import 'package:flutter_application_1/features/Auth/Presentation/widgets/custom_validation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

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
            CustomTopImage(title: 'Create your account'),

            Form(
              key: form_key,
              child: Column(
                children: [
                  //Name Field
                  CustomFormfield(
                    validator: (value) {
                      return validate(value);
                    },
                    controller: name_controller,
                    hintText: 'Name',
                    prefexIcon: Icons.person,
                  ),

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

                  //SignUp Button
                  BlocConsumer<AuthCubit, AuthStates>(
                    listener: (context, state) {
                      if (state is FaliareSignup) {
                        return showsnakbar(
                          context: context,
                          title: state.errMsg,
                          color: Colors.red,
                        );
                      } else if (state is SuccessSignup) {
                        showsnakbar(
                          context: context,
                          title: 'Account Added Successfuly',
                          color: Colors.green,
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SigninScreen(),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      return CustomButton(
                        name: state is LoadingSignup
                            ? 'Loading....'
                            : 'Sign Up',
                        onpressed: () {
                          if (form_key.currentState!.validate() &&
                              state is! LoadingSignup) {
                            auth.signUp(
                              email: email_controller.text,
                              password: password_controller.text,
                              name: name_controller.text,
                            );
                          }
                        },
                      );
                    },
                  ),

                  CustomHaveAccount(
                    have_account: 'Already have an account?',
                    signin_or_signup: 'Sign in',
                    onpressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SigninScreen()),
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
