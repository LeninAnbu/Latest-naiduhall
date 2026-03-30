// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Pages/Dashboard/screens/Dashboard.dart';
import 'package:whms/Pages/Outward/OutWardList.dart';


class OutWardMain extends StatefulWidget {
  const OutWardMain({Key? key}) : super(key: key);

  @override
  State<OutWardMain> createState() => OutWardMainState();
}

class OutWardMainState extends State<OutWardMain> {
  bool wrapContainer = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    return WillPopScope(
      onWillPop:onbackpress ,
      child: Scaffold(
        appBar: appBar(context, "OutWard",Color(0xff6FA6E7)),
        body: Container(
            width: Screens.width(context),
            height: Screens.bodyheight(context),
            //   color: Colors.red,
            child: Center(
                // child: Text("data"),
                // child: InkWell(
                //   onTap: (){
                //        setState(() {
                //    wrapContainer = !wrapContainer;
                //      });
                //   },
                child: Container(
                    //    padding: EdgeInsets.symmetric(vertical: Screens.bodyheight(context)*0.01,horizontal: Screens.width(context)*0.02),
                    width: Screens.width(context) * 0.8,
                    height
                        : Screens.bodyheight(context) * 0.7,
                    decoration: BoxDecoration(
                          color: themes.primaryColor.withOpacity(0.8),
                       // color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: themes.primaryColor.withOpacity(0.8),
                            width: 3),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 5,
                              blurRadius: 5)
                        ]),
                    child: 
                       Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                              alignment: Alignment.center,
                              width: Screens.width(context),
                              height: Screens.bodyheight(context)*0.1,
                          //    color: Colors.red,
                              child: Text("WMS -Outward",
                              style: themes.textTheme.headline5!.copyWith(
                                //fontSize: 28,
                                color: Colors.white),
                              ),
                            ),
                           Container(
                               alignment: Alignment.center,
                              width: Screens.width(context),
                              height: Screens.bodyheight(context)*0.4,
                            //  color: Colors.red,
                              child: Center(
                                child: Icon(Icons.qr_code,
                                size: Screens.bodyheight(context)*0.35,//8
                                ),
                             
                                                   ),
                           ),
                           Container(
                               alignment: Alignment.center,
                              width: Screens.width(context),
                              height: Screens.bodyheight(context)*0.07,
                          //  color: Colors.red,
                               child: Text("Click the icon to scan",
                              style: themes.textTheme.headline6!.copyWith(color: Colors.white,
                             // fontSize: 30
                              ),
                             
                          ),
                           ),
                      
                           InkWell(
                             onTap: (){
                               Navigator.push(context, MaterialPageRoute(builder: (context) => OutWardList()));
                             },
                             child: Container(
                               alignment: Alignment.center,
                              width: Screens.width(context),
                              height: Screens.bodyheight(context)*0.07,
                                               //  color: Colors.red,
                              child: Text("List all pending outward",
                              style: themes.textTheme.titleLarge!.copyWith(color: Colors.white, 
                             // fontSize: 30
                              ),
                              ),
                            ),
                           ),
                        ],
                      ),
                    )), )
             //   ),
                ),
    );
    
  }
   DateTime? currentBackPressTime;
  Future<bool> onbackpress() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 1)) {
      currentBackPressTime = now;
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => Dashboard()),
          (route) => false);
      return Future.value(false);
    }
    return Future.value(false);
  }
}
  // 