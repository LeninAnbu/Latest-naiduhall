// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:whms/Constant/Screen.dart';

class TextStylez{

   static TextStyle headLine3PadBW(BuildContext context) {
    return TextStyle(
      fontSize: Screens.padingHeight(context)*0.04,
      color: Colors.white,
      fontWeight: FontWeight.bold
    );
  }

   static TextStyle headLine3MABW(BuildContext context) {
    return TextStyle(
      fontSize: Screens.bodyheight(context)*0.04,
      color: Colors.white,
      fontWeight: FontWeight.bold
    );
  }

    static TextStyle subTitle1Pad(BuildContext context) {
    return TextStyle(
      fontSize: Screens.padingHeight(context)*0.035
    );
  }

   static TextStyle subTitle2Pad(BuildContext context) {
    return TextStyle(
      fontSize: Screens.padingHeight(context)*0.03
    );
  }

    static TextStyle body1Pad(BuildContext context) {
    return TextStyle(
      fontSize: Screens.padingHeight(context)*0.025,
    );
  }

   static TextStyle body1PadBW(BuildContext context) {
    return TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: Screens.padingHeight(context)*0.025,
    );
  }

    static TextStyle body2Pad(BuildContext context) {
    return TextStyle(
      fontSize: Screens.padingHeight(context)*0.02,
    );
  }

      static TextStyle body2PadGrey(BuildContext context) {
    return TextStyle(
      fontSize: Screens.padingHeight(context)*0.02,
      color: Colors.grey
    );
  }

}