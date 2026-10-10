import 'package:flutter/material.dart';
import 'package:flutter_application_1/Core/themes/app_thems.dart';

class CustomHaveAccount extends StatelessWidget {
  const CustomHaveAccount({
    super.key,
    required this.have_account,
    required this.signin_or_signup,
    required this.onpressed,
  });

  final String have_account;
  final String signin_or_signup;
  final VoidCallback onpressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(have_account),
          TextButton(
            onPressed: onpressed,
            child: Text(
              signin_or_signup,
              style: TextStyle(color: AppThems.PrimaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
