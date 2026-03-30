import 'package:flutter/material.dart';

class RoundContainer extends StatelessWidget {
  const RoundContainer({
    Key? key,
    required this.child,
    required this.color
  }) : super(key: key);

  //final Icon? child;

  final Widget? child;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
     alignment: Alignment.center,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,//Colors.deepPurpleAccent[100],
        shape: BoxShape.circle,
      ),
      child: child
    );
  }
}