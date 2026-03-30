import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whms/Api/BinOutApi/binOutPostApi.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Models/BinOutModel/BinOutPostData.dart';
import '../../../Api/BinInApi/GetGitBinInApi.dart';
import '../../../Api/BinOutApi/GetBinOutStockApi.dart';
import '../../../Api/InwardApi/CheckBinAvailable.dart';
import '../../../Constant/Appbar.dart';
import '../../../Constant/Config.dart';
import '../../../Models/BinInModel/GitBinInStockModel.dart';
import '../../../Models/BinOutModel/GetBinOutStock.dart';

class BinTransferIn extends StatefulWidget {
  const BinTransferIn({Key? key}) : super(key: key);

  @override
  State<BinTransferIn> createState() => _StockAuditState();
}

class _StockAuditState extends State<BinTransferIn> {
  PageController pageController = PageController(initialPage: 0);
  int pageChanged = 0;
  Configuration configuration = Configuration();
  List<TextEditingController> mycontroller =
      List.generate(15, (i) => TextEditingController());
  List<FocusNode> focus = List.generate(15, (i) => FocusNode());
  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    return WillPopScope(
      onWillPop: onbackpress,
      child: Scaffold(
          appBar: appBar(context, 'BinTransfer In', Color(0xff6FA6E7)),
          body: SafeArea(
              child: PageView(
            physics: new NeverScrollableScrollPhysics(),
            controller: pageController,
            onPageChanged: (index) {
              setState(() {
                pageChanged = index;
              });
              print("print page: " + pageChanged.toString());
            },
            children: [
              binScanningWidgets(context, themes),
              startScan == false
                  ? barcodeScanningWidgets(context, themes)
                  : Container(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          buildQRView(context),
                          Positioned(bottom: 10, child: buildResult()),
                          Positioned(top: 10, child: controllButtons())
                        ],
                      ),
                    )
            ],
          ))),
    );
  }

// for barcode
  bool getbinStock = true;
  List<GitBinINStockData> binStockdata = [];
  String scannedBincode = '';
  Container barcodeScanningWidgets(BuildContext context, ThemeData themes) {
    return getbinStock == false
        ? Container(
            width: Screens.width(context),
            height: Screens.bodyheight(context),
            // color: Colors.red,
            child: SafeArea(
                child: Center(
                    child: Container(
                        alignment: Alignment.center,
                        width: Screens.width(context),
                        height: Screens.bodyheight(context),
                        padding: EdgeInsets.only(
                            left: Screens.width(context) * 0.02,
                            right: Screens.width(context) * 0.02,
                            top: Screens.width(context) * 0.03,
                            bottom: Screens.width(context) * 0.02),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              //  height: Screens.heigt(context)*0.15,
                              width: Screens.width(context),
                              //color: Colors.red,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Infield3(themes),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: Screens.bodyheight(context) * 0.01,
                            ),
                            Expanded(
                              child: ListView.builder(
                                itemCount: binStockdata.length,
                                itemBuilder: (BuildContext context, int i) {
                                  return Card(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: InkWell(
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                                color: themes.primaryColor)),
                                        width: Screens.width(context),
                                        padding: EdgeInsets.only(
                                          top: Screens.bodyheight(context) *
                                              0.01,
                                          bottom: Screens.bodyheight(context) *
                                              0.01,
                                          left: Screens.width(context) * 0.02,
                                          right: Screens.width(context) * 0.02,
                                        ),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                    width:
                                                        Screens.width(context) *
                                                            0.4,
                                                    // color: Colors.red,
                                                    child: SelectableText(
                                                      "BarCode: ${binStockdata[i].TagNo}",
                                                      style: themes
                                                          .textTheme.bodySmall
                                                          ?.copyWith(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: Screens
                                                                      .width(
                                                                          context) *
                                                                  0.04), //   "${tag[i].tagCode}", //  "${scannedData[i].tagCode}",
                                                    )),
                                              ],
                                            ),
                                            SizedBox(
                                              height:
                                                  Screens.bodyheight(context) *
                                                      0.01,
                                            ),
                                            Container(
                                              width:
                                                  Screens.width(context) * 0.89,
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Container(
                                                      width: Screens.width(
                                                              context) *
                                                          0.4,
                                                      //  color: Colors.red,
                                                      child: Text(
                                                        "Qty: ${binStockdata[i].Quantity}", //     "${snap.data![i].allocatedQty}", // "${totalQty!.toStringAsFixed(0)}",
                                                      )),
                                                  Container(
                                                      alignment:
                                                          Alignment.centerRight,
                                                      width: Screens.width(
                                                              context) *
                                                          0.4,
                                                      //    color: Colors.green,
                                                      child: Text(
                                                        "Scan.Qty: ${binStockdata[i].scanneqty}", //      "${snap.data![i].ScannedQty}", //  "$overAllScannedQty",
                                                      )),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            SizedBox(
                              width: Screens.width(context),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: themes.primaryColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5)),
                                ),
                                onPressed: btnLoading == true
                                    ? null
                                    : enableBtnsave == false
                                        ? null
                                        : () {
                                            FocusScopeNode focuss =
                                                FocusScope.of(context);
                                            if (!focuss.hasPrimaryFocus) {
                                              focuss.unfocus();
                                            }
                                            callbinoutApi();
                                          },
                                child: btnLoading == false
                                    ? Text(
                                        'Save',
                                      )
                                    : SpinKitCircle(
                                        size: Screens.width(context) * 0.07,
                                        color: Colors.white,
                                      ),
                              ),
                            ),
                          ],
                        )
                        // }
                        //  ),
                        ))))
        : Container(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
  }

  callBinStockApi() {
    GitBinInStockAPi.getData(mycontroller[0].text).then((value) {
      if (value.data != null && value.status == true) {
        if (value.data!.length > 0) {
          setState(() {
            binStockdata = value.data!;
            getbinStock = false;
          });
          scannedBincode = mycontroller[0].text;
          mycontroller[1].clear();
          focus[1].requestFocus();
          int isavail = enableBtn();
          if (isavail > 0) {
            setState(() {
              enableBtnsave = true;
            });
          }
        }
      } else if (value.data == null && value.status == false) {
        setState(() {
          getbinStock = false;
        });
        configuration.showDialogBox(
            "Try again...!!", value.message.toString(), context);
        mycontroller[1].clear();
        focus[1].requestFocus();
        ifErrorInPage2GoBack();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          getbinStock = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
        ifErrorInPage2GoBack();
      }
    });
  }

  ifErrorInPage2GoBack() {
    Future.delayed(Duration(milliseconds: 1500), () {
      Navigator.pop(context);
      mycontroller[1].clear();
      mycontroller[0].clear();
      focus[1].requestFocus();
    });
    pageController.animateToPage(--pageChanged,
        duration: Duration(milliseconds: 250), curve: Curves.bounceIn);
  }

//post api
  List<BinOutData> binoutdatapost = [];
  callbinoutApi() async {
    setState(() {
      btnLoading = true;
    });
    for (int i = 0; i < binStockdata.length; i++) {
      binoutdatapost.add(BinOutData(
          qty: binStockdata[i].scanneqty!,
          scanID: 0,
          fromBin: binStockdata[i].frombin == null
              ? "GITBIN"
              : binStockdata[i].frombin!,
          barcode: binStockdata[i].TagNo!,
          toBin: binStockdata[i].toBin == null
              ? scannedBincode
              : binStockdata[i].toBin!,
          deviceCode: binStockdata[i].deviceCode!,
          scantime: binStockdata[i].scanTime!));
    }
    print(binoutdatapost.toString());
    print("json body: " +
        json.encode(binoutdatapost.map((e) => e.tojson()).toList()));
    if (binStockdata.length > 0) {
      BinOutPost.getGlobalData(binoutdatapost).then((value) {
        setState(() {
          btnLoading = false;
        });
        print(value);
        configuration.showDialogBox(
            "Responce", value == '200' ? "Success" : '$value', context);
        Future.delayed(Duration(milliseconds: 1500), () {
          Navigator.pop(context);
          mycontroller[1].clear();
          focus[1].requestFocus();
        });
        if (value == '200') {
          scannedBincode = '';
          mycontroller[0].clear();
          focus[0].requestFocus();
          pageController.animateToPage(--pageChanged,
              duration: Duration(milliseconds: 250), curve: Curves.bounceIn);
          binStockdata.clear();
          binoutdatapost.clear();
          setState(() {
            enableBtnsave = false;
          });
        }
      });
    } else {
      configuration.showDialogBox("Barcode", "No Barcode Scanned..!", context);
    }
  }

//bin scannn
  Container binScanningWidgets(BuildContext context, ThemeData themes) {
    return isbinloading == false
        ? Container(
            padding: EdgeInsets.only(
                left: Screens.width(context) * 0.01,
                right: Screens.width(context) * 0.01,
                top: Screens.bodyheight(context) * 0.01,
                bottom: Screens.bodyheight(context) * 0.01),
            width: Screens.width(context),
            height: Screens.bodyheight(context),
            // color: Colors.deepOrange,
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.only(
                    left: Screens.width(context) * 0.01,
                    right: Screens.width(context) * 0.01,
                  ),
                  //  height: Screens.heigt(context)*0.15,
                  width: Screens.width(context),
                  // color: Colors.red,
                  child: Column(
                    children: [
                      configuration.space1(context),
                    ],
                  ),
                ),
                configuration.space1(context),
                Container(
                  width: Screens.width(context),
                  height: Screens.bodyheight(context) * 0.065,
                  padding: EdgeInsets.only(
                    left: Screens.width(context) * 0.01,
                    right: Screens.width(context) * 0.01,
                  ),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          alignment: Alignment.center,
                          // color: Colors.deepOrange,
                          width: Screens.width(context) * 0.75,
                          child: TextFormField(
                            controller: mycontroller[0],
                            focusNode: focus[0],
                            autofocus: true,
                            showCursor: true,
                            textInputAction: TextInputAction.next,
                            onEditingComplete: () async {
                              checkBinAvailableApi();
                            },
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey[200],
                              // hintText: 'Bin Code Scanning',
                              labelText: "Scan Bin",
                              labelStyle: TextStyle(color: Colors.black),
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: Screens.width(context) * 0.03,
                                  horizontal: Screens.width(context) * 0.01),
                              //  border: InputBorder.none,
                            ),
                            cursorColor: Colors.blue,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            print("hello");
                            FocusScopeNode focus = FocusScope.of(context);
                            if (!focus.hasPrimaryFocus) {
                              focus.unfocus();
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(5),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: themes.primaryColor.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(
                              Icons.qr_code_outlined,
                              color: themes.primaryColor,
                              size: Screens.bodyheight(context) * 0.05,
                            ),
                          ),
                        )
                      ]),
                ),
                configuration.space1(context),
              ],
            ),
          )
        : Container(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
  }

  ////
  bool isbinloading = false;
  checkBinAvailableApi() {
    setState(() {
      isbinloading = true;
    });
    InwardCheckBinAPi.getData(mycontroller[0].text).then((value) {
      //change
      if (value.data != null && value.status == true) {
        print("status status id: ${value.data![0].status}");
        setState(() {
          isbinloading = false;
        });
        if (value.data!.length > 0) {
          print("status status id: ${value.data![0].status}");
          pageController.animateToPage(++pageChanged,
              duration: Duration(milliseconds: 250), curve: Curves.bounceIn);
          callBinStockApi();
        }
        // else if (value.data![0].status == 1) {
        //   configuration.showDialogBox('Bin is Locked!!..', "Try another bin", context);
        // }
      } else if (value.data == null && value.status == false) {
        setState(() {
          isbinloading = false;
        });
        configuration.showDialogBox(
            "Bin is Locked!!..", "Bin auduit completed", context);
        scannedBincode = '';
        mycontroller[0].clear();
        focus[0].requestFocus();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          isbinloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
        scannedBincode = '';
        mycontroller[0].clear();
        focus[0].requestFocus();
      }
    });
  }

  bool btnLoading = false;

  Widget Infield3(ThemeData themes) {
    return Container(
      width: Screens.width(context),
      height: Screens.bodyheight(context) * 0.065,
      padding: EdgeInsets.only(
        left: Screens.width(context) * 0.01,
        right: Screens.width(context) * 0.01,
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Container(
          alignment: Alignment.center,
          // color: Colors.deepOrange,
          width: Screens.width(context) * 0.75,
          child: TextFormField(
              controller: mycontroller[1],
              onEditingComplete: () {
                callBarcodeScann();
              },
              autofocus: true,
              focusNode: focus[1],
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[200],
                // hintText: 'TagCode Scanning',
                labelText: "Scan Barcodes",
                labelStyle: TextStyle(color: Colors.black),
                contentPadding: EdgeInsets.symmetric(
                    vertical: Screens.width(context) * 0.03,
                    horizontal: Screens.width(context) * 0.01),
              )),
        ),
        Container(
          padding: EdgeInsets.all(5),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: themes.primaryColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(15),
          ),
          child: InkWell(
            splashColor: Colors.lightBlueAccent,
            highlightColor: Colors.redAccent,
            onTap: () {
              FocusScopeNode focus = FocusScope.of(context);
              if (!focus.hasPrimaryFocus) {
                focus.unfocus();
              }
              Future.delayed(Duration(seconds: 1), () {
                setState(() {
                  startScan = true;
                });
              });
            },
            child: Icon(
              Icons.qr_code_outlined,
              color: themes.primaryColor,
              size: Screens.bodyheight(context) * 0.05,
            ),
          ),
        ),
        // )
      ]),
    );
  }

  callBarcodeScann() {
    bool emptyField = isFieldEmpty();
    if (emptyField == false) {
      int tagid = checkTagCode();
      if (tagid > -1) {
        updateScannedQty(tagid);
        print("tagid $tagid");
      } else {
        configuration.showDialogBox(
            "Wrong Barcode", "Wrong barcode Scanned..!!", context);
        Future.delayed(Duration(milliseconds: 1500), () {
          Navigator.pop(context);
          mycontroller[1].clear();
          focus[1].requestFocus();
        });
      }
    } else {
      configuration.showDialogBox("BarCode Empty", "Field is empty", context);
      Future.delayed(Duration(milliseconds: 1500), () {
        Navigator.pop(context);
        mycontroller[1].clear();
        focus[1].requestFocus();
      });
    }
  }

  int enableBtn() {
    int isavail = 0;
    for (int i = 0; i < binStockdata.length; i++) {
      if (binStockdata[i].scanneqty == 1) {
        return isavail + 1;
      }
    }
    isavail = 0;
    return isavail;
  }

  bool enableBtnsave = false;

  bool isFieldEmpty() {
    if (mycontroller[1].text.isEmpty) {
      return true;
    }
    return false;
  }

  int scannedUIindex = -1;
  int checkTagCode() {
    for (int i = 0; i < binStockdata.length; i++) {
      if (mycontroller[1].text == binStockdata[i].TagNo) {
        scannedUIindex = i;
        print("scannedUIindex: " + scannedUIindex.toString());
        return scannedUIindex;
      }
    }
    scannedUIindex = -1;
    return -1;
  }

  String? currentDateTime;
  currentDate() {
    DateTime now = DateTime.now();
    setState(() {
      currentDateTime =
          "${now.year.toString()}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
      print("date: " + currentDateTime.toString());
    });
  }

  Future<SharedPreferences> pref = SharedPreferences.getInstance();
  updateScannedQty(int i) async {
    currentDate();
    final SharedPreferences getPref = await pref;
    String data = getPref.getString('deviceID')!;
    if (binStockdata[i].Quantity! > binStockdata[i].scanneqty!) {
      setState(() {
        binStockdata[i].scanneqty = (binStockdata[i].scanneqty! + 1);
        binStockdata[i].frombin = 'GITBIN';
        binStockdata[i].toBin = scannedBincode;
        binStockdata[i].deviceCode = data;
        binStockdata[i].scanID = 0;
        binStockdata[i].scanTime = currentDateTime;
      });
      print(binStockdata[i].toBin);
      mycontroller[1].clear();
      focus[1].requestFocus();
      int isavail = enableBtn();
      if (isavail > 0) {
        setState(() {
          enableBtnsave = true;
        });
      }
    } else {
      configuration.showDialogBox(
          "BarCode", "you scanned more then Quantity..!!", context);
      Future.delayed(Duration(milliseconds: 1500), () {
        Navigator.pop(context);
        mycontroller[1].clear();
        focus[1].requestFocus();
      });
    }
  }

  //for scan
  bool startScan = false;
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

  DateTime? currentBackPressTime;
  Future<bool> onbackpress() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 1)) {
      currentBackPressTime = now;
      print(pageChanged);
      if (pageChanged == 1) {
        print("111111" + pageChanged.toString());

        mycontroller[0].clear();
        focus[0].requestFocus();
        pageController.animateToPage(--pageChanged,
            duration: Duration(milliseconds: 250), curve: Curves.bounceIn);
        return Future.value(false);
      } else if (pageChanged == 0) {
        print("oooo" + pageChanged.toString());
        mycontroller[0].clear();
        return Future.value(true);
      }
    }
    return Future.value(false);
  }
}
