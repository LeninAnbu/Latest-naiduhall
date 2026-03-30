import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whms/Api/StockAuditApi/StockAuditInsertPostApi.dart';
import 'package:whms/Widgets/LoadingScreen.dart';
import '../../../Api/StockAuditApi/StockAuditBinValidateApi.dart';
import '../../../Api/StockAuditApi/StockAuditTagcode.dart';
import '../../../Api/StockAuditApi/StockAuidtBinStcok.dart';
import '../../../Constant/Appbar.dart';
import '../../../Constant/Config.dart';
import '../../../Constant/Screen.dart';
import '../../../DB/DBModel/StockAudit.dart/BinStockAudit.dart';
import '../../../Models/StockAuditModel/StockAdCheckTagModel.dart';
import '../../../Models/StockAuditModel/StockAdModelBinVali.dart';
import '../../../Models/StockAuditModel/StockAuditStockBin.dart';

class StockAuditBinValidate extends StatefulWidget {
  StockAuditBinValidate({Key? key}) : super(key: key);
  @override
  State<StockAuditBinValidate> createState() => StockAuditBinValidateState();
}

class StockAuditBinValidateState extends State<StockAuditBinValidate> {
  static String auditID = '';
  static String scannedBincode = '';

  Configuration configuration = Configuration();
  PageController pageController = PageController(initialPage: 0);
  int pageChanged = 0;
  List<TextEditingController> mycontroller =
      List.generate(15, (i) => TextEditingController());
  List<FocusNode> focus = List.generate(15, (i) => FocusNode());
  List<StockAuditBinValiData> binvalidateData = [];
  List<StockAuditBinValiData> filterbinvalidateData = [];
  List<StockAuditCheckTagData> TagCodedata=[];
  bool barcodeLoadingStart = false;
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    focus[0].requestFocus();
    callTagApi();
  }

  callTagApi(){
      StockAuditCheckTagcodeApi.getData().then((value){
        if (value.data != null && value.status == true) {
        if (value.data!.length > 0) {
          setState(() {
            tagcodeApi = true;
            TagCodedata = value.data!;
            barcodeLoadingStart = true;
          });
        }
      } else if (value.data == null && value.status == false) {
        setState(() {
          tagcodeApi = true;
        });
        configuration.showDialogBox(
            "wrong Bin Scanned..!!", value.message.toString(), context);
        ifErrorGoBack();
        mycontroller[0].clear();
        focus[0].requestFocus();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          tagcodeApi = true;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
        ifErrorGoBack();
        mycontroller[0].clear();
        focus[0].requestFocus();
      }
      });
  }

  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    return WillPopScope(
      onWillPop: onbackpress,
      child: Scaffold(
          appBar: appBar(context, 'Stock audit', Color(0xff6FA6E7)),
          body: SafeArea(
            child: PageView(
              physics: new NeverScrollableScrollPhysics(),
              controller: pageController,
              onPageChanged: (index) {
                setState(() {
                  pageChanged = index;
                });
              },
              children: [
                BinScanPage(context, themes),
                barcodeLoadingStart == false
                    ? barcodeScanningWidgets(context, themes)
                    : LoadingScreen()
              ],
            ),
          )),
    );
  }
bool tagcodeApi = false;
  Container BinScanPage(BuildContext context, ThemeData themes) {
    return tagcodeApi == true?
    Container(
      padding: EdgeInsets.only(
          left: Screens.width(context) * 0.02,
          right: Screens.width(context) * 0.02,
          top: Screens.width(context) * 0.02,
          bottom: Screens.width(context) * 0.02),
      width: Screens.width(context),
      height: Screens.bodyheight(context),
      child: Column(
        children: [
          configuration.space1(context),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Container(
              alignment: Alignment.center,
              width: Screens.width(context) * 0.8,
              child: TextFormField(
                controller: mycontroller[0],
                focusNode: focus[0],
                textInputAction: TextInputAction.next,
                onEditingComplete: () async {
                  checkBinIsValidateOrnot();
                },
                showCursor: true,
                autofocus: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[200],
                  labelText: "Scan Bin",
                  labelStyle: TextStyle(color: Colors.black),
                  contentPadding: EdgeInsets.symmetric(
                      vertical: Screens.width(context) * 0.03,
                      horizontal: Screens.width(context) * 0.01),
                ),
                cursorColor: Colors.blue,
              ),
            ),
            InkWell(
              // onTap:() {
              //         // binScan = true;
              //         print("hello");
              //         // focus.unfocus();
              //         FocusScopeNode focus =
              //             FocusScope.of(context);
              //         if (!focus.hasPrimaryFocus) {
              //           focus.unfocus();
              //         }
              //         // Future.delayed(Duration(seconds: 1), () {
              //         //   setState(() {
              //         //     startScan = true;
              //         //   });
              //         // });
              //       },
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
        ],
      ),
    ):Container(child: Center(child: CircularProgressIndicator(),));
  }

  bool isloading = true;
  checkBinIsValidateOrnot() {
    StockAuditBinValidateAPi.getData(auditID, mycontroller[0].text)
        .then((value) {
      if (value.data != null && value.status == true) {
        if (value.data!.length > 0) {
          print("value id: " + value.data![0].Id.toString());
          setState(() {
            isloading = false;
            binvalidateData = value.data!;
            filterbinvalidateData = binvalidateData;
            barcodeLoadingStart = true;
          });
          pageController.animateToPage(++pageChanged,
              duration: Duration(milliseconds: 250), curve: Curves.bounceIn);
          callBinStockApi();
          
        }
        // else{
        //   configuration.showDialogBox(
        //     "Error", "Try again", context);
        //    ifErrorGoBack();
        // }
      } else if (value.data == null && value.status == false) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            "wrong Bin Scanned..!!", value.message.toString(), context);
        ifErrorGoBack();
        mycontroller[0].clear();
        focus[0].requestFocus();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
        ifErrorGoBack();
        mycontroller[0].clear();
        focus[0].requestFocus();
      }
    });
  }

  ifErrorGoBack() {
    Future.delayed(Duration(milliseconds: 1500), () {
      Navigator.pop(context);
    });
    // Future.delayed(Duration(milliseconds: 1600), () {
    //   Navigator.pop(context);
    // });
  }

  ifErrorInPage2GoBack() {
    Future.delayed(Duration(milliseconds: 1500), () {
      Navigator.pop(context);
      mycontroller[1].clear();
      focus[1].requestFocus();
    });
    // Future.delayed(Duration(milliseconds: 1600), () {
    //   Navigator.pop(context);
    //   onbackpress();
    // });
  }

  cancelFoucs() {
    FocusScopeNode focus = FocusScope.of(context);
    if (!focus.hasPrimaryFocus) {
      focus.unfocus();
    }
  }

// for barcode methods
  Container barcodeScanningWidgets(BuildContext context, ThemeData themes) {
    return Container(
      padding: EdgeInsets.only(
          left: Screens.width(context) * 0.02,
          right: Screens.width(context) * 0.02,
          top: Screens.width(context) * 0.02,
          bottom: Screens.width(context) * 0.02),
      width: Screens.width(context),
      height: Screens.bodyheight(context),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Container(
              alignment: Alignment.center,
              // color: Colors.deepOrange,
              width: Screens.width(context) * 0.75,
              child: TextFormField(
                  controller: mycontroller[1],
                  onEditingComplete: () {
                    barcodeScaning();
                  },
                  autofocus: true,
                  // showCursor: configData[0].Out_BatchCode_Scan == 0 ? false : true,
                  // readOnly: configData[0].Out_BatchCode_Manual == 0 ? true : false,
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
                // onTap: configData[0].Out_BatchCode_Camera == 0
                //     ? null
                //     : () {
                //         FocusScopeNode focus = FocusScope.of(context);
                //         if (!focus.hasPrimaryFocus) {
                //           focus.unfocus();
                //         }
                //         Future.delayed(Duration(seconds: 1), () {
                //           setState(() {
                //             //startScan = true;
                //           });
                //         });
                //       },
                child: Icon(
                  Icons.qr_code_outlined,
                  color: themes.primaryColor,
                  size: Screens.bodyheight(context) * 0.05,
                ),
              ),
            ),
            // )
          ]),
          Expanded(
            child: ListView.builder(
              itemCount: binStockdata.length,
              itemBuilder: (BuildContext context, int i) {
                return Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  child: InkWell(
                    onLongPress: (){
                         deleteScanedBin(i);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: themes.primaryColor)),
                      width: Screens.width(context),
                      padding: EdgeInsets.only(
                        top: Screens.bodyheight(context) * 0.01,
                        bottom: Screens.bodyheight(context) * 0.01,
                        left: Screens.width(context) * 0.02,
                        right: Screens.width(context) * 0.02,
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                  width: Screens.width(context) * 0.4,
                                  // color: Colors.red,
                                  child: Text(
                                    "Bincode: ${binStockdata[i].Bin}",
                                    style: themes.textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: Screens.width(context) *
                                            0.04), //   "${tag[i].tagCode}", //  "${scannedData[i].tagCode}",
                                  )),
                            ],
                          ),
                          SizedBox(
                            height: Screens.bodyheight(context) * 0.01,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                  width: Screens.width(context) * 0.4,
                                  // color: Colors.red,
                                  child: SelectableText(
                                    "BarCode: ${binStockdata[i].TagNo}",
                                    style: themes.textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: Screens.width(context) *
                                            0.04), //   "${tag[i].tagCode}", //  "${scannedData[i].tagCode}",
                                  )),
                            ],
                          ),
                          SizedBox(
                            height: Screens.bodyheight(context) * 0.01,
                          ),
                          Container(
                            width: Screens.width(context) * 0.89,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                    width: Screens.width(context) * 0.4,
                                    //  color: Colors.red,
                                    child: Text(
                                      "Alloc.Qty: ${binStockdata[i].Quantity}", //     "${snap.data![i].allocatedQty}", // "${totalQty!.toStringAsFixed(0)}",
                                    )),
                                Container(
                                    alignment: Alignment.centerRight,
                                    width: Screens.width(context) * 0.4,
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
                  : () {
                      setState(() {
                        btnLoading = true;
                      });
                      FocusScopeNode focuss = FocusScope.of(context);
                      if (!focuss.hasPrimaryFocus) {
                        focuss.unfocus();
                      }
                      allInsertApis();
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
    );
  }

    deleteScanedBin(int id) async {
    showDialog<dynamic>(
      context: context,
      builder: (context) {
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
                     deleteBinScanStock(id);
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
  deleteBinScanStock(int id){
       setState((){
          binStockdata.removeAt(id);
       });   
       Navigator.pop(context)  ;
  }

  bool btnLoading = false;
  List<StockAuditBinStockData> binStockdata = [];
  // List<StockAuditBinStockData> filterbinStockdata = [];

  List<BinStockAudit> binstcokInsert = [];
  Future<SharedPreferences> pref = SharedPreferences.getInstance();
  allInsertApis() async {
    final SharedPreferences getPref = await pref;
    String data = getPref.getString('deviceID')!;

    for (int i = 0; i < binStockdata.length; i++) {
      binstcokInsert.add(BinStockAudit(
          qty: binStockdata[i].scanneqty == null
              ? 0
              : binStockdata[i].scanneqty!,
          scanID: 0,
          auditID: binStockdata[i].auditID == null
              ? int.parse(auditID)
              : binStockdata[i].auditID!,
          barcode: binStockdata[i].TagNo!,
          bincode: binStockdata[i].Bin!,
          deviceCode: binStockdata[i].deviceCode == null
              ? data
              : binStockdata[i].deviceCode!,
          scantime: binStockdata[i].scanTime == null
              ? ''
              : binStockdata[i].scanTime!));
    }
    print(binstcokInsert);
    if (binstcokInsert.length > 0) {
      StockAuditInsertPost.getGlobalData(binstcokInsert).then((value) {
        if (value.data != null && value.status == true) {
          setState(() {
            btnLoading = false;
          });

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
        } else if (value.data == null && value.status == false) {
          setState(() {
            btnLoading = false;
          });
          configuration.showDialogBox(value.message, 'Try again!!.', context);
          focus[0].requestFocus();
        } else if (value.error != null &&
            value.message == 'Error' &&
            value.status == null) {
          setState(() {
            btnLoading = false;
          });
          configuration.showDialogBox(
              value.message, value.error.toString(), context);
          focus[0].requestFocus();
        }
      });
    }
  }

  callBinStockApi() {
    StockAuditStockAPi.getData(mycontroller[0].text).then((value) {
      if (value.data != null && value.status == true) {
        if (value.data!.length > 0) {
          setState(() {
            binStockdata = value.data!;
            // filterbinStockdata = binStockdata;
            barcodeLoadingStart = false;
          });
          scannedBincode  = mycontroller[0].text;
          // print(scannedBincode);
          mycontroller[1].clear();
          focus[1].requestFocus();
        }
      } else if (value.data == null && value.status == false) {
        setState(() {
          barcodeLoadingStart = false;
        });
        // configuration.showDialogBox(
        //     "Try again...!!", value.message.toString(), context);
         mycontroller[1].clear();
          focus[1].requestFocus();
        //ifErrorInPage2GoBack();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          barcodeLoadingStart = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
        ifErrorInPage2GoBack();
      }
    });
  }

//functions for barcode Scanning
  String? currentDateTime;
  currentDate() {
    DateTime now = DateTime.now();
    setState(() {
      currentDateTime =
          "${now.year.toString()}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
      print("date: " + currentDateTime.toString());
    });
  }

  barcodeScaning() {
    bool emptyField = isFieldEmpty();
    if (emptyField == false) {
    int tagcodeavail =  checkTagCodeISAvailable();
      int tagid = checkTagCode();
      if(tagcodeavail > -1){
           if (tagid > -1) {
        updateScannedQty(tagid);
        print("tagid $tagid");
      } else {
        addScannedBarCode();
      }
      }else{
      mycontroller[1].clear();
      focus[1].requestFocus();
      configuration.showDialogBox("Barcode...!!", "Wrong barcode scanned...!!!", context);
      }
    } else {
      mycontroller[1].clear();
      focus[1].requestFocus();
      configuration.showDialogBox("Error", "Field is empty", context);
    }
  }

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

  addScannedBarCode() async {
    currentDate();
    final SharedPreferences getPref = await pref;
    String data = getPref.getString('deviceID')!;
    //if(binStockdata.length>0){
      print("11111");
       setState(() {
      binStockdata.add(StockAuditBinStockData(
          Quantity: 0,
          TagNo: mycontroller[1].text,
          Bin: binStockdata[0].Bin,
          scanneqty: 1,
          auditID: int.parse(auditID),
          deviceCode: data,
          scanID: 0,
          scanTime: currentDateTime));
          // filterbinStockdata = binStockdata;
          mycontroller[1].clear();
          focus[1].requestFocus();
    });
    // }else{
    //    print("2222");
    //   setState(() {
    //   binStockdata.add(StockAuditBinStockData(
    //       Quantity: 0,
    //       TagNo: mycontroller[1].text,
    //       Bin: scannedBincode,
    //       scanneqty: 1,
    //       auditID: int.parse(auditID),
    //       deviceCode: data,
    //       scanID: 0,
    //       scanTime: currentDateTime));
    //        });
    //        filterbinStockdata = binStockdata;
    //  mycontroller[1].clear();
    // focus[1].requestFocus();
    // }
  }

  updateScannedQty(int i) async {
    currentDate();
    final SharedPreferences getPref = await pref;
    String data = getPref.getString('deviceID')!;
    setState(() {
      binStockdata[i].scanneqty = (binStockdata[i].scanneqty! + 1);
      binStockdata[i].auditID = int.parse(auditID);
      binStockdata[i].deviceCode = data;
      binStockdata[i].scanID = 0;
      binStockdata[i].scanTime = currentDateTime;
      // filterbinStockdata = binStockdata;
    });
    mycontroller[1].clear();
    focus[1].requestFocus();
  }

  int tagCodeAvail = -1;
 int checkTagCodeISAvailable(){
     for (int i = 0; i < TagCodedata.length; i++) {
      if (mycontroller[1].text == TagCodedata[i].TagCode) {
         tagCodeAvail = i;
        print("scannedUIindex: " + tagCodeAvail.toString());
        return tagCodeAvail;
      }
    }
     scannedUIindex = -1;
    return -1;
  }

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
      }
      // else if (pageChanged == 2) {
      //   mycontroller[0].clear();
      //   focus[0].requestFocus();
      //   pageController.jumpToPage(2-pageChanged,
      //       );
      //   return Future.value(false);
      // }
      else if (pageChanged == 0) {
        print("oooo" + pageChanged.toString());
        mycontroller[0].clear();
        return Future.value(true);
      }
    }
    return Future.value(false);
  }


   //   addScannedBarCode() async {
  //   currentDate();
  //   final SharedPreferences getPref = await pref;
  //   String data = getPref.getString('deviceID')!;
  //   if(binStockdata.length>0){
  //     print("11111");
  //      setState(() {
  //     binStockdata.add(StockAuditBinStockData(
  //         Quantity: 0,
  //         TagNo: mycontroller[1].text,
  //         Bin: binStockdata[0].Bin,
  //         scanneqty: 1,
  //         auditID: int.parse(auditID),
  //         deviceCode: data,
  //         scanID: 0,
  //         scanTime: currentDateTime));
  //         filterbinStockdata = binStockdata;
  //         mycontroller[1].clear();
  //   focus[1].requestFocus();
  //   });
  //   }else{
  //      print("2222");
  //     setState(() {
  //     binStockdata.add(StockAuditBinStockData(
  //         Quantity: 0,
  //         TagNo: mycontroller[1].text,
  //         Bin: scannedBincode,
  //         scanneqty: 1,
  //         auditID: int.parse(auditID),
  //         deviceCode: data,
  //         scanID: 0,
  //         scanTime: currentDateTime));
  //          });
  //          filterbinStockdata = binStockdata;
  //    mycontroller[1].clear();
  //   focus[1].requestFocus();
  //   }
  // }
}
