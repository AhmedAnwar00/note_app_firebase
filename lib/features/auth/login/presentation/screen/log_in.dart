import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutteronline/features/create_note/presentation/screen/create_note_screen.dart';
import 'package:flutteronline/features/home/presentation/screen/home_screen.dart';

import '../../../../../core/utils/colors_manager.dart';
import '../../../../../core/utils/txt_style.dart';
import '../../../../../core/widgets/app_txt_feild.dart';
import '../../../../../core/widgets/appbutton.dart';
import '../../../sign_up/logic/state.dart';
import '../../logic/cubit.dart';
import '../../logic/state.dart';

class LogIn extends StatelessWidget {
   LogIn({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(),
      child: Scaffold(
        backgroundColor: ColorsManager.primaryColor,
        body: BlocConsumer<SignInCubit, SignInStates>(
          listener: (context, state) {
            if (state is SignInSuccessState){
              Navigator.push(context, MaterialPageRoute(builder: (_)=>HomeScreen()));
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Success"),
                    duration: Duration(seconds: 3),
                  )
              );
            }else if (state is SignInErrorState){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage),
                  duration: Duration(seconds: 3),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(40, 100, 40, 0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                
                    Center(
                      child: Text(
                        "Hi, Welcome Back! ",
                        style: TxtStyle.size24Weight700White,
                      ),
                    ),
                
                    SizedBox(height: 40),
                
                    Text(
                        "Email",
                        style: TxtStyle.size14Weight400White
                    ),
                
                    SizedBox(height: 6),
                    AppTxtField(hintText: "example@gmail.com",
                        textEditingController: emailController),
                
                
                    SizedBox(height: 20),
                
                    Text(
                        "Password",
                        style: TxtStyle.size14Weight400White
                    ),
                
                    SizedBox(height: 6),
                
                    AppTxtField(hintText: "Enter Your Password",
                        textEditingController: passwordController),
                    SizedBox(
                      height: 30,
                
                    ),

                    state is SignUpLoadingState
                        ?  Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    ) : AppButton(
                      buttonTxt: 'Login',
                      function: () {
                        context.read<SignInCubit>().signUp(
                          userEmail: emailController.text,
                          userPassword: passwordController.text,
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    AppButton(function: () {
                      context
                          .read<SignInCubit>()
                          .continueWithGoogle();
                    }, buttonTxt: "Continue with google"),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
