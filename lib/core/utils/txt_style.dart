import 'package:flutter/material.dart';

import 'colors_manager.dart';

class TxtStyle {
  static TextStyle size16Weight400White = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: ColorsManager.white
  );
  static TextStyle size24Weight700White = TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: ColorsManager.moreWhite
  );
  static TextStyle size14Weight400White = TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: ColorsManager.moreWhite
  );
  static TextStyle size16Weight600Black = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: ColorsManager.primaryColor
  );
}
