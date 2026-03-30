// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers, prefer_const_literals_to_create_immutables

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:sqflite/sqflite.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Constant/TextStyle.dart';
import 'package:whms/Pages/Dashboard/screens/Dashboard.dart';

import 'InwardList.dart';

class ImwardMain extends StatefulWidget {
  const ImwardMain({Key? key}) : super(key: key);

  @override
  State<ImwardMain> createState() => _ImwardPage1State();
}

class _ImwardPage1State extends State<ImwardMain> {
  bool wrapContainer = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        wrapContainer = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    return WillPopScope(
      onWillPop: onbackpress,
      child: Scaffold(
          appBar: appBar(context, "Inward",Color(0xff6FE77B)),
          body: Container(
            width: Screens.width(context),
            height: Screens.bodyheight(context),
            //   color: Colors.red,
            child: startScan == false
                ? Center(
                    child: Container(
                    //    padding: EdgeInsets.symmetric(vertical: Screens.bodyheight(context)*0.01,horizontal: Screens.width(context)*0.02),
                    width: Screens.width(context) * 0.8,
                    height: Screens.bodyheight(context) * 0.7,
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
                        //   FittedBox(
                        // child:
                        Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          alignment: Alignment.center,
                          width: Screens.width(context),
                          height: Screens.bodyheight(context) * 0.1,
                          //   color: Colors.red,
                          child: Text(
                            "WMS -Inward",
                            style: TextStylez.headLine3MABW(context))
                        ),
                      
                        InkWell(
                          onTap: () {
                            setState(() {
                              startScan = true;
                            });
                          },
                          child: Container(
                            alignment: Alignment.center,
                            width: Screens.width(context),
                            height: Screens.bodyheight(context) * 0.4,
                            //  color: Colors.red,
                            child: Center(
                              child: Icon(
                                Icons.qr_code,
                                size: Screens.bodyheight(context) * 0.35, //8
                              ),
                            ),
                          ),
                        ),
                        Container(
                          alignment: Alignment.center,
                          width: Screens.width(context),
                          height: Screens.bodyheight(context) * 0.07,
                          //  color: Colors.red,
                          child: Text(
                            "Click the icon to scan",
                            style: themes.textTheme.titleLarge!.copyWith(
                              color: Colors.white,
                              // fontSize: 30
                            ),
                          ),
                        ),
                        //     SizedBox(
                        //   height: Screens.bodyheight(context)*0.04,
                        // ),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => InWardList()));
                          },
                          onLongPress: ()async{
                             source1 = await getPathOFDB();
                                            copyTo = await getDirectory();

                                            bool permission =
                                                await getPermissionStorage();
                                            if (permission == true) {
                                              if ((await copyTo!.exists())) {
                                                print("EXISTS");
                                                createDBFile(copyTo!.path);
                                              } else {
                                                print("Not EXISTS");
                                                createDirectory();
                                              }
                                            } else if (permission == false) {
                                              showSnackBars(
                                                  'Please give stoage permission to continue!!..',
                                                  Colors.red);
                                            }
                          },
                          child: Container(
                            alignment: Alignment.center,
                            width: Screens.width(context),
                            height: Screens.bodyheight(context) * 0.07,
                            //  color: Colors.red,
                            child: Text(
                              "List all pending inward",
                              style: themes.textTheme.titleLarge!.copyWith(
                                color: Colors.white,
                                // fontSize: 30
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ))
                : Stack(
                    alignment: Alignment.center,
                    children: [
                      buildQRView(context),
                      Positioned(bottom: 10, child: buildResult()),
                      Positioned(top: 10, child: controllButtons())
                    ],
                  ),
          )
          //   ),
          ),
    );
  }

  //
   File? source1;
  Directory? copyTo;
  Future<File> getPathOFDB() async {
    final dbFolder = await getDatabasesPath();
    print("object ; $dbFolder");
    File source1 = File('$dbFolder/document.db');
    print("source1 ; $source1");

    return Future.value(source1);
  }

  Future<Directory> getDirectory() async {
    Directory copyTo = Directory("storage/emulated/0/Sqlite Backup");
    print("copyTo ; ${copyTo.path}");

    return Future.value(copyTo);
  }

  Future<bool> getPermissionStorage() async {
    try {
      var statusStorage = await Permission.storage.status;
      if (statusStorage.isDenied) {
        Permission.storage.request();
        return Future.value(false);
      }
      if (statusStorage.isGranted) {
        return Future.value(true);
      }
    } catch (e) {
      showSnackBars("$e", Colors.red);
    }
    return Future.value(false);
  }

  showSnackBars(String e, Color color) {
    final snackBar = SnackBar(
      duration: Duration(seconds: 4),
      backgroundColor: color,
      content: Text(
        '$e',
        style: const TextStyle(color: Colors.white),
      ),
    );
    ScaffoldMessenger.of(this.context).showSnackBar(snackBar);
  }

  Future<String> createDirectory() async {
    try {
      String newPath = "${copyTo!.path}";

       print("Path: $newPath");
      await copyTo!.create();
      print("Path: $newPath");
      createDBFile(newPath);
      return newPath;
    } catch (e) {
      print("datata1111");
      print(e);
      showSnackBars("$e", Colors.red);
    }
    return 'null';
  }

  createDBFile(String path) async {
    try {
      String getPath = "$path/document.db";
      print("getpathh: "+getPath.toString());
      await source1!.copy(getPath);
      showSnackBars("Created!!...", Colors.green);
    } catch (e) {
      showSnackBars("$e", Colors.red);
    }
  }
  //

  //for scan
  bool startScan = false;
  final qrKey = GlobalKey(debugLabel: 'QR');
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

  QRViewController? controller;
  Widget buildQRView(BuildContext context) => QRView(
        key: qrKey,
        onQRViewCreated: onQRViewCreated,
        overlay: QrScannerOverlayShape(
            cutOutSize: MediaQuery.of(context).size.width * 0.8,
            borderWidth: 10,
            borderLength: 20,
            borderRadius: 10,
            borderColor: Theme.of(context).primaryColor),
      );
  Barcode? barcodes;
  String? scannedCode;
  int? selectedTextFeild;
  void onQRViewCreated(QRViewController controller) {
    setState(() => this.controller = controller);
    controller.scannedDataStream.listen((barcode) {
      this.barcodes = barcode;
      scannedCode = barcode.code;
      controller.stopCamera();
      setState(() => startScan = false);
      //  mycontroller[0].text = scannedCode!;
    });
  }

  Widget buildResult() {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20), color: Colors.white30),
      child: Text(
        barcodes != null ? "Result: ${barcodes!.code}" : "scan code",
        style: TextStyle(color: Colors.white),
        maxLines: 3,
      ),
    );
  } //

  Widget controllButtons() => Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20), color: Colors.white30),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconButton(
                onPressed: () async {
                  await controller?.toggleFlash();
                },
                icon: FutureBuilder<bool?>(
                  future: controller?.getFlashStatus(),
                  builder: (context, snapchat) {
                    if (snapchat.data != null) {
                      return Icon(
                        snapchat.data! ? Icons.flash_on : Icons.flash_off,
                        color: Colors.white,
                      );
                    } else {
                      return Container();
                    }
                  },
                )),
            IconButton(
                onPressed: () async {
                  controller!.stopCamera();
                  controller!.dispose();
                  setState(() {
                    startScan = false;
                    //  hideKeyboard();
                  });
                },
                icon: Icon(
                  Icons.close,
                  color: Colors.white,
                ))
          ],
        ),
      );
}
  // 