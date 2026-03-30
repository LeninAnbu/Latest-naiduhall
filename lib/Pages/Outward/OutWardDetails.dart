// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers, unnecessary_string_interpolations, unrelated_type_equality_checks, prefer_is_empty

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:whms/Api/InwardApi/CheckBinAvailable.dart';
import 'package:whms/Api/Outward/OutwardDetails.dart';
import 'package:whms/Api/Outward/OutwardPostApi.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/UserDetails.dart';
import 'package:whms/DB/DBHelper.dart';
import 'package:whms/DB/DBModel/OutWardDBModel/BinOutWardModel.dart';
import 'package:whms/DB/DBModel/OutWardDBModel/OutWardAllocate.dart';
import 'package:whms/DB/DBModel/OutWardDBModel/TagCodeOutwardModel.dart';
import 'package:whms/Models/DataModel/OutwardDataModel.dart';
import 'package:whms/Models/MobileConfigApiModel/MobileConfigModel.dart';
import 'package:whms/Models/OutwardModel/OutwardDetailsModel.dart';
import 'package:whms/Pages/Outward/OutWardMain.dart';
import 'package:whms/Widgets/LoadingScreen.dart';
import '../../../Constant/Screen.dart';

class DetailsOutward extends StatefulWidget {
  const DetailsOutward({Key? key}) : super(key: key);

  @override
  State<DetailsOutward> createState() => DetailsOutwardState();
}

class DetailsOutwardState extends State<DetailsOutward> {
  DBHelper dbHelper = DBHelper();
  static String apiId = '';
  static List<MobileConfigData> configData = [];
  Configuration configuration = Configuration();
  List<TextEditingController> mycontroller =
      List.generate(15, (i) => TextEditingController());
  PageController pageController = PageController(initialPage: 0);
  int pageChanged = 0;
  List<OutwardDetailsData>? dataOutward = [];
  List<OutwardDetailsData>? filterData = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    callApi();
  }

  String dates1 = '';
  callApi()async {
    print("apiId $apiId");
   await OutwardDetailsAPi.getData(apiId).then((value) {
      if (value.data != null && value.status == true) {
        if (value.data!.length > 0) {
          //print("Bin id: ${value.data![0].binNo}");
          setState(() {
            isloading = false;
            dataOutward = value.data!;
            filterData = dataOutward;
            savetoDB();
            // configuration.alignDate(filterData![0].DocDate.toString());
          });
        }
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

  savetoDB() async {
    dbHelper
        .isExistsOutwardAllocate(
            dataOutward![0].Id.toString(), 'outwardAllocate')
        .then((value) {
      if (value! > 0) {
        dbHelper
            .deleteOutwardAllocate(dataOutward![0].Id.toString())
            .then((value) {
          setApiVales();
        });
      } else {
        setApiVales();
      }
      // dbHelper.getInwardAllocate();
    });
  }

  setApiVales() {
    List<OutwardAllocate> values = [];
    for (int i = 0; i < dataOutward!.length; i++) {
      // print("bin: " + dataOutward![i].binNo);
      values.add(OutwardAllocate(
        qty: dataOutward![i].Qty!,
        tagCode: dataOutward![i].TagCode!,
        tagID: dataOutward![i].TagID!,
        lineID: dataOutward![i].Id!,
        binNo: dataOutward![i].binNo,
        cardCode: dataOutward![i].CardCode!,
        cardName: dataOutward![i].CardName!,
        docDate: dataOutward![i].DocDate!,
        docNum: dataOutward![i].DocNum!,
        itemCode: dataOutward![i].ItemCode!,
        itemName: dataOutward![i].ItemName!,
        listID: dataOutward![i].ListID!,
        // name: dataOutward![i].Name!,
        pickListNo: dataOutward![i].PickListNo.toString(),
        binOrder: dataOutward![i].binOrder!,
      ));
    }
    dbHelper
        .insertOutwardAlocate(values, 'outwardAllocate')
        .then((value) async {
      // print("inserted!!");
      //  setState(() {
      //  await   dbHelper.getOutwardAllocate();
      await binOutwardData();
      await getBinValuesInDB();
      // });
    });
  }

  List<BinOutward> bindata = [];

  Future<List<BinOutward>> binOutwardData() async {
    Future<List<BinOutward>> data =
        dbHelper.binViewOutward(dataOutward![0].Id.toString());
    setState(() {
      isFutureLoad = false;
    });
    return data;
  }

  getBinValuesInDB() async {
    bindata = await dbHelper.binViewOutward(dataOutward![0].Id.toString());
  }

//--correct
  Future<List<TagCodeOutward>> tagcodeDataOutWard(String id, String bin) async {
    Future<List<TagCodeOutward>> data = dbHelper.tagViewOutward(id, bin);
    setState(() {
      isFutureLoad = false;
    });
    return Future.value(data);
  }

  bool isloading = true;
  bool isFutureLoad = true;
  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);

    return WillPopScope(
      onWillPop: onbackpress,
      child: Scaffold(
        appBar: appBar(context, 'Outward', Color(0xff6FA6E7)),
        body: isloading == true || dataOutward!.length < 1
            ? LoadingScreen()
            : PageView(
                physics: new NeverScrollableScrollPhysics(),
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    pageChanged = index;
                  });
                  //  print(pageChanged);
                },
                children: [
                  listOutWardDetail(context, themes),
                  scanOutward(context, themes),
                  allocationPage(context, themes),
                ],
              ),
        //  floatingActionButton:  pageChanged==0?FloatingActionButton(
        //    onPressed: (){},
        //    child: Text('AdHoc',style: themes.textTheme.bodyText2?.copyWith(

        //    ),),

        //  ):null,
      ),
    );
  }

  String? scannedbin;
  List<int> getsScannedQty = [];
  List<FocusNode> focus = List.generate(15, (i) => FocusNode());

  Container scanOutward(BuildContext context, ThemeData themes) {
    return startScan == false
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
                child: FutureBuilder<List<TagCodeOutward>>(
                    future: tagcodeDataOutWard(
                        dataOutward![0].Id.toString(), mycontroller[0].text),
                    builder: (context, snap) {
                      if (snap.data == null) {
                        return LoadingScreen();
                      }
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            //  height: Screens.heigt(context)*0.15,
                            width: Screens.width(context),
                            //color: Colors.red,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: Screens.width(context),
                                  // height: Screens.heigt(context)*0.07,
                                  //color: Colors.white,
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
                                                "$scannedbin",
                                                style:
                                                    themes.textTheme.subtitle1,
                                              ),
                                              Text(
                                                "Selected Bin",
                                                style: themes
                                                    .textTheme.subtitle1
                                                    ?.copyWith(
                                                        color: Colors.grey),
                                              ),
                                            ],
                                          ),

                                          Column(
                                            children: [
                                              Text(
                                                "$finalAlocatedQty", //   "${snap.data!.map((e) => e.allocatedQty)}", // "${tag[i].allocatedQty}",     // snap.data![0]
                                                //     .allocatedQty, //  "${totalQty!.toStringAsFixed(0)}",
                                                style:
                                                    themes.textTheme.subtitle1,
                                              ),
                                              Text(
                                                "Alloc. Qty",
                                                style: themes
                                                    .textTheme.subtitle1
                                                    ?.copyWith(
                                                        color: Colors.grey),
                                              ),
                                            ],
                                            //   );
                                            // }
                                          ),
                                          //   FutureBuilder<List<Bin>>(
                                          //     future: binData(),
                                          //     builder: (context,snap) {
                                          //       if(snap.data==null){
                                          //   return LoadingScreen();
                                          // }
                                          //       return
                                          Column(
                                            children: [
                                              Text(
                                                // snap.data![0]
                                                "$finalScannedQty", //   "${snap.data[].ScannedQty }", //  snap.data!.map((e) => e.ScannedQty) "${tag[0].ScannedQty}", //     .ScannedQty, // "$overAllScannedQty",
                                                style:
                                                    themes.textTheme.subtitle1,
                                              ),
                                              Text(
                                                "Scan. Qty",
                                                style: themes
                                                    .textTheme.subtitle1
                                                    ?.copyWith(
                                                        color: Colors.grey),
                                              ),
                                            ],
                                            //   );
                                            // }
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                configuration.space1(context),
                                SizedBox(
                                  height: Screens.bodyheight(context) * 0.02,
                                ),
                                Infield3(themes),
                                SizedBox(
                                  height: Screens.bodyheight(context) * 0.02,
                                ),
                                configData[0].Out_Qty_Consideration == 1
                                    ? SizedBox()
                                    : Container(
                                        padding: EdgeInsets.only(
                                          left: Screens.width(context) * 0.01,
                                          right: Screens.width(context) * 0.01,
                                        ),
                                        width: Screens.width(context),
                                        height:
                                            Screens.bodyheight(context) * 0.065,
                                        child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                alignment: Alignment.center,
                                                // color: Colors.deepOrange,
                                                width: Screens.width(context) *
                                                    0.75,
                                                child: TextFormField(
                                                  keyboardType:
                                                      TextInputType.number,
                                                  controller: mycontroller[3],
                                                  showCursor: true,
                                                  focusNode: focus[3],
                                                  textInputAction:
                                                      TextInputAction.next,
                                                  readOnly: configData[0]
                                                              .Out_Qty_Consideration ==
                                                          1
                                                      ? true
                                                      : false,
                                                  validator: (value) {
                                                    if (value!.isEmpty) {
                                                      return "Required *";
                                                    }
                                                    return null;
                                                  },
                                                  decoration: InputDecoration(
                                                    filled: true,
                                                    fillColor: Colors.grey[200],
                                                    // hintText: 'Enter Quantity',
                                                    labelText: "Enter Quantity",
                                                    contentPadding:
                                                        EdgeInsets.symmetric(
                                                            vertical:
                                                                Screens.width(
                                                                        context) *
                                                                    0.03,
                                                            horizontal:
                                                                Screens.width(
                                                                        context) *
                                                                    0.01),
                                                    //  border: InputBorder.none,
                                                  ),
                                                  cursorColor: Colors.blue,
                                                ),
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  // configData[0].Out_Qty_Consideration == 1?null:

                                                  tagCodeScanningCompleted();
                                                  //    tagCodeScanningCompleted2();
                                                  //  : setQtyFocus();
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.all(5),
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: themes.primaryColor
                                                        .withOpacity(0.15),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                  ),
                                                  child: Icon(
                                                    Icons
                                                        .arrow_right_alt_rounded,
                                                    color: themes.primaryColor,
                                                    size: Screens.bodyheight(
                                                            context) *
                                                        0.05,
                                                  ),
                                                ),
                                              )
                                            ]),
                                      ),
                                SizedBox(
                                  height: Screens.bodyheight(context) * 0.01,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: Screens.bodyheight(context) * 0.01,
                          ),
                          Expanded(
                              child: ListView.builder(
                                  itemCount: snap.data!.length, // tag.length,
                                  //snap
                                  //  .data!.length, //scannedData.length,
                                  itemBuilder: (c, i) {
                                    return Padding(
                                      padding: EdgeInsets.only(
                                          top: Screens.width(context) * 0.01,
                                          bottom:
                                              Screens.width(context) * 0.01),
                                      child: Card(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10)),
                                        child: InkWell(
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: // "${}",
                                                    int.parse(snap.data![i]
                                                                    .allocatedQty) -
                                                                int.parse(snap
                                                                    .data![i]
                                                                    .ScannedQty) ==
                                                            0
                                                        ? Colors.green
                                                            .withOpacity(0.1)
                                                        : Colors.red
                                                            .withOpacity(0.1),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                border: Border.all(
                                                    color:
                                                        themes.primaryColor)),
                                            width: Screens.width(context),
                                            padding: EdgeInsets.only(
                                              top: Screens.bodyheight(context) *
                                                  0.01,
                                              bottom:
                                                  Screens.bodyheight(context) *
                                                      0.01,
                                              left:
                                                  Screens.width(context) * 0.02,
                                              right:
                                                  Screens.width(context) * 0.02,
                                            ),
                                            child: Column(
                                              children: [
                                                // Container(
                                                //   child: Text(
                                                //       "Itemcode: ${scannedData[i].itemcode}"),
                                                // ),

                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                        width: Screens.width(
                                                                context) *
                                                            0.4,
                                                        // color: Colors.red,
                                                        child: Text(
                                                          "Barcode: ${snap.data![i].tagCode}",
                                                          style: themes
                                                              .textTheme
                                                              .bodySmall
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
                                                  height: Screens.bodyheight(
                                                          context) *
                                                      0.01,
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        width: Screens.width(
                                                                context) *
                                                            0.3,
                                                        //         color: Colors.green,
                                                        child: Text(
                                                          "${snap.data![i].itemCode}",
                                                        )),
                                                    Container(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        width: Screens.width(
                                                                context) *
                                                            0.58,
                                                        //     color: Colors.red,
                                                        child: Text(
                                                          "${snap.data![i].itemName}",
                                                        )),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: Screens.bodyheight(
                                                          context) *
                                                      0.01,
                                                ),
                                                Container(
                                                  width:
                                                      Screens.width(context) *
                                                          0.89,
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
                                                            "Alloc.Qty: ${snap.data![i].allocatedQty}", //     "${snap.data![i].allocatedQty}", // "${totalQty!.toStringAsFixed(0)}",
                                                          )),
                                                      Container(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          width: Screens.width(
                                                                  context) *
                                                              0.4,
                                                          //    color: Colors.green,
                                                          child: Text(
                                                            "Scan.Qty: ${snap.data![i].ScannedQty}", //      "${snap.data![i].ScannedQty}", //  "$overAllScannedQty",
                                                          )),
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  })),
                        ],
                      );
                    }),
              ),
            )))
        : Container(
            child: Stack(
              alignment: Alignment.center,
              children: [
                buildQRView(context),
                Positioned(bottom: 10, child: buildResult()),
                Positioned(top: 10, child: controllButtons())
              ],
            ),
          );
  }

  int binDataIndex = -1;
  int checkBinAvailableORNot() {
    print("prinnnnn: " + mycontroller[0].text);
    for (int i = 0; i < bindata.length; i++) {
      print("bindata[i].bin: ${bindata[i].bin.toString()}");
      if (mycontroller[0].text == bindata[i].bin) {
        binDataIndex = i;
        print("index $i");
        print("binDataIndex: " + binDataIndex.toString());
        return binDataIndex;
      } else if (" " == bindata[i].bin.toString()) {
        if (mycontroller[0].text.isNotEmpty) {
          print("index aaaaaaa");
          return -1;
        }
      }
    }
    return -2;
  }

  checkBinAvailableApi() async{
    setState(() {
      isloading = true;
    });
  await  InwardCheckBinAPi.getData(mycontroller[0].text).then((value) {
      //change
      if (value.data != null && value.status == true) {
        print("status status id: ${value.data![0].status}");
        setState(() {
          isloading = false;
        });
        if (value.data![0].status == 0) {
          print("status status id: ${value.data![0].status}");
          afterBinScann();
        } else if (value.data![0].status == 1) {
          configuration.showDialogBox('Error', "Bin is Locked!!..", context);
        }
      } else if (value.data == null && value.status == false) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.message.toString(), context);
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
      }
    });
  }

  afterBinScann() {
    int bindata = checkBinAvailableORNot();
    print("bindata bindata $bindata");
    if (bindata >= -1) {
      gotoScanPage();
    } else if (bindata < -1) {
      configuration.showDialogBox("Error", 'You scanned wrong bin', context);
    }
  }

  gotoScanPage() {
    clearAllData();
    clickedItem = dataOutward![0].Id!;
    print("clickedItem: " + clickedItem.toString());
    setState(() {
      scannedbin = mycontroller[0].text;
      //  print("$scannedbin");
    });

    tagcodeDataOutWard(dataOutward![0].Id.toString(), mycontroller[0].text)
        .then((value) async {
      await gettDBOutwardTagCodeData();
      // await getTotalAlocateQty();
      // await getTotalScannedQty();
      Future.delayed(Duration(milliseconds: 100), () async {
        await pageController.animateToPage(++pageChanged,
            duration: Duration(milliseconds: 250), curve: Curves.bounceIn);
      });
    });
  }

  String? tagCode;
  double scannedQty = 0;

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
              //   onTap: () {
              //     //   isTagCodeAvailable2();
              // //    getTotalAlocateQty();
              //   },
              controller: mycontroller[1],
              validator: (value) {
                if (value!.isEmpty) {
                  return "Required *";
                }

                return null;
              },
              onEditingComplete: () {
                configData[0].Out_Qty_Consideration == 1
                    ? tagCodeScanningCompleted()
                    : setQtyFocus();
              },
              autofocus: true,
              showCursor: configData[0].Out_BatchCode_Scan == 0 ? false : true,
              readOnly: configData[0].Out_BatchCode_Manual == 0 ? true : false,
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
            onTap: configData[0].Out_BatchCode_Camera == 0
                ? null
                : () {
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

  int scannedItemIndex = -1;
  int scannedUIindex = -1;

  tagCodeScanningCompleted() async {
    bool emptyField = isFieldEmpty();
    if (emptyField == false) {
      int tagid = checkTagCode();
      print("tagid $tagid");
      if (tagid > -1) {
        checkQuantity(configData[0].Out_Qty_Consideration == 1
            ? 1
            : int.parse(mycontroller[3].text));
      } else {
        mycontroller[1].clear();
        focus[1].requestFocus();
        configuration.showDialogBox("Error", "wrong bar code", context);
      }
    } else {
      mycontroller[1].clear();
      focus[1].requestFocus();
      configuration.showDialogBox("Error", "Field is empty", context);
    }
  }
//

  List<TagCodeOutward> tag = [];
  checkQuantity(int i) {
    int sumQty = (i + int.parse(tag[scannedUIindex].ScannedQty));
    int totalQty = int.parse(tag[scannedUIindex].allocatedQty);
    print("qty..." + totalQty.toString());
    print("sumQty..." + sumQty.toString());

    if (totalQty >= sumQty) {
      addValuesDB();
      print(totalQty >= sumQty);
    } else {
      configuration.showDialogBox(
          "Error", 'You enter more than Quantity', context);
      mycontroller[1].clear();
      focus[1].requestFocus();
    }
  }

  addValuesDB() async {
    currentDate();
    dbHelper
        .inserOutwardDetails(
            mycontroller[0].text,
            mycontroller[1].text,
            dataOutward![0].Id.toString(),
            configData[0].Out_Qty_Consideration == 1
                ? "1"
                : mycontroller[3].text,
            '$currentDateTime')
        .then((value) {
      setState(() {
        tagcodeDataOutWard(dataOutward![0].Id.toString(), mycontroller[0].text)
            .then((value) async {
          await gettDBOutwardTagCodeData();
        });
      });
    });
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

  int checkTagCode() {
    for (int i = 0; i < tag.length; i++) {
      print("falseeeeee");
      if (mycontroller[1].text == tag[i].tagCode) {
        scannedUIindex = i;
        print("index $i");
        print("scannedUIindex: " + scannedUIindex.toString());
        return scannedUIindex;
      }
    }
    scannedUIindex = -1;
    print("scannedUIindex: " + scannedUIindex.toString());
    return -1;
  }

  bool isFieldEmpty() {
    if (mycontroller[1].text.isEmpty) {
      // if(){

      // }
      return true;
    }
    return false;
  }

  setQtyFocus() {
    focus[3].requestFocus();
  }

  bool isdeleted = false;
  int clickedItem = 0;
  Container listOutWardDetail(BuildContext context, ThemeData themes) {
    return startScan == false
        ? Container(
            width: Screens.width(context),
            height: Screens.bodyheight(context),
            child: Center(
              child: Container(
                alignment: Alignment.center,
                width: Screens.width(context),
                height: Screens.bodyheight(context),
                padding: EdgeInsets.only(
                    left: Screens.width(context) * 0.02,
                    right: Screens.width(context) * 0.02,
                    top: Screens.width(context) * 0.02,
                    bottom: Screens.width(context) * 0.02),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Container(
                          //       width: Screens.width(context) * 0.25,
                          //       // height: Screens.heigt(context)*0.07,
                          //       //   color: Colors.red,
                          //       alignment: Alignment.centerLeft,
                          //       child: Text(
                          //         "CardCode",
                          //         // style: TextStyles.headline(context),
                          //       ),
                          //     ),
                          //     Container(
                          //       width: Screens.width(context) * 0.02,
                          //       // height: Screens.heigt(context)*0.07,
                          //       //   color: Colors.blue,
                          //       alignment: Alignment.centerLeft,
                          //       child: Text(
                          //         ":",
                          //         // style: TextStyles.headline(context),
                          //       ),
                          //     ),
                          //     Container(
                          //       width: Screens.width(context) * 0.63,
                          //       // height: Screens.heigt(context)*0.07,
                          //       //    color: Colors.green,
                          //       alignment: Alignment.centerLeft,
                          //       child: Text(
                          //         "${filterData![0].CardCode}",
                          //         // style: TextStyles.headline(context),
                          //       ),
                          //     ),
                          //   ],
                          // ),
                          // configuration.space1(context),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: Screens.width(context) * 0.25,
                                // height: Screens.heigt(context)*0.07,
                                //    color: Colors.red,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "CardName",
                                  // style: TextStyles.headline(context),
                                ),
                              ),
                              Container(
                                width: Screens.width(context) * 0.02,
                                // height: Screens.heigt(context)*0.07,
                                //      color: Colors.blue,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  ":",
                                  // style: TextStyles.headline(context),
                                ),
                              ),
                              Container(
                                width: Screens.width(context) * 0.63,
                                // height: Screens.heigt(context)*0.07,
                                //      color: Colors.green,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "${filterData![0].CardName}",
                                  // style: TextStyles.headline(context),
                                ),
                              ),
                            ],
                          ),

                          configuration.space1(context),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: Screens.width(context) * 0.25,
                                // height: Screens.heigt(context)*0.07,
                                //    color: Colors.red,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Document",
                                  // style: TextStyles.headline(context),
                                ),
                              ),
                              Container(
                                width: Screens.width(context) * 0.02,
                                // height: Screens.heigt(context)*0.07,
                                //      color: Colors.blue,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  ":",
                                  // style: TextStyles.headline(context),
                                ),
                              ),
                              Container(
                                width: Screens.width(context) * 0.63,
                                // height: Screens.heigt(context)*0.07,
                                //      color: Colors.green,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "${filterData![0].DocNum} " +
                                      configuration.alignDate(
                                          filterData![0].DocDate.toString()),
                                  // style: TextStyles.headline(context),
                                ),
                              ),
                            ],
                          ),
                          configuration.space1(context),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Container(
                          //       width: Screens.width(context) * 0.25,
                          //       // height: Screens.heigt(context)*0.07,
                          //       //    color: Colors.red,
                          //       alignment: Alignment.centerLeft,
                          //       child: Text(
                          //         "Docdate",
                          //         // style: TextStyles.headline(context),
                          //       ),
                          //     ),
                          //     Container(
                          //       width: Screens.width(context) * 0.02,
                          //       // height: Screens.heigt(context)*0.07,
                          //       //      color: Colors.blue,
                          //       alignment: Alignment.centerLeft,
                          //       child: Text(
                          //         ":",
                          //         // style: TextStyles.headline(context),
                          //       ),
                          //     ),
                          //     Container(
                          //       width: Screens.width(context) * 0.63,
                          //       // height: Screens.heigt(context)*0.07,
                          //       //      color: Colors.green,
                          //       alignment: Alignment.centerLeft,
                          //       child: Text(
                          //         "${filterData![0].DocDate}",
                          //         // style: TextStyles.headline(context),
                          //       ),
                          //     ),
                          //   ],
                          // ),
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
                                onTap: () {
                                  // print( mycontroller[0].text);
                                  // dbHelper.getInwardAllocate();
                                },
                                controller: mycontroller[0],
                                focusNode: focus[0],
                                showCursor: configData[0].Out_BinCode_Scan == 0
                                    ? false
                                    : true,
                                readOnly: configData[0].Out_BinCode_Manual == 0
                                    ? true
                                    : false,
                                textInputAction: TextInputAction.next,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Required *";
                                  }

                                  return null;
                                },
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
                                      horizontal:
                                          Screens.width(context) * 0.01),
                                  //  border: InputBorder.none,
                                ),
                                cursorColor: Colors.blue,
                              ),
                            ),
                            InkWell(
                              onTap: configData[0].Out_BinCode_Camera ==
                                      0 //chchchc
                                  ? () {
                                      pageController
                                          .jumpToPage(2 + pageChanged);
                                    } //null
                                  : () {
                                      binScan = true;
                                      print("hello");
                                      // focus.unfocus();
                                      FocusScopeNode focus =
                                          FocusScope.of(context);
                                      if (!focus.hasPrimaryFocus) {
                                        focus.unfocus();
                                      }
                                      Future.delayed(Duration(seconds: 1), () {
                                        setState(() {
                                          startScan = true;
                                        });
                                      });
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
                    Expanded(
                        child: FutureBuilder<List<BinOutward>>(
                            future: binOutwardData(),
                            builder: (context, snap) {
                              return snap.data == null
                                  ? LoadingScreen()
                                  : ListView.builder(
                                      itemCount: snap
                                          .data!.length, // filterData!.length,
                                      itemBuilder: (c, i) {
                                        return 
                                        // AnimationConfiguration
                                        //     .staggeredList(
                                        //         position: i,
                                        //         duration: const Duration(
                                        //             milliseconds: 400),
                                        //         child:
                                        //             //  SlideAnimation(
                                        //             //   verticalOffset: 500.0,
                                        //             //   horizontalOffset: 500,
                                        //             // child:
                                        //             SlideAnimation(
                                        //           duration: const Duration(
                                        //               milliseconds: 300),
                                        //           verticalOffset: 500.0,
                                        //           horizontalOffset: 500,
                                        //           curve: Curves.linear,
                                        //           child: Padding(
                                        //             padding: EdgeInsets.only(
                                        //                 top: Screens.width(
                                        //                         context) *
                                        //                     0.01,
                                        //                 bottom: Screens.width(
                                        //                         context) *
                                        //                     0.001),
                                        //             child: 
                                                    Card(
                                                      shape:
                                                          RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          15)),
                                                      child: InkWell(
                                                        onLongPress: () {
                                                          deleteScanedBin(
                                                              dataOutward![0]
                                                                  .Id
                                                                  .toString(),
                                                              snap.data![i]
                                                                  .bin);
                                                        },
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                              color: int.parse(snap.data![i].allocatedQty) - int.parse(snap.data![i].ScannedQty) ==
                                                                      0
                                                                  ? Colors.green
                                                                      .withOpacity(
                                                                          0.1)
                                                                  : Colors.red
                                                                      .withOpacity(
                                                                          0.1),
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
                                                            // mainAxisAlignment:
                                                            //     MainAxisAlignment
                                                            //         .spaceBetween,

                                                            children: [
                                                              Container(
                                                                // width: Screens.width(
                                                                //         context) *
                                                                //     0.6,
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Container(
                                                                        width: Screens.width(context) *
                                                                            0.8,
                                                                        //  color: Colors.red,
                                                                        child:
                                                                            Text(
                                                                          "Bin: ${snap.data![i].bin}",
                                                                          style: themes
                                                                              .textTheme
                                                                              .bodySmall
                                                                              ?.copyWith(fontWeight: FontWeight.bold, fontSize: Screens.width(context) * 0.04),
                                                                        )),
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
                                                                            child:
                                                                                Text(
                                                                              "Alloc.Qty: ${snap.data![i].allocatedQty}",
                                                                            )),
                                                                        Container(
                                                                            alignment: Alignment
                                                                                .centerRight,
                                                                            width: Screens.width(context) *
                                                                                0.4,
                                                                            //   color: Colors.red,
                                                                            child:
                                                                                Text(
                                                                              "Scan.Qty: ${snap.data![i].ScannedQty}",
                                                                            )),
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
                                                      )
                                                     );
                                                //   ),
                                                // ));
                                      });
                            })),
                    SizedBox(
                      //height: Screens.bodyheight(context) * 0.06,
                      width: Screens.width(context),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: themes.primaryColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5)),
                        ),
                        onPressed: btnLoading == true
                            ? null
                            : () {
                                FocusScopeNode focuss = FocusScope.of(context);
                                if (!focuss.hasPrimaryFocus) {
                                  focuss.unfocus();
                                }
                                //check one
                                List<OutwardScan> datapost = [];
                                int allocQty = getTotalBinAlocateQty();
                                int scanQty = getTotalBinScannedQty();
                                // print("allocQty: $allocQty");
                                // print("scanQty: $scanQty");
                                dbHelper
                                    .getAllOutwardData(
                                        dataOutward![0].Id.toString())
                                    .then((value) {
                                  if (value.length > 0) {
                                    for (int i = 0; i < value.length; i++) {
                                      datapost.add(OutwardScan(
                                        BinCode: value[i].bincode,
                                        Qty: int.parse(
                                            value[i].qty.toStringAsFixed(0)),
                                        lineID: value[i].lineID,
                                        tagCode: value[i].tagCode,
                                        tagID: value[i].tagID.toString(),
                                        id: value[i].id!,
                                        dateTime: value[i].dateTime,
                                        deviceCode: UserDetails.deviceID,
                                      ));
                                    }
                                    if (allocQty == scanQty) {
                                      callSavePostApi(
                                          datapost, allocQty, scanQty);
                                    } else {
                                      //showSnackbar("Scan all barcodes..");
                                      showDialogBox('Partially scanned, continue to save?',
                                          datapost, allocQty, scanQty);
                                    }
                                  }
                                });
                              },
                        // : null,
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
                ),
              ),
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
          );
  }

  callSaveDialog() async {
    showDialog<dynamic>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final theme = Theme.of(context);
            return AlertDialog(
              title: Center(
                  child: Text(
                "Are you sure want to Save!!..",
                style: theme.textTheme.headline6?.copyWith(
                    color: Colors.red, fontSize: Screens.width(context) * 0.04),
              )),
              actions: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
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
                      onPressed: () async {
                       
                      },
                      child: Text(
                        "Save",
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

  void showDialogBox(
      String title, List<OutwardScan> datapost, int allocQty, int scanQty) {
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
                style: theme.textTheme.headline6?.copyWith(color: Colors.black),
              )),
              // content: Container(
              //   //  color: Colors.black12,
              //   // height: Screens.heigth(context) * 0.4,
              //   width: Screens.width(context) * 0.8,
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.center,
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     mainAxisSize: MainAxisSize.min,
              //     children: [
              //       SizedBox(
              //         height: Screens.bodyheight(context) * 0.01,
              //       ),
              //     ],
              //   ),
              // ),404725
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    callSavePostApi(datapost, allocQty, scanQty);
                  },
                  child: Text(
                    "Yes",
                    style: theme.textTheme.bodyText1
                        ?.copyWith(color: Colors.white),
                  ),
                  style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Colors.green)),
                ),
                TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "No",
                      style: theme.textTheme.bodyText1
                          ?.copyWith(color: Colors.white),
                    ),
                    style: ButtonStyle(
                        backgroundColor:
                            MaterialStateProperty.all<Color>(Colors.green)),
                  ),
              ],
            );
          },
        );
      },
    );
  }

  showSnackbar(String msg) {
    final sn = SnackBar(
      content: Text("$msg"),
      duration: Duration(seconds: 3),
    );
    ScaffoldMessenger.of(context).showSnackBar(sn);
  }

  deleteScanedBin(String id, String bin) {
    // configuration.showDeleteDialog("Are you sure want to delete!!..", context,id,bin);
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
                "Are you sure want to delete!!..",
                style: theme.textTheme.headline6?.copyWith(
                    color: Colors.red, fontSize: Screens.width(context) * 0.04),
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
                        dbHelper.deleteOutwardScannedQty(id, bin).then((value) {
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

  int totalBinAlocateQty = 0;
  int getTotalBinAlocateQty() {
    List<int> listTotal = [];
    setState(() {
      var total = bindata.map((e) => e.allocatedQty);
      //  print(total);
      listTotal = total.map(int.parse).toList();
      //  print(listTotal);
      totalBinAlocateQty = listTotal.reduce((a, b) => a + b);
      //  print(totalBinAlocateQty);
    });
    return totalBinAlocateQty;
  }

  int totalBinScannedQty = 0;
  int getTotalBinScannedQty() {
    List<int> listTotal = [];
    setState(() {
      var total = bindata.map((e) => e.ScannedQty);
      //  print(total);
      listTotal = total.map(int.parse).toList();
      //  print(listTotal);
      totalBinScannedQty = listTotal.reduce((a, b) => a + b);
      // print(totalBinScannedQty);
    });
    return totalBinScannedQty;
  }

  callSavePostApi(List<OutwardScan> datapost, int allocQty, int scanQty)async {
    setState(() {
      btnLoading = true;
    });
    OutwardPost.meth(datapost);
  await  OutwardPost.getGlobalData(datapost).then((value) {
      if (value.rescode! >= 200 && value.rescode! <= 210) {
        setState(() {
          btnLoading = false;
        });

        if (allocQty == scanQty) {
          dbHelper.deleteOutwardAllocate(dataOutward![0].Id.toString());
          dbHelper.deleteOutward(dataOutward![0].Id.toString());
        }
        configuration.showDialogBoxSuccess(
            value.message, value.data![0].msg.toString(), context);
        Future.delayed(Duration(milliseconds: 1000), () {
          Navigator.pop(context);
        });
        Future.delayed(Duration(milliseconds: 1100), () {
          // Navigator.of(context).pushAndRemoveUntil(
          //     MaterialPageRoute(builder: (context) => OutWardMain()),
          //     (route) => false);
          Navigator.pop(context);
        });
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
  }

  bool binScan = false;

  gettDBOutwardTagCodeData() async {
    tag = await dbHelper.tagViewOutward(
        dataOutward![0].Id.toString(), mycontroller[0].text);
    if (tag.length > 0) {
      //   print("TagCode> datass : " + tag.length.toString());
      // print("TagCode> toList() : " + tag[0].allocatedQty.toString());
      await getTotalAlocateQty();
      await getTotalScannedQty();
      mycontroller[1].clear();
      focus[1].requestFocus();
    }

    mycontroller[1].clear();
    focus[1].requestFocus();
  }

  int? finalAlocatedQty;
  getTotalAlocateQty() {
    List<int> listTotal = [];
    setState(() {
      var total = tag.map((e) => e.allocatedQty);
      //  print(total);
      listTotal = total.map(int.parse).toList();
      //  print(listTotal);
      finalAlocatedQty = listTotal.reduce((a, b) => a + b);
      //  print(finalAlocatedQty);
    });
  }

  int? finalScannedQty;

  getTotalScannedQty() {
    List<int> listTotal = [];
    setState(() {
      var total = tag.map((e) => e.ScannedQty);
      //  print(total);
      listTotal = total.map(int.parse).toList();
      //  print(listTotal);
      finalScannedQty = listTotal.reduce((a, b) => a + b);
      //  print("finalScannedQty: " + finalScannedQty.toString());
    });
  }

  bool btnLoading = false;
  // allocationPage

  Container allocationPage(BuildContext context, ThemeData themes) {
    return Container(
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
              color: themes.primaryColor.withOpacity(0.1), //Colors.grey[200],
              borderRadius:
                  BorderRadius.circular(Screens.width(context) * 0.02),
            ),
            child: TextField(
              //  controller: mycontroller[0],
              autocorrect: false,
              //   style: TextStyles.bodytext2(context),
              onChanged: (v) {
                setState(() {
                  // filterData = inWarddata
                  //     .where((e) =>
                  //         e.CardName!
                  //             .toLowerCase()
                  //             .contains(v.toLowerCase()) ||
                  //         e.CardCode!
                  //             .toLowerCase()
                  //             .contains(v.toLowerCase()))
                  //     .toList();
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
                  itemCount: 15,
                  itemBuilder: (c, i) {
                    return 
                    // AnimationConfiguration.staggeredList(
                    //     position: 1,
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
                    //                     top: Screens.width(context) * 0.01,
                    //                     bottom: Screens.width(context) * 0.01),
                    //                 child: 
                                    
                                    Card(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: InkWell(
                                          onTap: () {},
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color:
                                                    // int.parse(snap.data![i].allocatedQty) - int.parse(snap.data![i].ScannedQty) ==
                                                    //         0
                                                    //     ?
                                                    // Colors.green
                                                    //     .withOpacity(
                                                    //         0.1)
                                                    Colors.red.withOpacity(0.1),
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border: Border.all(
                                                    color:
                                                        themes.primaryColor)),
                                            width: Screens.width(context),
                                            padding: EdgeInsets.only(
                                                left: Screens.width(context) *
                                                    0.01,
                                                right: Screens.width(context) *
                                                    0.01,
                                                top: Screens.width(context) *
                                                    0.02,
                                                bottom: Screens.width(context) *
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
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.44,
                                                              //    color: Colors.red,
                                                              child: Text(
                                                                "Bin: ",
                                                                style: themes
                                                                    .textTheme
                                                                    .bodySmall
                                                                    ?.copyWith(
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .bold,
                                                                        fontSize:
                                                                            Screens.width(context) *
                                                                                0.04),
                                                              )),
                                                          Container(
                                                              alignment: Alignment
                                                                  .centerRight,
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.44,
                                                              //  color: Colors.red,
                                                              child: Text(
                                                                "Barcode: ",
                                                                style: themes
                                                                    .textTheme
                                                                    .bodySmall
                                                                    ?.copyWith(
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .bold,
                                                                        fontSize:
                                                                            Screens.width(context) *
                                                                                0.04),
                                                              )),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.bodyheight(
                                                                    context) *
                                                                0.005,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Container(
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.44,
                                                              //    color: Colors.red,
                                                              child: Text(
                                                                "ItemCode ",
                                                              )),
                                                          Container(
                                                              alignment: Alignment
                                                                  .centerRight,
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.44,
                                                              //  color: Colors.red,
                                                              child: Text(
                                                                "ItemName ",
                                                              )),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.bodyheight(
                                                                    context) *
                                                                0.005,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Container(
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.4,
                                                              //      color: Colors.red,
                                                              child: Text(
                                                                "Alloc.Qty: ",
                                                              )),
                                                          Container(
                                                              alignment: Alignment
                                                                  .centerRight,
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.4,
                                                              //   color: Colors.red,
                                                              child: Text(
                                                                "Scan.Qty:",
                                                              )),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        height:
                                                            Screens.bodyheight(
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
          SizedBox(
            height: Screens.bodyheight(context) * 0.06,
            width: Screens.width(context),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: themes.primaryColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5)),
              ),
              onPressed: btnLoading == true
                  ? null
                  : () {
                      setState(() {
                        // btnLoading = true;
                      });
                      FocusScopeNode focuss = FocusScope.of(context);
                      if (!focuss.hasPrimaryFocus) {
                        focuss.unfocus();
                      }
                      print("object");
                    },
              // : null,
              child: btnLoading == false
                  ? Text(
                      'Allocate',
                    )
                  : SpinKitCircle(
                      size: Screens.width(context) * 0.07,
                      color: Colors.white,
                    ),
            ),
          ),
        ],
      ),
    );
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
      print("bin scann: $binScan");
      print("bin scannedCode: $scannedCode");

      if (binScan == true) {
        mycontroller[0].text = scannedCode!.toString();
        checkBinAvailableApi();
        binScan = false;
      } else {
        mycontroller[1].text = scannedCode!;
        configData[0].Out_Qty_Consideration == 1
            ? tagCodeScanningCompleted()
            : setQtyFocus();
      }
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
      if (pageChanged == 1) {
        mycontroller[0].clear();
        focus[0].requestFocus();
        getBinValuesInDB();
        pageController.animateToPage(--pageChanged,
            duration: Duration(milliseconds: 250), curve: Curves.bounceIn);
        return Future.value(false);
      } else if (pageChanged == 2) {
        mycontroller[0].clear();
        focus[0].requestFocus();
        pageController.jumpToPage(
          2 - pageChanged,
        );
        return Future.value(false);
      } else if (pageChanged == 0) {
        return Future.value(true);
      }
    }
    return Future.value(true);
  }

  clearAllData() {
    mycontroller[1].clear();
    mycontroller[3].clear();
  }
}

// if (value.data != null && value.status == true) {
//   setState(() {
//     btnLoading = false;
//   });
//     if(allocQty == scanQty){
//       dbHelper.deleteOutwardAllocate(dataOutward![0].Id.toString());
//       dbHelper.deleteOutward(dataOutward![0].Id.toString());
//   }
//   configuration.showDialogBoxSuccess(
//       value.message, value.data![0].msg.toString(), context);
//   Future.delayed(Duration(milliseconds: 1000), () {
//     Navigator.pop(context);
//   });
//   Future.delayed(Duration(milliseconds: 1100), () {
//     // Navigator.of(context).pushAndRemoveUntil(
//     //     MaterialPageRoute(builder: (context) => OutWardMain()),
//     //     (route) => false);
//       Navigator.pop(context);
//   });
// } else if (value.data == null && value.status == false) {
//   setState(() {
//     btnLoading = false;
//   });
//   configuration.showDialogBox(value.message, 'Try again!!.', context);
//   focus[0].requestFocus();
// } else if (value.error != null &&
//     value.message == 'Error' &&
//     value.status == null) {
//   setState(() {
//     btnLoading = false;
//   });
//   configuration.showDialogBox(
//       value.message, value.error.toString(), context);
//   focus[0].requestFocus();
// }
