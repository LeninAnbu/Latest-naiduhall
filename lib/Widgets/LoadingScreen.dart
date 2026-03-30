// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:whms/Constant/Screen.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Screens.width(context),
      height: Screens.bodyheight(context),
      color: Colors.white54,
      child: Center(
        // child: CircularProgressIndicator(),
        child: SpinKitCircle(
          size: Screens.width(context) * 0.15,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }
}
