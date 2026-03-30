// ignore_for_file: file_names, unnecessary_string_interpolations, prefer_const_constructors

import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whms/Constant/Screen.dart';
//import 'package:device_info_plus/device_info_plus.dart';
import 'package:share/share.dart';
import 'package:whms/DB/DBHelper.dart';
import 'UserDetails.dart';
import 'package:platform_device_id/platform_device_id.dart';
///  30-07-2022
class Configuration {
  DBHelper dbHelper = DBHelper();
 static String appVersion = '1.0.1';
 static String appVersionBM = '2.2.5';//1.1.5
 static String dateofRelease = '';
 static String dateOfUpdate = '';

  void showDialogBox(String title, String msg, BuildContext context) {
    //print("object");
    showDialog<dynamic>(
      context: context,
      builder: (context) {
        // String contentText = "Content of Dialog";
        return StatefulBuilder(
          builder: (context, setState) {
            final theme = Theme.of(context);
            return AlertDialog(
              title: Center(
                  child: Text(
                "$title",
                style: theme.textTheme.headline6?.copyWith(
                    color: title.toLowerCase().contains('succes')
                        ? Colors.green
                        : title.toLowerCase().contains('error') ||  title.toLowerCase().contains('invalid')
                        || title.toLowerCase().contains(' ') ||
                         title.toLowerCase().contains('wrong') ||
                         title.toLowerCase().contains('try again') ||
                         title.toLowerCase().contains('try again') ||
                         title.toLowerCase().contains('barCode empty')
                            ? Colors.red
                            : Colors.yellow[700]),
              )),
              content: Container(
                //  color: Colors.black12,
                // height: Screens.heigth(context) * 0.4,
                width: Screens.width(context) * 0.8,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "$msg",
                      style: theme.textTheme.bodyText1
                          ?.copyWith(), //color: Colors.grey
                    ),
                    SizedBox(
                      height: Screens.bodyheight(context) * 0.01,
                    ),
                  ],
                ),
              ),
              // actions: [
              //   Center(
              //     child: TextButton(
              //       onPressed: () {
              //         Navigator.pop(context);
              //       },
              //       child: Text(
              //         "Close",
              //         style: theme.textTheme.bodyText1
              //             ?.copyWith(color: Colors.white),
              //       ),
              //       style: ButtonStyle(
              //           backgroundColor:
              //               MaterialStateProperty.all<Color>(Colors.red)),
              //     ),
              //   )
              // ],
            );
          },
        );
      },
    );
  }


    void showDialogBoxSuccess(String title, String msg, BuildContext context) {
    //print("object");
    showDialog<dynamic>(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        // String contentText = "Content of Dialog";
        return StatefulBuilder(
          builder: (context, setState) {
            final theme = Theme.of(context);
            return AlertDialog(
              title: Center(
                  child: Text(
                "$title",
                style: theme.textTheme.headline6?.copyWith(
                    color:Colors.green
                      ),
              )),
              content: Container(
                //  color: Colors.black12,
                // height: Screens.heigth(context) * 0.4,
                width: Screens.width(context) * 0.8,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "$msg",
                      style: theme.textTheme.bodyText1
                          ?.copyWith(), //color: Colors.grey
                    ),
                    SizedBox(
                      height: Screens.bodyheight(context) * 0.01,
                    ),
                  ],
                ),
              ),
              // actions: [
              //   Center(
              //     child: TextButton(
              //       onPressed: () {
              //         // Navigator.pop(context);
              //         // Future.delayed(Duration(seconds: 2),(){
                         
              //       //  });
              //       },
              //       child: Text(
              //         "Close",
              //         style: theme.textTheme.bodyText1
              //             ?.copyWith(color: Colors.white),
              //       ),
              //       style: ButtonStyle(
              //           backgroundColor:
              //               MaterialStateProperty.all<Color>(Colors.red)),
              //     ),
              //   )
              // ],
            );
          },
        );
      },
    );
  }

    void showDeleteDialog(String title, BuildContext context, String Id,String binNo ) {
    //print("object");
    showDialog<dynamic>(
      context: context,
      builder: (context) {
        // String contentText = "Content of Dialog";
        return StatefulBuilder(
          builder: (context, setState) {
            final theme = Theme.of(context);
            return AlertDialog(
              title: Center(
                  child: Text(
                "$title",
                style: theme.textTheme.headline6?.copyWith(
                    color:Colors.red,
                    fontSize: Screens.width(context)*0.04
                      ),
              )),
              actions: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                  TextButton(
                        onPressed: () {
                           Navigator.pop(context);
                          // Future.delayed(Duration(seconds: 2),(){
                        //  });
                        },
                        child: Text(
                          "Cancel",
                          style: theme.textTheme.bodyText1
                              ?.copyWith(color: Colors.white),
                        ),
                        style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all<Color>(Colors.green)),
                      ),
                        TextButton(
                        onPressed: () {
                          // Navigator.pop(context);
                          // Future.delayed(Duration(seconds: 2),(){
                          //    print("Deleted!!..");
                        // });
                        dbHelper.deleteInwardScannedQty(Id, binNo).then((value) {
                          Navigator.pop(context);
                        });
                        },
                        child: Text(
                          "Delete",
                          style: theme.textTheme.bodyText1
                              ?.copyWith(color: Colors.white),
                        ),
                        style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all<Color>(Colors.red)),
                      ),
                  ],
                )
              ],
            );
          },
        );
      },
    );
  }


  // Color case(){
  //   switch 
  // }
   String alignDate(String date){
     var dates = DateTime.parse(date);
          print(
              "${dates.day.toString().padLeft(2, '0')}-${dates.month.toString().padLeft(2, '0')}-${dates.year}");
        return
              "${dates.day.toString().padLeft(2, '0')}-${dates.month.toString().padLeft(2, '0')}-${dates.year}";
  }

  String  currentDate() {
    DateTime now = DateTime.now();
    String dt =   "${now.day.toString()}-${now.month.toString().padLeft(2, '0')}-${now.year.toString().padLeft(2, '0')} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
    return dt;
  }
  
  Future<String> getIP()async{
     MethodChannel _channel = const MethodChannel('get_ip');
     String ip = await _channel.invokeMethod('getIpAdress');
     return ip;
  }

  Future<String> getDeviceID() async {
    String _deviceId = "";
    // final DeviceInfoPlugin deviceInfoPlugin = new DeviceInfoPlugin();
    // try {
    //   if (Platform.isAndroid) {
    //     var build = await deviceInfoPlugin.androidInfo;

    //     _deviceId = build.androidId!; //device id
    //     UserDetails.deviceID = _deviceId;
    //     return Future.value(_deviceId);
    //   } else if (Platform.isIOS) {
    //     var data = await deviceInfoPlugin.iosInfo;
    //     _deviceId = data.identifierForVendor!;
    //     return Future.value(_deviceId);
    //   }else  {
    //     print("if (kIsWeb) ");
    //      var webInfo = await deviceInfoPlugin.webBrowserInfo;
    //       _deviceId =  webInfo.vendor! + webInfo.userAgent! +webInfo.hardwareConcurrency.toString();
    //   }
    // } on PlatformException {
    //   //service package
    //   _deviceId = "Failed to get deviced id";
    //   return Future.value(_deviceId);
    // }
    //if(!mounted) return;
    // setState(() {
    //   deviceId = _deviceId;
    //   print(deviceId);
    // });
   // log("_deviceId: $_deviceId");
   _deviceId  = (await PlatformDeviceId.getDeviceId)!;
  print("_deviceId $_deviceId");
    return Future.value(_deviceId);
  }

  void snackBarRegister(
    BuildContext context,
    String msg,
    String deviceId,
  ) {
    final snackBars = SnackBar(
      //  behavior: SnackBarBehavior.floating,
      //     margin: EdgeInsets.only(
      //       bottom: Screens.bodyheight(context) * 0.18,
      //     ),
        duration: Duration(days: 1),
        content: Text("$msg"),
        action: SnackBarAction(
            label: "Register",
            onPressed: () {
              Share.share(
                'Dear Sir/Madam,\n  Kindly Register My Mobile For WMS App,\n My Device ID : \n $deviceId \n Thanks & Regards',
              );
            }));
    ScaffoldMessenger.maybeOf(context)!.showSnackBar(snackBars);
  }

  SizedBox space1(
    BuildContext context,
  ) {
    return SizedBox(
      height: Screens.bodyheight(context) * 0.01,
    );
  }

  SizedBox space2(
    BuildContext context,
  ) {
    return SizedBox(
      height: Screens.bodyheight(context) * 0.02,
    );
  }

  Padding pad(
    BuildContext context,
  ) {
    return Padding(
      padding: EdgeInsets.only(
          left: Screens.width(context) * 0.04,
          right: Screens.width(context) * 0.04,
          top: Screens.width(context) * 0.02,
          bottom: Screens.width(context) * 0.02),
    );
  }

disableDialog(BuildContext context){
  Navigator.pop(context);
}
}
