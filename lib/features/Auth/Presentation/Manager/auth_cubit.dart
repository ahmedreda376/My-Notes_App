import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/features/Auth/Data/repo/autth_repo.dart';
import 'package:flutter_application_1/features/Auth/Presentation/Manager/auth_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AuthCubit extends Cubit<AuthStates> {
  AuthCubit({required this._authRepo}) : super(Initialstate());

  final AuthRepo _authRepo;

  bool showLoginPassword = false;
  bool showRegiserPassword = false;


//toggleLoginPassword
  void toggleLoginPassword() {
    showLoginPassword = !showLoginPassword;
    emit(TogglePassword());
  }


//toggleRegisterPassword
  void toggleRegisterPassword() {
    showRegiserPassword = !showRegiserPassword;
    emit(TogglePassword());
  }


//signIn
  Future<void> signIn({required String email, required String password}) async {
    emit(LoadingSignin());

    final res = await _authRepo.signIn(email: email, password: password);

    res.fold(
      (err) {
        emit(FaliareSignin(errMsg: err));
      },
      (_) {
        emit(SuccessSignin());
      },
    );
  }



//signUp
  Future<void> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(LoadingSignup());

    final res = await _authRepo.signUp(
      name: name,
      email: email,
      password: password,
    );

    res.fold(
      (err) {
        emit(FaliareSignup(errMsg: err));
      },
      (_) {
        emit(SuccessSignup());
      },
    );
  }


}
