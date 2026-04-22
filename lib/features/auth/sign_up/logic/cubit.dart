import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutteronline/features/auth/sign_up/logic/state.dart';

class SignUpCubit extends Cubit<SignUpStates> {
  SignUpCubit() :super(SignUpInitialState());

  Future signUp(
      {required String userEmail, required String userPassword}) async {
    emit(SignUpLoadingState());
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: userEmail, password: userPassword);
      emit(SignUpSuccessState());
    } catch (e){
      emit(SignUpErrorState(e.toString()));
    }
  }
}
