// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:whms/Api/Outward/PickSlipAuthorize.dart';
import 'package:whms/Api/PickSlipApi/PickSlipPostApi.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/DB/DBHelper.dart';
import 'package:whms/DB/DBModel/PickSlipModel/PickSlipDBModel.dart';
import 'package:whms/Models/DataModel/OutwardDataModel.dart';
import 'package:whms/Models/InwardModel/PickSlipAuthoriseModel.dart';
import 'package:whms/Widgets/LoadingScreen.dart';
import '../../../Constant/AppBarSearch.dart';

class PickSlipScanning extends StatefulWidget {
  const PickSlipScanning({Key? key}) : super(key: key);

  @override
  State<PickSlipScanning> createState() => PickSlipScanningState();
}

class PickSlipScanningState extends State<PickSlipScanning> {
  Configuration configuration = Configuration();
  List<FocusNode> focus = List.generate(15, (i) => FocusNode());
  static String? id = "10";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    CallApi();
    cleardData();
  }

  DBHelper dbHelper = DBHelper();
  bool isloading = true;
  List<PickSlipDBModel> authurData = [];
  void CallApi() async{
  await  PickSlipAuthorAPi.getData(id!).then((value) {
      if (value.data != null && value.status == true) {
        // print("AppDeviceCode: " + value.data![0].AppDeviceCode .toString());
        // print("AppQty: " + value.data![0].AppQty .toString());
        // print("AppScanTime: " + value.data![0].AppScanTime .toString());
        setState(() {
          saveToDB(value.data!);
        });
      } else if (value.data == null && value.status == false) {
        setState(() {
          isloading = false;
        });
        // configuration.showDialogBox(
        //     value.message, value.message.toString(), context);
        // ifErrorGoBack();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          isloading = false;
        });
        // configuration.showDialogBox(
        //     value.message, value.error.toString(), context);
        // ifErrorGoBack();
      }
    });
  }

  saveToDB(List<PickSlipAuthorData> data) async {
    dbHelper.isExistspickSlip('$id').then((value) {
      if (value! > 0) {
        dbHelper.deletePickSlip('$id').then((value) {
          setApiVales(data);
        });
      } else {
        setApiVales(data);
      }
    });
  }

  setApiVales(List<PickSlipAuthorData> data) async {
    List<PickSlipDBModel> valuesAllocate = [];
    for (int i = 0; i < data.length; i++) {
      valuesAllocate.add(PickSlipDBModel(
          AppDeviceCode: data[i].AppDeviceCode,
          AppQty: data[i].AppQty,

          ///== ''?'0':'1'
          AppScanTime: data[i].AppScanTime,
          DeviceCode: data[i].DeviceCode,
          InWardItemId: data[i].InWardItemId,
          ItemCode: data[i].ItemCode,
          ItemName: data[i].ItemName,
          Qty: data[i].Qty,
          ScanId: data[i].ScanId,
          ScanTime: data[i].ScanTime,
          TagNo: data[i].TagNo,
          bin: data[i].bin,
          LineID: int.parse(id!),
          status: data[i].AppQty == '' ? 0 : 1));
    }
    await dbHelper.insertPickSlip(valuesAllocate).then((value) async {
      print("inserted!!");
      authurData = await dbHelper.getPickSlip('$id');
      setState(() {
        isloading = false;
        getTotalAppQty();
        getTotalQty();
      });
      cleardData();
    });
  }

  bool startScan = false;
  List<TextEditingController> mycontroller =
      List.generate(15, (i) => TextEditingController());
  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    return
        // WillPopScope(
        //   onWillPop: onbackpress,
        // child:
        Scaffold(
      appBar: appBar(context, "Pick Slip", themes.primaryColor),
      body: SafeArea(
          child: isloading == true
              ? LoadingScreen()
              : startScan == false
                  ? Container(
                      // color: Colors.red,
                      height: Screens.bodyheight(context),
                      width: Screens.width(context),
                      padding: EdgeInsets.only(
                        left: Screens.width(context) * 0.02,
                        right: Screens.width(context) * 0.02,
                        // top: Screens.width(context) * 0.01,
                        // bottom: Screens.width(context) * 0.01
                      ),
                      // padding: ,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () {
                              //getTotalAppQty();
                              getTotalQty();
                            },
                            child: Container(
                              width: Screens.width(context),
                              decoration: BoxDecoration(boxShadow: [
                                BoxShadow(
                                    color: Colors.grey.withOpacity(0.2),
                                    spreadRadius: 5,
                                    blurRadius: 5)
                              ]),
                              alignment: Alignment.center,
                              child: Card(
                                child: Container(
                                  padding: EdgeInsets.all(10),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          Text(
                                            "$finalQty",
                                            style: themes.textTheme.subtitle1,
                                          ),
                                          Text(
                                            "Alloc. Qty",
                                            style: themes.textTheme.subtitle1
                                                ?.copyWith(color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          Text(
                                            "$finalAppQty",
                                            style: themes.textTheme.subtitle1,
                                          ),
                                          Text(
                                            "Scan. Qty",
                                            style: themes.textTheme.subtitle1
                                                ?.copyWith(color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Container(
                            width: Screens.width(context),
                            //  height: Screens.bodyheight(context) * 0.065,
                            padding: EdgeInsets.only(
                              left: Screens.width(context) * 0.01,
                              right: Screens.width(context) * 0.01,
                            ),
                            child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    // color: Colors.deepOrange,
                                    width: Screens.width(context) * 0.75,
                                    child: TextFormField(
                                        onTap: () async {
                                          //  authurData = await dbHelper.getPickSlip('$id');
                                          //  print("length4444: "+authurData.length.toString());
                                          cleardData();
                                        },
                                        controller: mycontroller[0],
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "Required *";
                                          }
                                          return null;
                                        },
                                        onEditingComplete: () {
                                          scanBarCode();
                                        },
                                        autofocus: true,
                                        showCursor: true,
                                        focusNode: focus[0],
                                        //readOnly: ,
                                        // keyboardType: TextInputType.none,
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.grey[200],
                                          // hintText: 'TagCode Scanning',
                                          labelText: "Scan Barcodes",
                                          labelStyle:
                                              TextStyle(color: Colors.black),
                                          contentPadding: EdgeInsets.symmetric(
                                              vertical:
                                                  Screens.width(context) * 0.03,
                                              horizontal:
                                                  Screens.width(context) *
                                                      0.01),
                                        )),
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(5),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color:
                                          themes.primaryColor.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: InkWell(
                                      splashColor: Colors.lightBlueAccent,
                                      highlightColor: Colors.redAccent,
                                      onTap: () {
                                        FocusScopeNode focus =
                                            FocusScope.of(context);
                                        if (!focus.hasPrimaryFocus) {
                                          focus.unfocus();
                                        }
                                        Future.delayed(Duration(seconds: 1),
                                            () {
                                          setState(() {
                                            startScan = true;
                                          });
                                        });
                                      },
                                      child: Icon(
                                        Icons.qr_code_outlined,
                                        color: themes.primaryColor,
                                        size:
                                            Screens.bodyheight(context) * 0.05,
                                      ),
                                    ),
                                  ),
                                  // )
                                ]),
                          ),
                          Expanded(
                              child: FutureBuilder<List<PickSlipDBModel>>(
                                  future: dbHelper.getPickSlip('$id'),
                                  builder: (context, snap) {
                                     if (snap.connectionState == ConnectionState.waiting) {
                                      return LoadingScreen();
                                    }else if (snap.hasError) {
      // Handle errors by displaying an appropriate message or UI
      return Center(
        child: Text(
          'Error: ${snap.error}',
          style: TextStyle(color: Colors.red, fontSize: 16),
        ),
      );
    } else if (!snap.hasData || snap.data!.isEmpty) {
      // Handle the case where the data is empty
      return Center(
        child: Text(
          '',
          style: TextStyle(fontSize: 16),
        ),
      );
    }
                                    return ListView.builder(
                                        itemCount: snap.data!.length,
                                        itemBuilder: (c, i) {
                                          return
                                          //  AnimationConfiguration
                                          //     .staggeredList(
                                          //         position: i,
                                          //         duration: const Duration(
                                          //             milliseconds: 200),
                                          //         child:
                                                      //  SlideAnimation(
                                                      //   verticalOffset: 500.0,
                                                      //   horizontalOffset: 500,
                                                      // child:
                                                      // ScaleAnimation(
                                                      //     curve: Curves.linear,
                                                      //     child: Padding(
                                                      //         padding: EdgeInsets.only(
                                                      //             top: Screens.width(
                                                      //                     context) *
                                                      //                 0.01,
                                                      //             bottom: Screens
                                                      //                     .width(
                                                      //                         context) *
                                                      //                 0.01),
                                                      //         child:
                                                               Card(
                                                                  shape: RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              15)),
                                                                  child:
                                                                      InkWell(
                                                                    onTap:
                                                                        () {},
                                                                    child:
                                                                        Container(
                                                                      decoration: BoxDecoration(
                                                                          // color:
                                                                          // int.parse(snap.data![i].allocatedQty) - int.parse(snap.data![i].ScannedQty) ==
                                                                          //         0
                                                                          //     ?
                                                                          // Colors.green
                                                                          //     .withOpacity(
                                                                          //         0.1)
                                                                          // Colors.red
                                                                          //     .withOpacity(
                                                                          //         0.1),
                                                                          borderRadius: BorderRadius.circular(15),
                                                                          border: Border.all(color: themes.primaryColor)),
                                                                      width: Screens
                                                                          .width(
                                                                              context),
                                                                      padding: EdgeInsets.only(
                                                                          left: Screens.width(context) *
                                                                              0.01,
                                                                          right: Screens.width(context) *
                                                                              0.01,
                                                                          top: Screens.width(context) *
                                                                              0.02,
                                                                          bottom:
                                                                              Screens.width(context) * 0.02),
                                                                      child:
                                                                          Column(
                                                                        children: [
                                                                          Container(
                                                                            child:
                                                                                Column(
                                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                                              children: [
                                                                                Row(
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  children: [
                                                                                    Container(
                                                                                        width: Screens.width(context) * 0.44,
                                                                                        //    color: Colors.red,
                                                                                        child: Text(
                                                                                          "Bin: ${snap.data![i].bin}",
                                                                                          style: themes.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold, fontSize: Screens.width(context) * 0.04),
                                                                                        )),
                                                                                    Container(
                                                                                        alignment: Alignment.centerRight,
                                                                                        width: Screens.width(context) * 0.44,
                                                                                        //  color: Colors.red,
                                                                                        child: Text(
                                                                                          "Barcode: ${snap.data![i].TagNo}",
                                                                                          style: themes.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold, fontSize: Screens.width(context) * 0.04),
                                                                                        )),
                                                                                  ],
                                                                                ),
                                                                                SizedBox(
                                                                                  height: Screens.bodyheight(context) * 0.005,
                                                                                ),
                                                                                Row(
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  children: [
                                                                                    Container(
                                                                                        width: Screens.width(context) * 0.44,
                                                                                        //    color: Colors.red,
                                                                                        child: Text(
                                                                                          "${snap.data![i].ItemCode} - ",
                                                                                          style: themes.textTheme.bodyText2?.copyWith(fontSize: Screens.width(context) * 0.032),
                                                                                        )),
                                                                                    Container(
                                                                                        alignment: Alignment.centerRight,
                                                                                        width: Screens.width(context) * 0.44,
                                                                                        //  color: Colors.red,
                                                                                        child: Text(
                                                                                          "${snap.data![i].ItemName}",
                                                                                          style: themes.textTheme.bodyText2?.copyWith(fontSize: Screens.width(context) * 0.032),
                                                                                        )),
                                                                                  ],
                                                                                ),
                                                                                SizedBox(
                                                                                  height: Screens.bodyheight(context) * 0.005,
                                                                                ),
                                                                                Row(
                                                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                  children: [
                                                                                    Container(
                                                                                        width: Screens.width(context) * 0.4,
                                                                                        //      color: Colors.red,
                                                                                        child: Text("Qty: ${snap.data![i].Qty}", style: themes.textTheme.bodyText2?.copyWith(fontSize: Screens.width(context) * 0.032))),
                                                                                    Container(
                                                                                        alignment: Alignment.centerRight,
                                                                                        width: Screens.width(context) * 0.4,
                                                                                        //   color: Colors.red,
                                                                                        child: Text("App Qty: ${snap.data![i].AppQty}", style: themes.textTheme.bodyText2?.copyWith(fontSize: Screens.width(context) * 0.032))),
                                                                                  ],
                                                                                ),
                                                                                SizedBox(
                                                                                  height: Screens.bodyheight(context) * 0.005,
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ));
                                                                  // )
                                                                  // ));
                                        });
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
                                  onPressed: btnLoading == true
                                      ? null
                                      : () {
                                          FocusScopeNode focuss =
                                              FocusScope.of(context);
                                          if (!focuss.hasPrimaryFocus) {
                                            focuss.unfocus();
                                          }
                                          int totalalocatedQty = getTotalQty();
                                          int totalScannedQty =  getTotalAppQty();
                                          if (totalalocatedQty ==
                                              totalScannedQty) {
                                            callAuthorizeApi();
                                          } else {
                                            showSnackbar("Scan all barcodes..");
                                          }
                                          // callAuthorizeApi();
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
                                // height: Screens.bodyheight(context) * 0.06,
                                width: Screens.width(context) * 0.45,
                                child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: themes.primaryColor,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(5)),
                                    ),
                                    onPressed: () {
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
                                    )),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  : Container(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          buildQRView(context),
                          Positioned(bottom: 10, child: buildResult()),
                          Positioned(top: 10, child: controllButtons())
                        ],
                      ),
                    )),
    );
    // );
  }

  showSnackbar(String msg) {
    final sn = SnackBar(
      content: Text("$msg"),
      duration: Duration(seconds: 3),
    );
    ScaffoldMessenger.of(context).showSnackBar(sn);
  }

  int? finalAppQty;
  int getTotalAppQty() {
    List<int> listTotal = [];
    setState(() {
      var total = authurData.map((e) => e.AppQty == "" ? '0' : '1');
      print(total);
      listTotal = total.map(int.parse).toList();
      print(listTotal);
      finalAppQty = listTotal.reduce((a, b) => a + b);
      print(finalAppQty);
    });
    return finalAppQty!;
  }

  int? finalQty;
  int getTotalQty() {
    List<int> listTotal = [];
    setState(() {
      var total = authurData.map((e) => e.Qty);
      print(total);
      listTotal = total.map(int.parse).toList();
      print(listTotal);
      finalQty = listTotal.reduce((a, b) => a + b);
      print(finalQty);
    });
    return finalQty!;
  }

  scanBarCode() async {
    bool fieldEmty = checkFiledEmpty();
    if (fieldEmty == false) {
      int avail = await checkBarCodeAvailable();
      //  print("iiii: $avail");
      if (avail > 0) {
        int isArdy = await isAlreadyScanned();
        if (isArdy > 0) {
          //  print("getIndexofScannedTag $getIndexofScannedTag");
          if (getIndexofScannedTag > -1) {
            //
            //
            int? getid = await getAppQtyID(getIndexofScannedTag);
            //  print("Getdbid: $getid");
            if (getid! > 0) {
              updateAppQty(getid);
            }
          }
        } else if (isArdy < 1) {
          configuration.showDialogBox(
              "Error", 'Barcode already scanned!!..', context);
          cleardData();
        }
      } else if (avail == 0) {
        configuration.showDialogBox(
            "Error", 'Wrong barcode scanned!!..', context);
        cleardData();
      }
    } else if (fieldEmty == true) {
      configuration.showDialogBox("Error", 'Field is empty!!', context);
      cleardData();
    }
  }

  Future<int?> getAppQtyID(int i) async {
    int? iii = await dbHelper.getPickSlipID(
        id.toString(), authurData[i].TagNo.toString());
    return iii;
  }

  updateAppQty(int ids) async {
    setState(() {
      dbHelper.updateAppQty(ids.toString()).then((value) async {
        //  print("length2222: "+authurData.length.toString());

        authurData = await dbHelper.getPickSlip('$id');
        getTotalAppQty();
        getTotalQty();
        cleardData();
        // print("length33333: "+authurData.length.toString());
      });
    });
  }

  cleardData() {
    mycontroller[0].clear();
    focus[0].requestFocus();
  }

  int getIndexofScannedTag = -1;
  Future<int> isAlreadyScanned() {
    int isavail = 0;
    for (int i = 0; i < authurData.length; i++) {
      //  print("tagno: "+authurData[i].TagNo.toString());
      //  print("AppQty: "+authurData[i].AppQty.toString());

      if (mycontroller[0].text == authurData[i].TagNo &&
          authurData[i].AppQty == '') {
        //  print("object");
        getIndexofScannedTag = i;
        isavail = isavail + 1;
      }
    }
    return Future.value(isavail);
  }

  Future<int> checkBarCodeAvailable() {
    int isavail = 0;
    //  print("length11111: "+authurData.length.toString());

    for (int i = 0; i < authurData.length; i++) {
      // print("availll22222l: "+authurData[i].TagNo.toString());
      if (mycontroller[0].text == authurData[i].TagNo) {
        //  print("availlll: "+authurData[i].TagNo.toString());
        isavail = isavail + 1;
      }
    }
    return Future.value(isavail);
  }

  bool checkFiledEmpty() {
    if (mycontroller[0].text.isNotEmpty) {
      return false;
    }
    return true;
  }

  callAuthorizeApi() async {
    setState(() {
      btnLoading = true;
    });
    String currentDeviceID = await configuration.getDeviceID();

    ///  print("currentDeviceID $currentDeviceID");
    List<OutwardScan> datapost = [];
    String appDateTime = currentDate();
    // print("appDateTime $appDateTime");

    if (authurData.isNotEmpty) {
      for (int i = 0; i < authurData.length; i++) {
        datapost.add(OutwardScan(
          BinCode: authurData[i].bin,
          Qty: int.parse(authurData[i].Qty),
          lineID: 0, //no
          tagCode: authurData[i].TagNo!, //no
          tagID: authurData[i].InWardItemId.toString(),
          id: authurData[i].ScanId,
          dateTime: authurData[i].ScanTime,
          deviceCode: authurData[i].DeviceCode,
          appDateTime: appDateTime,
          appDeviceCode: currentDeviceID,
          appQty: int.parse(authurData[i].AppQty.toString()),
        ));
      }
      PickSlipPost.meth(datapost);
   await   PickSlipPost.getGlobalData(datapost).then((value) {
        if (value.rescode! >= 200 && value.rescode! <= 210) {
          setState(() {
            btnLoading = false;
          });

          configuration.showDialogBoxSuccess(
              value.message, value.data![0].msg.toString(), context);
          // Future.delayed(Duration(milliseconds: 1000), () {
          //   Navigator.pop(context);
          // });
          // Future.delayed(Duration(milliseconds: 1100), () {
          //   // Navigator.of(context).pushAndRemoveUntil(
          //   //     MaterialPageRoute(builder: (context) => InwardAuthorization()),
          //   //     (route) => false);
          //   Navigator.pop(context);
          // });
        } else if (value.rescode! >= 400 && value.rescode! <= 410) {
          setState(() {
            btnLoading = false;
          });
          configuration.showDialogBox(
              value.rescode.toString(), 'Try again!!.', context);
        } else {
          setState(() {
            btnLoading = false;
          });
          configuration.showDialogBox(
              value.rescode.toString(), 'Try again!!..', context);
        }
      });
    } else {
      configuration.showDialogBox(
          " ", "Please scan picklist barcodes!!..", context);
    }
  }

  String currentDate() {
    DateTime now = DateTime.now();

    String currentDateTime =
        "${now.year.toString()}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
    // print("date: " + currentDateTime.toString());
    return currentDateTime;
  }

  bool btnLoading = false;

  //for scan

  final qrKey = GlobalKey(debugLabel: 'QR');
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
      mycontroller[0].text = scannedCode!.toString();
      scanBarCode();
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

// class AlwaysDisabledFocusNode extends FocusNode {
//   @override
//   bool get hasFocus => false;
// }



//post api last validations

   //  if (value.data != null && value.status == true) {
          // setState(() {
          //   btnLoading = false;
          // });

          // configuration.showDialogBoxSuccess(
          //     value.message, value.data![0].msg.toString(), context);
          // Future.delayed(Duration(milliseconds: 1000), () {
          //   Navigator.pop(context);
          // });
          // Future.delayed(Duration(milliseconds: 1100), () {
          //   // Navigator.of(context).pushAndRemoveUntil(
          //   //     MaterialPageRoute(builder: (context) => InwardAuthorization()),
          //   //     (route) => false);
          //   Navigator.pop(context);
          // });
          //   }
         //else if (value.data == null && value.status == false) {
          // setState(() {
          //   btnLoading = false;
          // });
          // configuration.showDialogBox(value.message, 'Try again!!.', context);
      //  }
        //  else if (value.error != null &&
        //     value.message == 'Error' &&
        //     value.status == null) {
        //   setState(() {
        //     btnLoading = false;
        //   });
        //   configuration.showDialogBox(
        //       value.message, value.error.toString(), context);
        // }