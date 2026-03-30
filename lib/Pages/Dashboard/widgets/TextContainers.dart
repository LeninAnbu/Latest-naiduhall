import 'package:flutter/material.dart';
import 'package:whms/Constant/TextStyle.dart';

import '../../../Constant/Screen.dart';

class TextContainer extends StatelessWidget {
  const TextContainer({
    Key? key,
    required this.values2, required this.themes,required this.width,required this.height,
  }) : super(key: key);

  final String values2;
  final ThemeData themes;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
        alignment: Alignment.center,
        width:width ,
        height: height,
        decoration: BoxDecoration(
       //   color: Colors.red,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(values2.toString(),
        style:
        themes.textTheme.bodyText1!.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.white)
        ),
  );
  }
}