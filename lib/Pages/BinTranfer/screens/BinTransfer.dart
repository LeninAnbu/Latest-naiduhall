// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Screen.dart';


class BinTransfer extends StatefulWidget {
  const BinTransfer({Key? key}) : super(key: key);

  @override
  _BinTransferState createState() => _BinTransferState();
}

class _BinTransferState extends State<BinTransfer> {
  List<TextEditingController> mycontroller =
      List.generate(15, (i) => TextEditingController());
  bool startScan = false;
  List<FocusNode> focus = List.generate(15, (i) => FocusNode());
  String? selectedItemcode;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final themes = Theme.of(context);

    return Scaffold(
      appBar: appBar(context, 'Bin Transfer',Color(0xffE7B76F)),//
      body: SafeArea(
        child: startScan == false
            ? Padding(
                padding: EdgeInsets.only(
                    top: Screens.bodyheight(context) * 0.04,
                    bottom: Screens.bodyheight(context) * 0.02,
                    left: Screens.width(context) * 0.02,
                    right: Screens.width(context) * 0.02),
                child: Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.only(
                          top: Screens.bodyheight(context) * 0.02,
                          bottom: Screens.bodyheight(context) * 0.02,
                          left: Screens.width(context) * 0.02,
                          right: Screens.width(context) * 0.02),
                  //    color: Colors.white,
                      child: Column(
                        children: [
                          Text(
                            "Bin to Bin Transfer",
                            style: themes.textTheme.headline6,
                          ),
                          SizedBox(
                            height: Screens.bodyheight(context) * 0.02,
                          ),
                          Container(
                            width: width,
                          //  height: height * 0.055,
                            // decoration: BoxDecoration(
                            //     borderRadius: BorderRadius.circular(05),
                            //     border: Border.all(color: Colors.grey)),
                            child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    // color: Colors.deepOrange,
                                    width: Screens.width(context) * 0.75,
                                    child: TextFormField(
                                      textInputAction: TextInputAction.next,
                                      //  readOnly: true,
                                      controller: mycontroller[0],
                                      focusNode: focus[0],
                                      decoration: InputDecoration(
                                        hintText: 'Serial No',
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: width * 0.03,
                                            horizontal: width * 0.01),
                                      //  border: InputBorder.none,
                                      ),
                                      cursorColor: Colors.blue,
                                      onChanged: (v) {
                                        isClearValue(v);
                                      },
                                      onEditingComplete: () {
                                        callItemCodeApi();
                                      },
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      isSerialNo = true;
                                      openScanner(0);
                                    },
                                    child:  Container(
                                        padding: EdgeInsets.all(5),
                                        alignment: Alignment.center,
                                            decoration: BoxDecoration(
                               color: themes.primaryColor.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(15),
                              ),
                                        child: Icon(
                                          Icons.qr_code_outlined,
                                          color:
                                        //  Aaailablecnt[0].serialnumber1 == null?
                                       //   Colors.grey[400],
                                           themes.primaryColor,
                                          size: height * 0.06,
                                        ),
                                      ),
                                  )
                                ]),
                          ),
                          SizedBox(
                            height: Screens.bodyheight(context) * 0.02,
                          ),
                        
                          Container(
                            width: width,
                           
                            // decoration: BoxDecoration(
                            //     borderRadius: BorderRadius.circular(05),
                            //     border: Border.all(color: Colors.grey)),
                            child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    // color: Colors.deepOrange,
                                    width: width * 0.75,
                                    child: TextFormField(
                                      textInputAction: TextInputAction.next,
                                      // readOnly: true,
                                      controller: mycontroller[2],
                                      focusNode: focus[2],
                                      decoration: InputDecoration(
                                        hintText: 'Bin No',
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: width * 0.03,
                                            horizontal: width * 0.01),
                                        border: InputBorder.none,
                                      ),
                                      cursorColor: Colors.blue,
                                      onChanged: (v) {
                                        isClearValue(v);
                                      },
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      isBinNo = true;
                                      openScanner(2);
                                    },
                                    child:Container(
                                        padding: EdgeInsets.all(5),
                                        alignment: Alignment.center,
                                            decoration: BoxDecoration(
                               color: themes.primaryColor.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(15),
                              ),
                                        child: Icon(
                                          Icons.qr_code_outlined,
                                          color:
                                        //  Aaailablecnt[0].serialnumber1 == null?
                                          //Colors.grey[400],
                                           themes.primaryColor,
                                          size: height * 0.06,
                                        ),
                                      ),
                                  )
                                ]),
                          ),
                          SizedBox(
                            height: Screens.bodyheight(context) * 0.02,
                          ),
                            SizedBox(
                              height: Screens.bodyheight(context) * 0.08,
                              child: DropdownSearch<String>(
                              // mode: Mode.MENU,
                              // showSearchBox: true,
                              // hint: "Select one",
                              // label: "Select",
                          //  items: value.map((e) => e.itemCode.toString()).toList(),
                          //  onChanged: (v) {
                                // getIndex(v.toString()).then((valuess) {
                                //   print("indexxxx: " + valuess.toString());
                                //   print("itemcode: " + value[valuess!].itemCode);
                                //   setState(() {
                                //     selectedItemcode = value[valuess].itemCode;
                                //   });
                                // });
                           //   print(v.toString());
                           // },
                           items: value.map((e) => e.itemCode.toString()).toList(),
                           onChanged: (vs){
                                print("it: "+vs.toString());
                                selectedItemcode = vs;
                           },
                          ),
                            ),
                          SizedBox(
                            height: Screens.bodyheight(context) * 0.02,
                          ),
                          Center(
                            child: SizedBox(
                              height: height * 0.05,
                              width: width,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: themes.primaryColor,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5)),
                                ),
                                onPressed: isLoading == true
                                    ? null
                                    : mycontroller[0].text.isNotEmpty &&
                                            selectedItemcode != null &&
                                            mycontroller[2].text.isNotEmpty
                                        ? () {
                                            setState(() => isLoading = true);
                                           
                                            callPostApi();
                                          }
                                        : null,
                                child: isLoading == false
                                    ? Text('Confirm Bin Transfer',
                                        style:themes.textTheme.bodyText1
                                        )
                                    : SpinKitThreeBounce(
                                        size: width * 0.05,
                                        color: Colors.white,
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Visibility(
                    //   visible: loadingScreen,
                    //   child: LoadingScreen())
                  ],
                ),
              )
            : Stack(
                alignment: Alignment.center,
                children: [
                  buildQRView(context),
                  Positioned(bottom: 10, child: buildResult()),
                  Positioned(top: 10, child: controllButtons())
                ],
              ),
      ),
    );
  }
  bool loadingScreen = false;
  callItemCodeApi() {
    setState(() {
    loadingScreen = true;
    });
    
  }

  callPostApi() {
  
  }

  bool isLoading = false;
  bool isSerialNo = false;
  bool isBinNo = false;
  void isClearValue(var v) {
    if (mycontroller[0].text.isEmpty) {
      setState(() {
        mycontroller[0].clear();
      });
    } else if (mycontroller[1].text.isEmpty) {
      setState(() {
        mycontroller[1].clear();
      });
    } else if (mycontroller[2].text.isEmpty) {
      setState(() {
        mycontroller[2].clear();
      });
    }
  }

  void openScanner(int i) {
    focus[i].unfocus();
    selectedTextFeild = i;
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        startScan = true;
      });
    });
  }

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
      mycontroller[selectedTextFeild!].text = scannedCode!;
      if(isSerialNo == true){
        callItemCodeApi();
          isSerialNo = false;
         // focus[1].requestFocus();
      }
      // else if(isBinNo == true){
      //    print('2222');
      //      mycontroller[1].text = scannedCode!;
      //      isBinNo = false;
      // }
    });
  }
    List<Values> value = [
    Values(itemCode: "1001", itemName: "redmi mobile"),
    Values(itemCode: "1002", itemName: "redmi laptop"),
    Values(itemCode: "1003", itemName: "realme mobile"),
    Values(itemCode: "1004", itemName: "realme laptop"),
    Values(itemCode: "1005", itemName: "samsung mobile"),
  ];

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
  }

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
  hideKeyboard() {
    focus[0].requestFocus();
    Future.delayed(Duration(milliseconds: 2), () {
      SystemChannels.textInput.invokeMethod('TextInput.hide');
    });
  }

  Future<int?> getIndex(String val) {
    // for (int i = 0; i < value.length; i++) {
    //   if (value[i].itemCode == val) {
    //     return Future.value(i);
    //   }
    // }
    return Future.value(null);
  }
}


class Values{
  String itemCode;
  String itemName;

  Values({
    required this.itemCode,
    required this.itemName
  });

}

