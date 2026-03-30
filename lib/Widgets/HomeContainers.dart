import 'package:flutter/material.dart';

class HomeContainer extends StatelessWidget {
  final double Containerwidth; 
  final double Containerheight; 
  final Color containerColor;
  final Color scndContainerColor;
 final double scndContainerwidth; 
  final double scndContainerheight; 
   final double thirdContainerwidth; 
  final double thirdContainerheight; 

  final Widget icon;
  final Widget text;
  const HomeContainer({
    Key? key,
  required this.Containerwidth, 
  required this.Containerheight,
  required this.containerColor,
  required this.scndContainerColor,
  required this.icon,
  required this.text,
 required this.scndContainerwidth, 
 required this.scndContainerheight, 
required  this.thirdContainerwidth, 
 required this.thirdContainerheight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  Container(
      alignment: Alignment.center,
        width: Containerwidth,
        height: Containerheight,
        decoration: BoxDecoration(
            color: containerColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 2,
                  blurRadius: 10)
            ]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              width: scndContainerwidth,
              height:scndContainerheight,
              decoration: BoxDecoration(
                  color: scndContainerColor,
                  borderRadius: BorderRadius.circular(20)),
              child: icon
            ),
            Container(
              alignment: Alignment.center,
              width:thirdContainerwidth,
              height:thirdContainerheight,
              child: text
            ),
          ],
        ),
     
    );
  }
}
