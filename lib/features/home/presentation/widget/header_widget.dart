import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/appbutton.dart';
import '../../../auth/login/presentation/screen/log_in.dart';
import '../../../create_note/presentation/screen/create_note_screen.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return   Row(
      children: [
        Expanded(
          child: AppButton(

            function: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CreateNewNoteScreen(),
                ),
              );
            },
            buttonTxt: "Add Note",
          ),
        ),
        SizedBox(width: 17),
        Expanded(
          child: AppButton(

            function: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LogIn ()),
              );
            },
            buttonTxt: "Logout",
          ),
        ),
      ],
    );

  }
}