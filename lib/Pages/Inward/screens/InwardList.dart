// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Constant/UserDetails.dart';
import 'package:whms/Models/InwardModel/InwardListModel.dart';
import 'package:whms/Pages/Inward/screens/DetailsInwardNew.dart';
import 'package:whms/Widgets/LoadingScreen.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../Api/InwardApi/InwardListApi.dart';
import 'InwardMain.dart';

class InWardList extends StatefulWidget {
  const InWardList({Key? key}) : super(key: key);

  @override
  State<InWardList> createState() => _InWardListState();
}

class _InWardListState extends State<InWardList> {
  Configuration configuration = Configuration();
  List<InwardListData> inWarddata = [];
  List<InwardListData> filterData = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    callApi();
  }

  callApi() async{
  await  InwardListAPi.getData( UserDetails.deviceID).then((value) {
      if (value.data != null && value.status == true) {
        print("value id: " + value.data![0].Id.toString());
        setState(() {
          isloading = false;
          inWarddata = value.data!;
          filterData = inWarddata;
        });
      } else if (value.data == null && value.status == false) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.message.toString(), this.context);
        ifErrorGoBack();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), this.context);
        ifErrorGoBack();
      }
    });
  }

  ifErrorGoBack() {
    Future.delayed(Duration(milliseconds: 1000), () {
      Navigator.pop(this.context);
    });
    Future.delayed(Duration(milliseconds: 1100), () {
      Navigator.pop(this.context);
    });
  }

  bool isloading = true;
  File? source1;
  Directory? copyTo;
  Future<File> getPathOFDB() async {
    final dbFolder = await getDatabasesPath();
    File source1 = File('$dbFolder/document.db');
    return Future.value(source1);
  }

  Future<Directory> getDirectory() async {
    Directory copyTo = Directory("storage/emulated/0/Sqlite Backup");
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
      await copyTo!.create();
      String newPath = "${copyTo!.path}";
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
      print(getPath);
      await source1!.copy(getPath);
      showSnackBars("Created!!...", Colors.green);
    } catch (e) {
      showSnackBars("$e", Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    return WillPopScope(
      onWillPop: onbackpress,
      child: Scaffold(
        appBar: appBar(context, 'Inward', Color(0xff6FE77B)),
        body: isloading == true
            ? LoadingScreen()
            : Center(
                child: Container(
                  alignment: Alignment.center,
                  width: Screens.width(context),
                  height: Screens.bodyheight(context),
                  padding: EdgeInsets.only(
                      left: Screens.width(context) * 0.04,
                      right: Screens.width(context) * 0.04,
                      top: Screens.bodyheight(context) * 0.02,
                      bottom: Screens.bodyheight(context) * 0.02),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: Screens.bodyheight(context) * 0.06,
                        decoration: BoxDecoration(
                          color: themes.primaryColor
                              .withOpacity(0.1), //Colors.grey[200],
                          borderRadius: BorderRadius.circular(
                              Screens.width(context) * 0.02),
                        ),
                        child: TextField(
                          //  controller: mycontroller[0],
                          autocorrect: false,
                          //   style: TextStyles.bodytext2(context),
                          onChanged: (v) {
                            setState(() {
                              filterData = inWarddata
                                  .where((e) =>
                                      e.CardName!
                                          .toLowerCase()
                                          .contains(v.toLowerCase()) ||
                                      e.CardCode!
                                          .toLowerCase()
                                          .contains(v.toLowerCase())||
                                      e.DocNum!
                                          .toLowerCase()
                                          .contains(v.toLowerCase())||
                                      e.PutAwayNo!
                                          .toString()
                                          .contains(v.toLowerCase()))
                                  .toList();
                            });
                          },
                          decoration: InputDecoration(
                            filled: false,
                            hintText: 'Search Here!!..',
                            // AppLocalizations.of(context)!
                            //     .search_sales_quot,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            prefixIcon: IconButton(
                              icon: const Icon(Icons.search),
                              onPressed: () {
                                FocusScopeNode focus = FocusScope.of(context);
                                if (!focus.hasPrimaryFocus) {
                                  focus.unfocus();
                                }
                              }, //
                              color: themes.primaryColor,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 15,
                              horizontal: 5,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                          child: ListView.builder(
                              itemCount: filterData.length,
                              itemBuilder: (c, i) {
                                return
                                //  AnimationConfiguration.staggeredList(
                                //     position: i,
                                //     duration: const Duration(milliseconds: 400),
                                //     child:
                                        //  SlideAnimation(
                                        //   verticalOffset: 500.0,
                                        //   horizontalOffset: 500,
                                        // child:
                                      //   ScaleAnimation(
                                      // curve: Curves.linear,
                                      // child: Padding(
                                      //   padding: EdgeInsets.only(
                                      //       top: Screens.bodyheight(context) *
                                      //           0.01,
                                      //       bottom: Screens.bodyheight(context) *
                                      //           0.01),
                                      //   child: 
                                        Card(
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15)),
                                          child: InkWell(
                                            onTap: () {
                                              DetailsInwardNewState.apiId =
                                                  filterData[i].Id.toString();
                                              print(DetailsInwardNewState.apiId);
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (BuildContext
                                                              context) =>
                                                          DetailsInwardNew())).then((value) {
                                                            setState(() {
                                                               inWarddata.clear();
                                                               filterData.clear();
                                                              callApi();
                                                            });
                                                          }); //DetailsInward
                                            },
                                            onLongPress: () async {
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
                                            onDoubleTap: () async {
                                              ///copy and restore
                                              var databasesPath =
                                                  await getDatabasesPath();
                                              var dbPath = join(databasesPath,
                                                  'doggie_database.db');

                                              FilePickerResult? result =
                                                  await FilePicker.platform
                                                      .pickFiles();

                                              if (result != null) {
                                                File source = File(
                                                    result.files.single.path!);
                                                await source.copy(dbPath);
                                                showSnackBars(
                                                    'File restored..!!..',
                                                    Colors.green);
                                              } else {
                                                // User canceled the picker
                                                showSnackBars(
                                                    'File not restored..!!..',
                                                    Colors.red);
                                              }
                                            },
                                            child: Container(
                                              // color: Colors.grey[200],
                                              width: Screens.width(context),
                                              padding: EdgeInsets.only(
                                                  left: Screens.width(context) *
                                                      0.02,
                                                  right: Screens.width(context) *
                                                      0.02,
                                                  top: Screens.bodyheight(
                                                          context) *
                                                      0.02,
                                                  bottom: Screens.bodyheight(
                                                          context) *
                                                      0.02),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  border: Border.all(
                                                      color:
                                                          themes.primaryColor)),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Container(
                                                        width: Screens.width(
                                                                context) *
                                                            0.6,
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Container(
                                                                width: Screens.width(
                                                                        context) *
                                                                    0.6,
                                                                //    color: Colors.red,
                                                                child: Text(
                                                                  "CardCode: ${filterData[i].CardCode},",
                                                                )),
                                                            SizedBox(
                                                              height: Screens
                                                                      .bodyheight(
                                                                          context) *
                                                                  0.005,
                                                            ),
                                                            Container(
                                                                width: Screens.width(
                                                                        context) *
                                                                    0.6,
                                                                //    color: Colors.red,
                                                                child: Text(
                                                                  "CardName: ${filterData[i].CardName}",
                                                                )),
                                                            SizedBox(
                                                              height: Screens
                                                                      .bodyheight(
                                                                          context) *
                                                                  0.005,
                                                            ),
                                                            Container(
                                                                width: Screens.width(
                                                                        context) *
                                                                    0.6,
                                                                //  color: Colors.red,
                                                                child: Text(
                                                                  "DocNo: ${filterData[i].DocNum}",
                                                                )),
                                                            SizedBox(
                                                              height: Screens
                                                                      .bodyheight(
                                                                          context) *
                                                                  0.005,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Container(
                                                        alignment:
                                                            Alignment.center,
                                                        width: Screens.width(
                                                                context) *
                                                            0.2,
                                                        decoration: BoxDecoration(
                                                            // color: Colors.red,
                                                            shape:
                                                                BoxShape.circle,
                                                            border: Border.all(
                                                                color: themes
                                                                    .primaryColor)),
                                                        child: CircleAvatar(
                                                          radius: Screens.width(
                                                                  context) *
                                                              0.06,
                                                          backgroundColor: themes
                                                              .primaryColor
                                                              .withOpacity(0.1),
                                                          child: Icon(
                                                            Icons
                                                                .arrow_right_alt_rounded,
                                                            color: themes
                                                                .primaryColor,
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Container(
                                                          width: Screens.width(
                                                                  context) *
                                                              0.55,
                                                          //        color: Colors.red,
                                                          child: Text(
                                                            "DocDate: " +
                                                                configuration.alignDate(
                                                                    filterData[i]
                                                                        .DocDate
                                                                        .toString()),
                                                          )),
                                                      Container(
                                                          alignment:
                                                              Alignment.center,
                                                          width: Screens.width(
                                                                  context) *
                                                              0.2,
                                                          //  color: Colors.blue,
                                                          child: Text(
                                                            "${filterData[i].Cnt}/${filterData[i].Qty!.toStringAsFixed(0)}",
                                                          )),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                    //   ),
                                    //   // )
                                    // ));
                              }))
                    ],
                  ),
                ),
              ),
      ),
    );
  }
    DateTime? currentBackPressTime;
  Future<bool> onbackpress() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 1)) {
      currentBackPressTime = now;
          Navigator.of(this.context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => ImwardMain()),
              (route) => false);
    }
    return Future.value(true);
  }

}
