import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutteronline/features/auth/login/logic/state.dart';
import 'package:google_sign_in/google_sign_in.dart';

class SignInCubit extends Cubit<SignInStates> {
  SignInCubit() :super(SignInInitialState());

  Future signUp(
      {required String userEmail, required String userPassword}) async {
    emit(SignInLoadingState());
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: userEmail, password: userPassword);
      emit(SignInSuccessState());
    } catch (e){
      emit(SignInErrorState(errorMessage: e.toString()));
    }
  }
  Future continueWithGoogle()async{
    emit(SignInLoadingState());
    try{
      final GoogleSignInAccount? signIn = await GoogleSignIn().signIn();
      if (signIn == null) {
        emit(SignInErrorState(errorMessage: "continue with google is canceled"));
        return;
      }
      final GoogleSignInAuthentication googleSignIn =
      await signIn.authentication;

      final auth = GoogleAuthProvider.credential(
        accessToken: googleSignIn.accessToken,
        idToken: googleSignIn.idToken,
      );
      await FirebaseAuth.instance.signInWithCredential(auth);
      emit(SignInSuccessState());
    } catch (e) {
      print ("======== google error $e");
      emit (SignInErrorState(errorMessage: e.toString()));
    }
  }
}