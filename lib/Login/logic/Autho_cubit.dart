import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lashin/Login/State/Login_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> signIn(String email, String password) async {
    emit(AuthLoading());
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthFailure('Rong Email or Password'));
      print('flag ${auth.currentUser}');
    }
  }

  Future<void> signUp(
      String email, String password, String ConfirmPassword) async {
    emit(AuthLoading());
    if (password == ConfirmPassword) {
      try {
        await auth.createUserWithEmailAndPassword(
            email: email, password: password);
        emit(AuthSuccess());
      } catch (e) {
        emit(AuthFailure(e.toString()));
        print('flag ${auth.currentUser}');
      }
    } else {
      emit(AuthFailure('Password Not Smiller '));
    }
  }

  Future<void> signOut() async {
    await auth.signOut();

    emit(AuthInitial());
  }

  Future<void> resetPassword(String email) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
      emit(AuthPasswordResetSuccess());
    } catch (e) {
      emit(AuthFailure('Rong email Address'));
      print('flag reset pass  ${e}');
    }
  }
}
