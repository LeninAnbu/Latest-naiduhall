import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whms/Api/BinOutApi/BinOutCheckBinApi.dart';
import 'package:whms/Api/BinOutApi/binOutPostApi.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Models/BinOutModel/BinOutPostData.dart';

import '../../../Api/BinOutApi/GetBinOutStockApi.dart';
// import '../../../Api/InwardApi/CheckBinAvailable.dart';
import '../../../Constant/Appbar.dart';
import '../../../Constant/Config.dart';
import '../../../Models/BinOutModel/GetBinOutStock.dart';

class BinTransferOut extends StatefulWidget {
  const BinTransferOut({Key? key}) : super(key: key);

  @override
  State<BinTransferOut> createState() => _StockAuditState();
}

class _StockAuditState extends State<BinTransferOut> {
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
          appBar: appBar(context, 'BinTransfer Out', Color(0xff6FA6E7)),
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
  List<GetBinOutStockData> binStockdata = [];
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
                                                    child: Text(
                                                      "Bincode: ${binStockdata[i].Bin}",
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
    BinOutStockAPi.getData(mycontroller[0].text).then((value) {
      if (value.data != null && value.status == true) {
        if (value.data!.length > 0) {
          print("ssdfsdfsdfsdf");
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
      if (binStockdata[i].scanneqty != 0) {
        binoutdatapost.add(BinOutData(
            qty: binStockdata[i].scanneqty!,
            scanID: 0,
            fromBin: binStockdata[i].Bin!,
            barcode: binStockdata[i].TagNo!,
            toBin: 'GITBIN',
            deviceCode: binStockdata[i].deviceCode!,
            scantime: binStockdata[i].scanTime!));
      }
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
        }else{
          binoutdatapost.clear();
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
                              //   pageController.jumpToPage(++pageChanged);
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
                // Expanded(
                //     child:
                //     //  FutureBuilder<List<BinOutward>>(
                //     //     future: binOutwardData(),
                //     //     builder: (context, snap) {
                //     //       return snap.data == null
                //     //           ? LoadingScreen()
                //     //           :
                //               ListView.builder(
                //                   itemCount: 10,//
                //                   // snap
                //                   //     .data!.length, // filterData!.length,
                //                   itemBuilder: (c, i) {
                //                     return AnimationConfiguration
                //                         .staggeredList(
                //                             position: i,
                //                             duration: const Duration(
                //                                 milliseconds: 400),
                //                             child:
                //                                 //  SlideAnimation(
                //                                 //   verticalOffset: 500.0,
                //                                 //   horizontalOffset: 500,
                //                                 // child:
                //                                 SlideAnimation(
                //                               duration: const Duration(
                //                                   milliseconds: 300),
                //                               verticalOffset: 500.0,
                //                               horizontalOffset: 500,
                //                               curve: Curves.linear,
                //                               child: Padding(
                //                                 padding: EdgeInsets.only(
                //                                     top: Screens.width(
                //                                             context) *
                //                                         0.01,
                //                                     bottom: Screens.width(
                //                                             context) *
                //                                         0.001),
                //                                 child: Card(
                //                                   shape:
                //                                       RoundedRectangleBorder(
                //                                           borderRadius:
                //                                               BorderRadius
                //                                                   .circular(
                //                                                       15)),
                //                                   child: InkWell(
                //                                     onLongPress: (){
                //                                    //   deleteScanedBin(dataOutward![0].Id.toString() ,snap.data![i].bin);
                //                                     },
                //                                     child: Container(
                //                                       decoration: BoxDecoration(
                //                                           color:
                //                                           //  int.parse(snap.data![i].allocatedQty) - int.parse(snap.data![i].ScannedQty) ==
                //                                           //         0
                //                                           //     ? Colors.green
                //                                           //         .withOpacity(
                //                                           //             0.1)
                //                                           //     :
                //                                                Colors.red
                //                                                   .withOpacity(
                //                                                       0.1),
                //                                           borderRadius:
                //                                               BorderRadius
                //                                                   .circular(
                //                                                       15),
                //                                           border: Border.all(
                //                                               color: themes
                //                                                   .primaryColor)),
                //                                       width: Screens.width(
                //                                           context),
                //                                       padding: EdgeInsets.only(
                //                                           left: Screens.width(
                //                                                   context) *
                //                                               0.01,
                //                                           right: Screens.width(
                //                                                   context) *
                //                                               0.01,
                //                                           top: Screens.width(
                //                                                   context) *
                //                                               0.02,
                //                                           bottom: Screens.width(
                //                                                   context) *
                //                                               0.02),
                //                                       child: Column(
                //                                         // mainAxisAlignment:
                //                                         //     MainAxisAlignment
                //                                         //         .spaceBetween,

                //                                         children: [
                //                                           Container(
                //                                             // width: Screens.width(
                //                                             //         context) *
                //                                             //     0.6,
                //                                             child: Column(
                //                                               crossAxisAlignment:
                //                                                   CrossAxisAlignment
                //                                                       .start,
                //                                               children: [
                //                                                 Container(
                //                                                     width: Screens.width(context) *
                //                                                         0.8,
                //                                                     //  color: Colors.red,
                //                                                     child:
                //                                                         Text(
                //                                                       "Bin: ",
                //                                                       style: themes
                //                                           .textTheme
                //                                           .bodySmall
                //                                           ?.copyWith(
                //                                               fontWeight:
                //                                                   FontWeight
                //                                                       .bold,
                //                                               fontSize: Screens
                //                                                       .width(
                //                                                           context) *
                //                                                   0.04),
                //                                                     )),
                //                                                 SizedBox(
                //                                                   height: Screens.bodyheight(
                //                                                           context) *
                //                                                       0.005,
                //                                                 ),
                //                                                 Row(
                //                                                   mainAxisAlignment:
                //                                                       MainAxisAlignment
                //                                                           .spaceBetween,
                //                                                   children: [
                //                                                     Container(
                //                                                         width: Screens.width(context) *
                //                                                             0.4,
                //                                                         //      color: Colors.red,
                //                                                         child:
                //                                                             Text(
                //                                                           "Qty: ",
                //                                                         )),
                //                                                     Container(
                //                                                         alignment: Alignment
                //                                                             .centerRight,
                //                                                         width: Screens.width(context) *
                //                                                             0.4,
                //                                                         //   color: Colors.red,
                //                                                         child:
                //                                                             Text(
                //                                                           "Scan.Qty: ",
                //                                                         )),
                //                                                   ],
                //                                                 ),
                //                                                 SizedBox(
                //                                                   height: Screens.bodyheight(
                //                                                           context) *
                //                                                       0.005,
                //                                                 ),
                //                                               ],
                //                                             ),
                //                                           ),
                //                                         ],
                //                                       ),
                //                                     ),
                //                                   ),
                //                                 ),
                //                               ),
                //                             ));
                //                   //});
                //         })),
                // SizedBox(
                //   //height: Screens.bodyheight(context) * 0.06,
                //   width: Screens.width(context),
                //   child: ElevatedButton(
                //     style: ElevatedButton.styleFrom(
                //       primary: themes.primaryColor,
                //       shape: RoundedRectangleBorder(
                //           borderRadius: BorderRadius.circular(5)),
                //     ),
                //     onPressed:
                //      btnLoading == true
                //         ? null
                //         :
                //         () {
                //             setState(() {
                //             //  btnLoading = true;
                //             });
                //             FocusScopeNode focuss = FocusScope.of(context);
                //             if (!focuss.hasPrimaryFocus) {
                //               focuss.unfocus();
                //             }

                //                 },

                //     child: btnLoading == false
                //         ? Text(
                //             'Save',
                //           )
                //         : SpinKitCircle(
                //             size: Screens.width(context) * 0.07,
                //             color: Colors.white,
                //           ),
                //   ),
                // ),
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
    TransOutCheckBinAPi.getData(mycontroller[0].text).then((value) {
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
        configuration.showDialogBox("Bin is Locked!!..",
            "Bin has Allocations. Not able to Transfer..!!", context);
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
        binStockdata[i].frombin = binStockdata[i].Bin;
        binStockdata[i].toBin = 'GITBIN';
        binStockdata[i].deviceCode = data;
        binStockdata[i].scanID = 0;
        binStockdata[i].scanTime = currentDateTime;
      });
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
