// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers, unnecessary_string_interpolations, unrelated_type_equality_checks, prefer_is_empty, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:sqflite/sqflite.dart';
import 'package:whms/Api/InwardApi/CheckBinAvailable.dart';
import 'package:whms/Api/InwardApi/InwardAuthorApi.dart';
import 'package:whms/Api/InwardApi/InwardPostApi.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/UserDetails.dart';
import 'package:whms/DB/DBHelper.dart';
import 'package:whms/DB/DBModel/InwardDBModel/BinCodeModelInward.dart';
import 'package:whms/DB/DBModel/InwardDBModel/TagCodeModel.dart';
import 'package:whms/DB/DBModel/InwardDBModel/inwardAlocate.dart';
import 'package:whms/Models/DataModel/InwardDataModel.dart';
import 'package:whms/Models/InwardModel/InwardAuthorModel.dart';
import 'package:whms/Models/InwardModel/InwardDetailsModel.dart';
import 'package:whms/Models/MobileConfigApiModel/MobileConfigModel.dart';
import 'package:whms/Pages/Inward/screens/InwardAuthoriztion.dart';
import 'package:whms/Widgets/LoadingScreen.dart';
import '../../../Api/InwardApi/InwardDetailsApi.dart';
import '../../../Constant/Screen.dart';

class DetailsInwardNew extends StatefulWidget {
  const DetailsInwardNew({Key? key}) : super(key: key);

  @override
  State<DetailsInwardNew> createState() => DetailsInwardNewState();
}

class DetailsInwardNewState extends State<DetailsInwardNew> {
  DBHelper dbHelper = DBHelper();
  static String apiId = '';
  static List<MobileConfigData> configData = [];
  Configuration configuration = Configuration();
  List<TextEditingController> mycontroller =
      List.generate(15, (i) => TextEditingController());
  PageController pageController = PageController(initialPage: 0);
  int pageChanged = 0;
  List<InwardDetailsData>? dataInward = [];
  List<InwardDetailsData>? filterData = [];
  List<InwardAuthorData> authurData = [];
  List<InwardAuthorData> filterauthurData = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    callApi();
  }

  int getAllValuesinApi = 0;
  String inwardtable = 'inward';
  String dates1 = '';
  callApi()async {
   await InwardDetailsAPi.getData(apiId).then((value) {
      if (value.data != null && value.status == true) {
        if (value.data!.length > 0) {
          //   print("Id id: ${value.data![0].Id}");
          setState(() {
            dataInward = value.data!;
            filterData = dataInward;
            savetoDB();
            CallAuthorApi(dataInward![0].Id.toString());
            //  configuration.alignDate(filterData![0].DocDate.toString());
          });
        }
      } else if (value.data == null && value.status == false) {
        // print("objectsssssssssssssssssssssss");
        setState(() {
          //9176716849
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

  void CallAuthorApi(String id)async {
  await  InwardAuthorAPi.getData(id).then((value) {
      if (value.data != null && value.status == true) {
        print("value bin: " + value.data![0].bin.toString());
        setState(() {
          getAllValuesinApi = getAllValuesinApi + 1;
          authurData = value.data!;
          filterauthurData = authurData;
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
        .isExistsAllocateInward(dataInward![0].Id.toString(), 'inwardAllocate')
        .then((value) {
      if (value! > 0) {
        dbHelper
            .deleteAllocateInward(dataInward![0].Id.toString())
            .then((value) {
          setApiVales();
        });
      } else {
        setApiVales();
      }
      // dbHelper.getInwardAllocate();
    });
  }

  setApiVales() async {
    List<InwardAllocate> valuesAllocate = [];
    for (int i = 0; i < dataInward!.length; i++) {
      // print("bin: " + dataInward![i].binNo);
      valuesAllocate.add(InwardAllocate(
        qty: dataInward![i].Qty!,
        tagCode: dataInward![i].TagCode!,
        tagID: dataInward![i].TagID!,
        lineID: dataInward![i].Id!,
        binNo: dataInward![i].binNo,
        cardCode: dataInward![i].CardCode!,
        cardName: dataInward![i].CardName!,
        docDate: dataInward![i].DocDate!,
        docNum: dataInward![i].DocNum!,
        itemCode: dataInward![i].ItemCode!,
        itemName: dataInward![i].ItemName!,
        listID: dataInward![i].ListID!,
        name: dataInward![i].Name!,
        tagSeqNo: dataInward![i].TagSeqNo.toString(),
        binOrder: dataInward![i].binOrder!,
      ));
    }

    //  print("valuesss: "+valuesAllocate.length.toString());
    await dbHelper
        .insertInwardAlocate(valuesAllocate, 'inwardAllocate')
        .then((value) async {
      //  await  dbHelper.getInwardAllocate();
      await binData();
      await getBinValuesInDB();
    });
  }

  List<Bin> bindata = [];

  Future<List<Bin>> binData() async {
    Future<List<Bin>> data =
        dbHelper.binViewInward(dataInward![0].Id.toString());
    setState(() {
      getAllValuesinApi = getAllValuesinApi + 1;
    });
    return data;
  }

  getBinValuesInDB() async {
    bindata = await dbHelper.binViewInward(dataInward![0].Id.toString());
    setState(() {
      getAllValuesinApi = getAllValuesinApi + 1;
    });
  }

  Future<List<TagCode>> tagcodeData(String id, String bin) async {
    Future<List<TagCode>> data = dbHelper.tagViewInward(id, bin);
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
        appBar: appBar(context, 'Inward', Color(0xff6FE77B)),
        body: getAllValuesinApi < 2
            //isloading == true || dataInward!.length<1
            ?
            //  dataInward!.isEmpty ||
            //         getsScannedQty.length != dataInward!.length ||
            //         isFutureLoad == true
            //   getScanedQtybool == false //getsScannedQty.length<1
            LoadingScreen()
            : PageView(
                physics: new NeverScrollableScrollPhysics(),
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    pageChanged = index;
                  });
                  print("print page: " + pageChanged.toString());
                },
                children: [
                  listInwardDetail(context, themes),
                  scanInward(context, themes),
                  //  allocationPage(context, themes),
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

  Container scanInward(BuildContext context, ThemeData themes) {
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
                child: FutureBuilder<List<TagCode>>(
                    future: tagcodeData(
                        dataInward![0].Id.toString(), mycontroller[0].text),
                    builder: (context, snap) {
                      if (snap.data == null) {
                        return LoadingScreen();
                      }
                      // if(snap.data==null){
                      //   print("allocatedQty: "+snap.data![0].allocatedQty.toString());

                      //     // for(int i1=0; i1<snap.data!.length; i1++){
                      //     //     tag.add(TagCode(
                      //     //       allocatedQty: snap.data![i1].allocatedQty,
                      //     //        ScannedQty: snap.data![i1].ScannedQty,
                      //     //         tagCode: snap.data![i1].tagCode
                      //     //         ));

                      //     //         print("tagggg: "+tag.length.toString());}
                      //     }else{
                      //        print("allocatedQty: "+snap.data!.length.toString());
                      //     }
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
                                          //  FutureBuilder<List<TagCode>>(
                                          //    future: tagcodeData(dataInward![0].Id.toString(),mycontroller[0].text),
                                          //     builder: (context,snap) {
                                          //       if(snap.data==null){
                                          //   return LoadingScreen();
                                          // }
                                          //       return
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
                                SizedBox(
                                  height: Screens.bodyheight(context) * 0.02,
                                ),
                                Infield3(themes),
                                SizedBox(
                                  height: Screens.bodyheight(context) * 0.02,
                                ),
                                configData[0].In_Qty_Consideration == 1
                                    ? SizedBox(
                                        height: 0,
                                      )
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
                                                              .In_Qty_Consideration ==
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
                                                    labelStyle: TextStyle(
                                                        color: Colors.black),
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
                                                  // configData[0].In_Qty_Consideration == 1?null:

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
                              ],
                            ),
                          ),
                          configData[0].In_Qty_Consideration == 1
                              ? SizedBox(
                                  height: 0,
                                )
                              : SizedBox(
                                  height: Screens.bodyheight(context) * 0.005,
                                ),
                          Expanded(
                              child: ListView.builder(
                                  itemCount: snap.data!.length, // tag.length,
                                  //snap
                                  //  .data!.length, //scannedData.length,
                                  itemBuilder: (c, i) {
                                    return Padding(
                                      padding: EdgeInsets.only(
                                          //     top: Screens.width(context) * 0.01,
                                          // bottom:
                                          //     Screens.width(context) * 0.01
                                          ),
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
                                                              .bodyMedium
                                                              ?.copyWith(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ), //   "${tag[i].tagCode}", //  "${scannedData[i].tagCode}",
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
                                                            style: themes
                                                                .textTheme
                                                                .bodySmall)),
                                                    Container(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        width: Screens.width(
                                                                context) *
                                                            0.58,
                                                        //     color: Colors.red,
                                                        child: Text(
                                                            "${snap.data![i].itemName}",
                                                            style: themes
                                                                .textTheme
                                                                .bodySmall)),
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
                                                              style: themes
                                                                  .textTheme
                                                                  .bodySmall)),
                                                      Container(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          width: Screens.width(
                                                                  context) *
                                                              0.4,
                                                          //    color: Colors.green,
                                                          child: Text(
                                                              "Scan.Qty: ${snap.data![i].ScannedQty}", //      "${snap.data![i].ScannedQty}", //  "$overAllScannedQty",
                                                              style: themes
                                                                  .textTheme
                                                                  .bodySmall)),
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

  checkBinAvailableApi()async {
    setState(() {
      isloading = true;
    });
  await  InwardCheckBinAPi.getData(mycontroller[0].text).then((value) {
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
          Future.delayed(Duration(milliseconds: 1000), () {
            Navigator.pop(context);
          });
        }
      } else if (value.data == null && value.status == false) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.message.toString(), context);
        Future.delayed(Duration(milliseconds: 1000), () {
          Navigator.pop(context);
        });
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
        Future.delayed(Duration(milliseconds: 1000), () {
          Navigator.pop(context);
        });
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
      Future.delayed(Duration(milliseconds: 1000), () {
        Navigator.pop(context);
        focus[0].requestFocus();
      });
    }
  }

  gotoScanPage() {
    clearAllData();
    scannedData.clear();
    clickedItem = dataInward![0].Id!;
    print("clickedItem: " + clickedItem.toString());
    setState(() {
      scannedbin = mycontroller[0].text;
      //  print("$scannedbin");
    });

    tagcodeData(dataInward![0].Id.toString(), mycontroller[0].text)
        .then((value) async {
      await gettDBInwardTagCodeData();
      // await getTotalAlocateQty();
      // await getTotalScannedQty();
      Future.delayed(Duration(milliseconds: 100), () async {
        await pageController.animateToPage(++pageChanged,
            duration: Duration(milliseconds: 250), curve: Curves.bounceIn);
      });
    });
  }

  List<InwardScan> scannedData = [];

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
              onTap: () {
                //   isTagCodeAvailable2();
                getTotalAlocateQty();
              },
              controller: mycontroller[1],
              validator: (value) {
                if (value!.isEmpty) {
                  return "Required *";
                }

                return null;
              },
              onEditingComplete: () {
                configData[0].In_Qty_Consideration == 1
                    ? tagCodeScanningCompleted()
                    : setQtyFocus();
              },
              autofocus: true,
              showCursor: configData[0].In_BatchCode_Scan == 0 ? false : true,
              readOnly: configData[0].In_BatchCode_Manual == 0 ? true : false,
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
            onTap: configData[0].In_BatchCode_Camera == 0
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

  List<TagID> idd = [];

  int scannedItemIndex = -1;
  int scannedUIindex = -1;

  tagCodeScanningCompleted() async {//check
    bool emptyField = isFieldEmpty();
    if (emptyField == false) {
      int tagid = checkTagCode();
      // print("tagid $tagid");
      if (tagid > -1) {
        checkQuantity(configData[0].In_Qty_Consideration == 1
            ? 1
            : int.parse(mycontroller[3].text));
      } else {
        mycontroller[1].clear();

        configuration.showDialogBox("Error", "wrong Bar code", context);
        Future.delayed(Duration(milliseconds: 1000), () {
          Navigator.pop(context);
          focus[1].requestFocus();
        });
      }
    } else {
      mycontroller[1].clear();
      configuration.showDialogBox("Error", "Field is empty", context);
      Future.delayed(Duration(milliseconds: 1000), () {
        Navigator.pop(context);
        focus[1].requestFocus();
      });
    }
  }
//

  List<TagCode> tag = [];
  checkQuantity(int i) {
    int sumQty = (i + int.parse(tag[scannedUIindex].ScannedQty));
    int totalQty = int.parse(tag[scannedUIindex].allocatedQty);
    // print("qty..." + totalQty.toString());
    // print("sumQty..." + sumQty.toString());

    if (totalQty >= sumQty) {
      addValuesDB();
      print(totalQty >= sumQty);
    } else {
      configuration.showDialogBox(
          "Error", 'You enter more than Quantity', context);
      mycontroller[1].clear();
      Future.delayed(Duration(milliseconds: 1000), () {
        Navigator.pop(context);
        focus[1].requestFocus();
      });
    }
  }

  addValuesDB() async {
    currentDate();
    dbHelper
        .inserInwardDetails(
            mycontroller[0].text,
            mycontroller[1].text,
            dataInward![0].Id.toString(),
            configData[0].In_Qty_Consideration == 1
                ? "1"
                : mycontroller[3].text,
            '$currentDateTime')
        .then((value) {
      setState(() {
        tagcodeData(dataInward![0].Id.toString(), mycontroller[0].text)
            .then((value) async {
          await gettDBInwardTagCodeData();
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
  Container listInwardDetail(BuildContext context, ThemeData themes) {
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

                                  ///  "atatata",///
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
                                  "${filterData![0].DocNum} - " +
                                      configuration.alignDate(filterData![0]
                                          .DocDate
                                          .toString()), //    "datatata:",//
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
                                  // dbHelper.getInwardAllocate();
                                },
                                controller: mycontroller[0],
                                focusNode: focus[0],
                                showCursor: configData[0].In_BinCode_Scan == 0
                                    ? false
                                    : true,
                                readOnly: configData[0].In_BinCode_Manual == 0
                                    ? true
                                    : false,
                                textInputAction: TextInputAction.next,
                                // readOnly: true,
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
                              onTap: configData[0].In_BinCode_Camera ==
                                      0 //chchchc
                                  ? null
                                  // (){
                                  //     FocusScopeNode focus =
                                  //         FocusScope.of(context);
                                  //     if (!focus.hasPrimaryFocus) {
                                  //       focus.unfocus();
                                  //     }
                                  //       //                         pageController.animateToPage(2+pageChanged,
                                  //       // duration: Duration(milliseconds: 150), curve: Curves.bounceInOut);
                                  //    pageController.jumpToPage(2+pageChanged);

                                  // } //null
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
                        child: FutureBuilder<List<Bin>>(
                            future: binData(),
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
                                        //             milliseconds: 200),
                                        //         child: ScaleAnimation(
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
                                                                          10)),
                                                      child: InkWell(
                                                        onLongPress: () {
                                                          print(
                                                              "bin ${snap.data![i].bin}");
                                                          print(
                                                              "id ${dataInward![0].Id}");
                                                          deleteScanedBin(
                                                              dataInward![0]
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
                                                                          10),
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
                                                                              .bodyMedium
                                                                              ?.copyWith(
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                          ),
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
                                                                                Text("Alloc.Qty: ${snap.data![i].allocatedQty}", style: themes.textTheme.bodySmall)),
                                                                        Container(
                                                                            alignment: Alignment
                                                                                .centerRight,
                                                                            width: Screens.width(context) *
                                                                                0.4,
                                                                            //   color: Colors.red,
                                                                            child:
                                                                                Text("Scan.Qty: ${snap.data![i].ScannedQty}", style: themes.textTheme.bodySmall)),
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
                                                      ),
                                                    );
                                                //   ),
                                                // ));
                                      });
                            })),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          ///  height: Screens.bodyheight(context) * 0.06,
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
                                    List<InwardScan> datapost = [];
                                    int allocQty = getTotalBinAlocateQty();
                                    int scanQty = getTotalBinScannedQty();
                                    // print("alloc: "+allocQty.toString());
                                    // print("scanqty: "+scanQty.toString());
                                    dbHelper
                                        .getAllInwardData(
                                            dataInward![0].Id.toString())
                                        .then((value) {
                                      if (value.length > 0) {
                                        for (int i = 0; i < value.length; i++) {
                                          datapost.add(InwardScan(
                                            BinCode: value[i].bincode,
                                            Qty: int.parse(value[i]
                                                .qty
                                                .toStringAsFixed(0)),
                                            lineID: value[i].lineID,
                                            tagCode: value[i].tagCode,
                                            tagID: value[i].tagID.toString(),
                                            id: value[i].id!,
                                            dateTime: value[i].dateTime,
                                            deviceCode: UserDetails.deviceID,
                                          ));
                                        }

                                        callPostSaveApi(
                                            datapost, allocQty, scanQty);
                                      }
                                      // print("allocQty: $allocQty");
                                      // print("scanQty: $scanQty");
                                      //                    Navigator.of(context).pushAndRemoveUntil(
                                      // MaterialPageRoute(builder: (context) => InwardAuthorization()),
                                      // (route) => false);
                                    });
                                  },
                            // : null,
                            child: btnLoading == false
                                ? Text('Save',
                                    style: themes.textTheme.bodySmall?.copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold))
                                : SpinKitCircle(
                                    // size: Screens.width(context) * 0.07,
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
                              onPressed: btnLoading == true
                                  ? null
                                  : () {
                                      // setState(() {
                                      //   btnLoading = true;
                                      // });
                                      FocusScopeNode focuss =
                                          FocusScope.of(context);
                                      if (!focuss.hasPrimaryFocus) {
                                        focuss.unfocus();
                                      }
                                      Navigator.pop(context);
                                    },
                              // : null,
                              child: Text('Cancel',
                                  style: themes.textTheme.bodySmall?.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold))),
                        ),
                      ],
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

  deleteScanedBin(String id, String bin) async {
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
                      onPressed: () async {
                        // dbHelper.deleteInwardScannedQty(id, bin).then((value) {
                        //   Navigator.pop(context);
                        // });

                        //  print(authurData.length);
                        int available = await checkBinandAppQty(bin);

                        print("available: " + available.toString());
                        if (available < 1) {
                          dbHelper
                              .deleteInwardScannedQty(id, bin)
                              .then((value) {
                            Navigator.pop(context);
                            setState(() {}); //
                          });
                        } else {
                          Navigator.pop(context);
                        }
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


  ///save dialog
  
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

  Future<int> checkBinandAppQty(String bin) {
    for (int i = 0; i < authurData.length; i++) {
      if (authurData[i].bin == bin && authurData[i].AppQty == "1") {
        int available = int.parse(authurData[i].AppQty!);
        print("available111: " + available.toString());
        return Future.value(1);
      }
      // else if(authurData[i].bin == "1AR01B01" && authurData[i].AppQty == "1"){
      //   int  available =int.parse(authurData[i].AppQty!) ;
      //     print("available111: "+available.toString());
      //   return Future.value(1);
      // }
      return Future.value(0);
    }
    return Future.value(0);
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
      print(totalBinAlocateQty);
    });
    return totalBinAlocateQty;
  }

  int totalBinScannedQty = 0;
  int getTotalBinScannedQty() {
    List<int> listTotal = [];
    setState(() {
      var total = bindata.map((e) => e.ScannedQty);
      print(total);
      listTotal = total.map(int.parse).toList();
      print(listTotal);
      totalBinScannedQty = listTotal.reduce((a, b) => a + b);
      print(totalBinScannedQty);
    });
    return totalBinScannedQty;
  }

  callPostSaveApi(List<InwardScan> datapost, int allocQty, int scanQty)async {
    InwardPost.meth(datapost);
    setState(() {
      btnLoading = true;
    });
   await InwardPost.getGlobalData(datapost).then((value) {
      if (value.rescode! >= 200 && value.rescode! <= 210) {
        setState(() {
          btnLoading = false;
        });

        // if (allocQty == scanQty) {
        //   dbHelper.deleteAllocateInward(dataInward![0].Id.toString());
        //   dbHelper.deleteInward(dataInward![0].Id.toString());
        // }
        configuration.showDialogBoxSuccess(
            value.message, value.data![0].msg.toString(), context);
        Future.delayed(Duration(milliseconds: 1000), () {
          Navigator.pop(context);
        });
        if (allocQty == scanQty) {
          Future.delayed(Duration(milliseconds: 1100), () {
            InwardAuthorizationState.id = apiId.toString();
            // print( InwardAuthorizationState.id);
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => InwardAuthorization()));
          });
        }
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

  gettDBInwardTagCodeData() async {
    tag = await dbHelper.tagViewInward(
        dataInward![0].Id.toString(), mycontroller[0].text);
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
      print(total);
      listTotal = total.map(int.parse).toList();
      print(listTotal);
      finalAlocatedQty = listTotal.reduce((a, b) => a + b);
      print(finalAlocatedQty);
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
//allocation page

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
                            //  SlideAnimation(
                            //   verticalOffset: 500.0,
                            //   horizontalOffset: 500,
                            // child:
                            // ScaleAnimation(
                            //     curve: Curves.linear,
                            //     child: Padding(
                            //         padding: EdgeInsets.only(
                            //             top: Screens.width(context) * 0.01,
                            //             bottom: Screens.width(context) * 0.01),
                            //         child:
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
                                        // )
                                        // ));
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
        configData[0].In_Qty_Consideration == 1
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


  //  if (value.data != null && value.status == true) {
  //       setState(() {
  //         btnLoading = false;
  //       });
  //       if (allocQty == scanQty) {
  //         dbHelper.deleteAllocateInward(dataInward![0].Id.toString());
  //         dbHelper.deleteInward(dataInward![0].Id.toString());
  //       }
  //       configuration.showDialogBoxSuccess(
  //           value.message, value.data![0].msg.toString(), context);
  //       Future.delayed(Duration(milliseconds: 1000), () {
  //         Navigator.pop(context);
  //       });
  //       Future.delayed(Duration(milliseconds: 1100), () {
  //         InwardAuthorizationState.id = apiId.toString();
  //         // print( InwardAuthorizationState.id);
  //         Navigator.push(context,
  //             MaterialPageRoute(builder: (context) => InwardAuthorization()));
  //       });
  //     } else if (value.data == null && value.status == false) {
  //       setState(() {
  //         btnLoading = false;
  //       });
  //       configuration.showDialogBox(value.message, 'Try again!!.', context);
  //       Future.delayed(Duration(milliseconds: 1000), () {
  //         Navigator.pop(context);
  //         focus[0].requestFocus();
  //       });
  //     } else if (value.error != null &&
  //         value.message == 'Error' &&
  //         value.status == null) {
  //       setState(() {
  //         btnLoading = false;
  //       });
  //       configuration.showDialogBox(
  //           value.message, value.error.toString(), context);

  //       Future.delayed(Duration(milliseconds: 1000), () {
  //         Navigator.pop(context);
  //         focus[0].requestFocus();
  //       });
  //     }