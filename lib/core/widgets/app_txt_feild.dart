import 'package:flutter/material.dart';

import '../utils/colors_manager.dart';
import '../utils/txt_style.dart';

class AppTxtField extends StatelessWidget {
  String hintText;
  TextEditingController textEditingController;

  AppTxtField({
    super.key,
    required this.hintText,
    required this.textEditingController,
  });


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textEditingController,
      style: TxtStyle.size16Weight400White,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TxtStyle.size16Weight400White,
        fillColor: ColorsManager.marron,
        filled: true,


        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: ColorsManager.marron,
          ),
        ),


        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: ColorsManager.primaryColor,
            width: 1,
          ),
        ),
      ),
    );
  }
}
