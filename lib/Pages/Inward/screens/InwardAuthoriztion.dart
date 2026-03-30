// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:whms/Api/InwardApi/InwardAuthorApi.dart';
import 'package:whms/Api/InwardApi/InwardAuthorizePostApi.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Constant/UserDetails.dart';
import 'package:whms/DB/DBHelper.dart';
import 'package:whms/DB/DBModel/InwardDBModel/BinCodeModelInward.dart';
import 'package:whms/Models/DataModel/InwardDataModel.dart';
import 'package:whms/Models/InwardModel/InwardAuthorModel.dart';
import 'package:whms/Widgets/LoadingScreen.dart';

import 'InwardList.dart';

class InwardAuthorization extends StatefulWidget {
  const InwardAuthorization({Key? key}) : super(key: key);

  @override
  State<InwardAuthorization> createState() => InwardAuthorizationState();
}

class InwardAuthorizationState extends State<InwardAuthorization> {
  Configuration configuration = Configuration();
  static String? id;
  static int? allocatedQtyint;
  static int? scannedQtyint;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    CallApi();
  }

  bool isloading = true;
  List<InwardAuthorData> authurData = [];
  List<InwardAuthorData> filterauthurData = [];
  void CallApi() async{
   await InwardAuthorAPi.getData(id!).then((value) {
      if (value.data != null && value.status == true) {
        print("value bin: " + value.data![0].bin.toString());
        setState(() {
          isloading = false;
          authurData = value.data!;
          filterauthurData = authurData;
        });
      } else if (value.data == null && value.status == false) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.message.toString(), context);
         ifErrorGoBack();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
         ifErrorGoBack();
      }
    });
  }

   ifErrorGoBack() {
    Future.delayed(Duration(milliseconds: 1000), () {
      Navigator.pop(context);
    });
    Future.delayed(Duration(milliseconds: 1100), () {
      Navigator.pop(context);
    });
  }

  DBHelper dbHelper = DBHelper();

  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    return 
    // WillPopScope(
    //   onWillPop: onbackpress,
     // child:
       WillPopScope(
        onWillPop: onbackpress,
         child: Scaffold(
          appBar: appBar(context, "Inward", themes.primaryColor),
          body: SafeArea(
            child: isloading == true
                ? LoadingScreen()
                : Container(
                    // color: Colors.red,
                    height: Screens.bodyheight(context),
                    width: Screens.width(context),
                    padding: EdgeInsets.only(
                        left: Screens.width(context) * 0.02,
                        right: Screens.width(context) * 0.02,
                        top: Screens.width(context) * 0.02,
                        bottom: Screens.width(context) * 0.02),
                    // padding: ,
                    child: Column(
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
                                filterauthurData = authurData
                                    .where((e) =>
                                        e.bin
                                            .toLowerCase()
                                            .contains(v.toLowerCase()) ||
                                        e.TagNo!
                                            .toLowerCase()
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
                                itemCount: filterauthurData.length,
                                itemBuilder: (c, i) {
                                  return 
                                  // AnimationConfiguration.staggeredList(
                                  //     position: i,
                                  //     duration: const Duration(milliseconds: 200),
                                  //     child:
                                  //         //  SlideAnimation(
                                  //         //   verticalOffset: 500.0,
                                  //         //   horizontalOffset: 500,
                                  //         // child:
                                  //         ScaleAnimation(
                                  //             curve: Curves.linear,
                                  //             child: Padding(
                                  //                 padding: EdgeInsets.only(
                                  //                     top:
                                  //                         Screens.width(context) *
                                  //                             0.01,
                                  //                     bottom:
                                  //                         Screens.width(context) *
                                  //                             0.01),
                                  //                 child: 
                                                  Card(
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          15)),
                                                      child: InkWell(
                                                        onTap: () {},
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                                  //color:
                                                                  // int.parse(snap.data![i].allocatedQty) - int.parse(snap.data![i].ScannedQty) ==
                                                                  //         0
                                                                  //     ?
                                                                  // Colors.green
                                                                  //     .withOpacity(
                                                                  //         0.1)
                                                                  //  Colors.red
                                                                  //     .withOpacity(
                                                                  //         0.1),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              15),
                                                                  border: Border.all(
                                                                      color: themes
                                                                          .primaryColor)),
                                                          width: Screens.width(
                                                              context),
                                                          padding: EdgeInsets.only(
                                                              left: Screens.width(
                                                                      context) *
                                                                  0.01,
                                                              right: Screens.width(
                                                                      context) *
                                                                  0.01,
                                                              top: Screens.width(
                                                                      context) *
                                                                  0.02,
                                                              bottom: Screens.width(
                                                                      context) *
                                                                  0.02),
                                                          child: Column(
                                                            children: [
                                                              Container(
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Container(
                                                                            width: Screens.width(context) *
                                                                                0.44,
                                                                            //    color: Colors.red,
                                                                            child:
                                                                                Text(
                                                                              "Bin: ${filterauthurData[i].bin}",
                                                                              style:
                                                                                  themes.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold, fontSize: Screens.width(context) * 0.04),
                                                                            )),
                                                                        Container(
                                                                            alignment: Alignment
                                                                                .centerRight,
                                                                            width: Screens.width(context) *
                                                                                0.44,
                                                                            //  color: Colors.red,
                                                                            child:
                                                                                Text(
                                                                              "Barcode: ${filterauthurData[i].TagNo}",
                                                                              style:
                                                                                  themes.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold, fontSize: Screens.width(context) * 0.04),
                                                                            )),
                                                                      ],
                                                                    ),
                                                                    SizedBox(
                                                                      height: Screens.bodyheight(
                                                                              context) *
                                                                          0.005,
                                                                    ),
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Container(
                                                                            width: Screens.width(context) *
                                                                                0.44,
                                                                            //    color: Colors.red,
                                                                            child:
                                                                                Text(
                                                                              "${filterauthurData[i].ItemCode} - ",
                                                                              style:
                                                                                  themes.textTheme.bodyText2?.copyWith(fontSize: Screens.width(context) * 0.032),
                                                                            )),
                                                                        Container(
                                                                            alignment: Alignment
                                                                                .centerRight,
                                                                            width: Screens.width(context) *
                                                                                0.44,
                                                                            //  color: Colors.red,
                                                                            child:
                                                                                Text(
                                                                              "${filterauthurData[i].ItemName}",
                                                                              style:
                                                                                  themes.textTheme.bodyText2?.copyWith(fontSize: Screens.width(context) * 0.032),
                                                                            )),
                                                                      ],
                                                                    ),
                                                                    SizedBox(
                                                                      height: Screens.bodyheight(
                                                                              context) *
                                                                          0.005,
                                                                    ),
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Container(
                                                                            width: Screens.width(context) *
                                                                                0.4,
                                                                            //      color: Colors.red,
                                                                            child: Text(
                                                                                "Qty: ${filterauthurData[i].Qty}",
                                                                                style: themes.textTheme.bodyText2?.copyWith(fontSize: Screens.width(context) * 0.032))),
                                                                        Container(
                                                                            alignment: Alignment
                                                                                .centerRight,
                                                                            width: Screens.width(context) *
                                                                                0.4,
                                                                            //   color: Colors.red,
                                                                            child: Text(
                                                                                "", //App Qty: ${filterauthurData[i].AppQty}
                                                                                style: themes.textTheme.bodyText2?.copyWith(fontSize: Screens.width(context) * 0.032))),
                                                                      ],
                                                                    ),
                                                                    SizedBox(
                                                                      height: Screens.bodyheight(
                                                                              context) *
                                                                          0.005,
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ));
                                                      //)));
                                })),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                             // height: Screens.bodyheight(context) * 0.06,
                              width: Screens.width(context) * 0.45,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: themes.primaryColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5)),
                                ),
                                onPressed:btnLoading == true
                                    ? null
                                    : () {
                                      print("object");
                                        setState(() {
                                          btnLoading = true;
                                        });
                                        FocusScopeNode focuss =
                                            FocusScope.of(context);
                                        if (!focuss.hasPrimaryFocus) {
                                          focuss.unfocus();
                                        }
                                          allocQty  = getTotalBinAlocateQty();
                                          scanQty = getTotalBinScannedQty();
                                         if(allocQty == scanQty){
                                           callAuthorizeApi();
                                         }else{
                                           configuration.showDialogBox("Warning!!..", "Please scan all batch!!..", context);
                                        }
                                      },
                                // : null,
                                child: btnLoading == false
                                    ? Text(
                                        'Authorize',
                                      )
                                    : SpinKitCircle(
                                        size: Screens.width(context) * 0.07,
                                        color: Colors.white,
                                      ),
                              ),
                            ),
                            SizedBox(
                            //  height: Screens.bodyheight(context) * 0.06,
                              width: Screens.width(context) * 0.45,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: themes.primaryColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5)),
                                ),
                                onPressed: 
                                  () {
                                       
                                        FocusScopeNode focuss =
                                            FocusScope.of(context);
                                        if (!focuss.hasPrimaryFocus) {
                                          focuss.unfocus();
                                        }
                                        Navigator.pop(context);
                                      },
                                // : null,
                                child: Text(
                                        'Cancel',
                                      )
                                 
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
          ),
      ),
       );
   // );
  }

    Future<bool> onbackpress() {
    DateTime now = DateTime.now();
  if(btnLoading == true){
      return Future.value(false);
    } else {
    return Future.value(true);
    }
  }
int ?allocQty;
int? scanQty;
  callAuthorizeApi() async {
    String currentDeviceID = await configuration.getDeviceID();
    print("currentDeviceID $currentDeviceID");
    List<InwardScan> datapost = [];
    String appDateTime = currentDate();
    print("appDateTime $appDateTime");
    binData();

      if (authurData.isNotEmpty) {
        for (int i = 0; i < authurData.length; i++) {
          datapost.add(InwardScan(
            BinCode: authurData[i].bin,
            Qty: int.parse(authurData[i].Qty),
            lineID: 0,//no
            tagCode: authurData[i].TagNo! ,//no
            tagID: authurData[i].InWardItemId .toString(),
            id: authurData[i].ScanId,
            dateTime: authurData[i].ScanTime ,
            deviceCode:  authurData[i].DeviceCode,
            appDateTime: appDateTime,
            appDeviceCode: currentDeviceID,
            appQty: int.parse(authurData[i].Qty),
          ));
        }
    InwardAuthorizePost.meth(datapost);
  await  InwardAuthorizePost.getGlobalData(datapost).then((value){
       if(value.rescode! >=200 && value.rescode! <=210){
              setState(() {
            btnLoading = false;
          });
        if(allocQty == scanQty){
           dbHelper.deleteAllocateInward(id.toString());
           dbHelper.deleteInward(id.toString());
        }
        configuration.showDialogBoxSuccess(
            value.message, value.data![0].msg.toString(), context);
        Future.delayed(Duration(milliseconds: 1000), () {
          Navigator.pop(context);
        });
        Future.delayed(Duration(milliseconds: 1100), () {
          Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => InWardList()),
              (route) => false);
         // Navigator.pop(context);
        });
        //  print("allocQty: $allocQty");
        //  print("scanQty: $scanQty");
        }else if(value.rescode! >= 400 && value.rescode! <=410){
            setState(() {
            btnLoading = false;
          });
          configuration.showDialogBox(value.rescode.toString(), 'Try again!!.', context);
        }else {
            setState(() {
            btnLoading = false;
          });
          configuration.showDialogBox(value.rescode.toString(), 'Try again!!..', context);
        }
    
    });
      }
  }

    List<Bin> bindata = [];

  Future<List<Bin>> binData() async {
    Future<List<Bin>> data =
        dbHelper.binViewInward(id.toString());
    return data;
  }
   int totalBinAlocateQty = 0;
  int getTotalBinAlocateQty() {
    List<int> listTotal = [];
    setState(() {
      if(bindata.length>0){
          var total = bindata.map((e) => e.allocatedQty);
      //  print(total);
      listTotal = total.map(int.parse).toList();
      //  print(listTotal);
      totalBinAlocateQty = listTotal.reduce((a, b) => a + b);
      }
   //  print(totalBinAlocateQty);
    });
    return totalBinAlocateQty;
  }

  int totalBinScannedQty = 0;
  int getTotalBinScannedQty() {
    List<int> listTotal = [];
    setState(() {
      if(bindata.length>0){
         var total = bindata.map((e) => e.ScannedQty);
      //  print(total);
      listTotal = total.map(int.parse).toList();
      //  print(listTotal);
      totalBinScannedQty = listTotal.reduce((a, b) => a + b);
    //  print(totalBinScannedQty);
      }
     
    });
    return totalBinScannedQty;
  }


  String currentDate() {
    DateTime now = DateTime.now();

    String currentDateTime =
        "${now.year.toString()}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
    print("date: " + currentDateTime.toString());
    return currentDateTime;
  }

  bool btnLoading = false;
  // DateTime? currentBackPressTime;
  // Future<bool> onbackpress() {
  //   DateTime now = DateTime.now();
  //   if (currentBackPressTime == null ||
  //       now.difference(currentBackPressTime!) > Duration(seconds: 1)) {
  //     currentBackPressTime = now;
  //     // Navigator.of(context).pushAndRemoveUntil(
  //     //     MaterialPageRoute(builder: (context) => Dashboard()),
  //     //     (route) => false);
  //     Navigator.pop(context);
  //     return Future.value(false);
  //   }
  //   return Future.value(false);
  // }
}


  // if (value.data != null && value.status == true) {
  //       setState(() {
  //         btnLoading = false;
  //       });
         
  //       if(allocQty == scanQty){
  //          dbHelper.deleteAllocateInward(id.toString());
  //          dbHelper.deleteInward(id.toString());
  //       }
  //       configuration.showDialogBoxSuccess(
  //           value.message, value.data![0].msg.toString(), context);
  //       Future.delayed(Duration(milliseconds: 1000), () {
  //         Navigator.pop(context);
  //       });
  //       Future.delayed(Duration(milliseconds: 1100), () {
  //         // Navigator.of(context).pushAndRemoveUntil(
  //         //     MaterialPageRoute(builder: (context) => InwardAuthorization()),
  //         //     (route) => false);
  //         Navigator.pop(context);
  //       });
  //       //  print("allocQty: $allocQty");
  //       //  print("scanQty: $scanQty");
  //     } else if (value.data == null && value.status == false) {
  //       setState(() {
  //         btnLoading = false;
  //       });
  //       configuration.showDialogBox(value.message, 'Try again!!.', context);
  //      Future.delayed(Duration(milliseconds: 1000), () {
  //         Navigator.pop(context);
  //       });
      
  //     } else if (value.error != null &&
  //         value.message == 'Error' &&
  //         value.status == null) {
  //       setState(() {
  //         btnLoading = false;
  //       });
  //       configuration.showDialogBox(
  //           value.message, value.error.toString(), context);
  //         Future.delayed(Duration(milliseconds: 1000), () {
  //         Navigator.pop(context);
  //       });

  //     }
