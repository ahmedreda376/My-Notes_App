abstract class AuthStates {}

class Initialstate extends AuthStates {}

// Signin States

class TogglePassword extends AuthStates{}

class LoadingSignin extends AuthStates {}

class SuccessSignin extends AuthStates {}

class FaliareSignin extends AuthStates {
  final String errMsg;
  FaliareSignin({required this.errMsg});
}

//  Signin States



class LoadingSignup extends AuthStates {}

class SuccessSignup extends AuthStates {}

class FaliareSignup extends AuthStates {
  final String errMsg;
  FaliareSignup({required this.errMsg});
}
