import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutteronline/core/utils/colors_manager.dart';
import 'package:flutteronline/core/widgets/app_txt_feild.dart';

import '../../../../../core/utils/txt_style.dart';
import '../../../../../core/widgets/appbutton.dart';
import '../../logic/cubit.dart';
import '../../logic/state.dart';

class SignUp extends StatelessWidget {
  SignUp({super.key});

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(),
      child: Scaffold(
        backgroundColor: ColorsManager.primaryColor,
        body: BlocConsumer<SignUpCubit, SignUpStates>(
          listener: (context, state) {
           if (state is SignUpSuccessState){
             ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                 content: Text("Success"),
                 duration: Duration(seconds: 3),
               )
             );
           }else if (state is SignUpErrorState){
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
              padding: const EdgeInsets.fromLTRB(30, 100, 30, 0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                
                    Center(
                      child: Text(
                        "Create New Account",
                        style: TxtStyle.size24Weight700White,
                      ),
                    ),
                
                    SizedBox(height: 40),
                
                    Text(
                        "Email",
                        style: TxtStyle.size14Weight400White
                    ),
                
                    SizedBox(height: 10),
                    AppTxtField(hintText: "example@gmail.com",
                        textEditingController: emailController),
                
                
                    SizedBox(height: 25),
                
                    Text(
                        "Password",
                        style: TxtStyle.size14Weight400White
                    ),
                
                    SizedBox(height: 10),
                
                    AppTxtField(hintText: "Enter Your Password",
                        textEditingController: passwordController),
                    SizedBox(
                      height: 30,
                
                    ),

                    state is SignUpLoadingState
                        ? const Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    ) : AppButton(
                      buttonTxt: 'Sign up',
                      function: () {
                        context.read<SignUpCubit>().signUp(
                          userEmail: emailController.text,
                          userPassword: passwordController.text,
                        );
                      },
                    ),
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