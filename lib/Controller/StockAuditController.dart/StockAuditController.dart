import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:whms/Api/StockAuditApi/StockAuditApi.dart';
import '../../Api/InwardApi/CheckBinAvailable.dart';
import '../../Constant/Config.dart';
import '../../Constant/UserDetails.dart';
import '../../DB/DBHelper.dart';
import '../../DB/DBModel/StockAudit.dart/BinStockAudit.dart';
import '../../DB/DBModel/StockAudit.dart/StockAuditDataModelDB.dart';
import '../../Models/OutwardModel/OutwardDetailsModel.dart';

class StockAuditController extends ChangeNotifier {
  StockAuditController() {
    getdataInServer();
  }
  PageController pageController = PageController(initialPage: 0);
  int pageChanged = 0;
  Configuration configuration = Configuration();
  List<TextEditingController> mycontroller =
      List.generate(15, (i) => TextEditingController());
  List<FocusNode> focus = List.generate(15, (i) => FocusNode());
  bool startScan = false;
  final qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  Barcode? barcodes;
  String? scannedCode;
  bool btnLoading = false;
  DBHelper dbHelper = DBHelper();
  //api
  List<OutwardDetailsData>? dataInward = [];
 // List<BinStockAudit> ? dataBinStockAudit =[];
  List<OutwardDetailsData> get getInwardList => dataInward!;
  //List<BinStockAudit> get getBinStockAudit => dataBinStockAudit!;
   Future<List<BinStockAudit>>? binStockAuidtFuture = null;
  Future<List<BinStockAudit>> get getbinStockAuidtFuture => binStockAuidtFuture!;


  getdataInServer() {
    StockAuditApi.getData(UserDetails.deviceID).then((value) {
      if (value.data != null && value.status == true) {
       // dataInward = value.data;
        print("object");
        saveStockAuidtDataToDB(value.data!);
      } else if (value.data == null && value.status == false) {
        // dataInward![0].CardCode = "Some thing went wrong try again..!!";
        dataInward!.add(OutwardDetailsData(
          Id: 1,
          CardCode: "Some thing went wrong try again..!!",
          CardName: "Some thing went wrong try again..!!",
          Qty: 1,
          DocDate: "Some thing went wrong try again..!!",
          DocNum: "Some thing went wrong try again..!!",
          PickListNo: 1,
          binNo: "Some thing went wrong try again..!!",
          binOrder: 1,
          ItemCode: "Some thing went wrong try again..!!",
          ItemName: "Some thing went wrong try again..!!",
          ListID: 1,
          TagCode: "Some thing went wrong try again..!!",
          TagID: 1,
        ));
        print("object11111");
        notifyListeners();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        //  dataInward![0].CardCode = "Opps Some thing went wrong..!!";
        print("object2222");
        dataInward!.add(OutwardDetailsData(
          Id: 1,
          CardCode: "Some thing went wrong try again..!!",
          CardName: "Some thing went wrong try again..!!",
          Qty: 1,
          DocDate: "Some thing went wrong try again..!!",
          DocNum: "Some thing went wrong try again..!!",
          PickListNo: 1,
          binNo: "Some thing went wrong try again..!!",
          binOrder: 1,
          ItemCode: "Some thing went wrong try again..!!",
          ItemName: "Some thing went wrong try again..!!",
          ListID: 1,
          TagCode: "Some thing went wrong try again..!!",
          TagID: 1,
        ));
        notifyListeners();
      }
    });
  }

  //local db //stockAuditAllocate

  saveStockAuidtDataToDB(List<OutwardDetailsData> data){
    dbHelper.isExistsStockAuditAllocate(data[0].Id.toString(), "stockAuditAllocate").then((value) {
         if (value! > 0) {
        dbHelper
            .deleteOutwardAllocate(data[0].Id.toString())
            .then((value) {
          setApiVales(data);
        });
      } else {
        setApiVales(data);
      }
    });
  }

   setApiVales(List<OutwardDetailsData> data) {
    List<StockAllocateData> values=[];
    for (int i = 0; i < data.length; i++) {
     // print("bin: " + dataOutward![i].binNo);
      // values.add( StockAllocateData(
      //   qty: data[i].Qty!,
      //   tagCode: data[i].TagCode!,
      //   tagID: data[i].TagID!,
      //   lineID: data[i].Id!,
      //   binNo: data[i].binNo,
      //   cardCode: data[i].CardCode!,
      //   cardName: data[i].CardName!,
      //   docDate: data[i].DocDate!,
      //   docNum: data[i].DocNum!,
      //   itemCode: data[i].ItemCode!,
      //   itemName: data[i].ItemName!,
      //   listID: data[i].ListID!,
      //   pickListNo: data[i].PickListNo.toString(),
      //   binOrder: data[i].binOrder!,
      // ));
    }
      dbHelper.insertStockAlocate(values, 'outwardAllocate').then((value) async{
       // print("inserted!!");
        notifyListeners();

      //  setState(() {
     //  await   dbHelper.getOutwardAllocate();
      //  await   binOutwardData();
      //  await   getBinValuesInDB();
       // });
        binStockAuditDataDB( data);
      });
  }

//  binStockAuditDataGet(List<OutwardDetailsData> datas) async {
//   // dataBinStockAudit =
//      await   dbHelper.binViewStockAudit(datas[0].Id.toString());
//      dataInward = datas;
//     notifyListeners();
//   }

    Future<List<BinStockAudit>> binStockAuditDataDB(List<OutwardDetailsData> datas) async {
    binStockAuidtFuture =
        dbHelper.binViewStockAudit(datas[0].Id.toString());
    // setState(() {
    //   isFutureLoad = false;
    // });
     dataInward = datas;
     notifyListeners();
    return binStockAuidtFuture!;
  }

  //scan bin

  //  afterBinScann() {
  //   int bindata = checkBinAvailableORNot();
  //   print("bindata bindata $bindata");
  //   if (bindata >= -1) {
  //     gotoScanPage();
  //   } else if (bindata < -1) {
  //     configuration.showDialogBox("Error", 'You scanned wrong bin', context);
  //   }
  // }

   checkBinAvailableApi() {
    // setState(() {
    //   isloading = true;
    // });
    InwardCheckBinAPi.getData(mycontroller[0].text).then((value) {
      //change
      if (value.data != null && value.status == true) {
        print("status status id: ${value.data![0].status}");
        // setState(() {
        //   isloading = false;
        // });
        if (value.data![0].status == 0) {
          print("status status id: ${value.data![0].status}");
        //  afterBinScann();
        } else if (value.data![0].status == 1) {
         // configuration.showDialogBox('Error', "Bin is Locked!!..", context);
        }
      } else if (value.data == null && value.status == false) {
        // setState(() {
        //   isloading = false;
        // });
        // configuration.showDialogBox(
        //     value.message, value.message.toString(), context);
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        // setState(() {
        //   isloading = false;
        // });
        // configuration.showDialogBox(
        //     value.message, value.error.toString(), context);
      }
    });
  }

   int binDataIndex = -1;
  // int checkBinAvailableORNot() {
  //   print("prinnnnn: " + mycontroller[0].text);
  //   for (int i = 0; i < bindata.length; i++) {
  //     print("bindata[i].bin: ${bindata[i].bin.toString()}");
  //     if (mycontroller[0].text == bindata[i].bin) {
  //       binDataIndex = i;
  //       print("index $i");
  //       print("binDataIndex: " + binDataIndex.toString());
  //       return binDataIndex;
  //     } else if (" " == bindata[i].bin.toString()) {
  //       if (mycontroller[0].text.isNotEmpty) {
  //         print("index aaaaaaa");
  //         return -1;
  //       }
  //     }
  //   }
  //   return -2;
  // }

  chagePage(int ind) {
    print("pagee: " + ind.toString());
    pageChanged = ind;
    notifyListeners();
  }

  gotoNextPage() {
    pageController.jumpToPage(++pageChanged);
    notifyListeners();
  }

  qrScanning(BuildContext context) {
    print("hello");
    FocusScopeNode focus = FocusScope.of(context);
    if (!focus.hasPrimaryFocus) {
      focus.unfocus();
      notifyListeners();
    }
    notifyListeners();
    Future.delayed(Duration(seconds: 1), () {
      startScan = true;
      notifyListeners();
    });
  }

  //save clicked
  btnSaveOnClicked(BuildContext context) {
    btnLoading = true;
    print("object");
    notifyListeners();
    FocusScopeNode focuss = FocusScope.of(context);
    if (!focuss.hasPrimaryFocus) {
      focuss.unfocus();
      notifyListeners();
    }
    Future.delayed(Duration(seconds: 2), () {
      btnLoading = false;
      notifyListeners();
    });
  }
  //for scan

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

  // int? selectedTextFeild;
  void onQRViewCreated(QRViewController controller) {
    // setState(() => this.controller = controller);
    this.controller = controller;
    controller.scannedDataStream.listen((barcode) {
      this.barcodes = barcode;
      scannedCode = barcode.code;
      controller.stopCamera();
      // setState(() => startScan = false);
      startScan = false;
    });
    notifyListeners();
  }

  Widget buildResult() {
// notifyListeners();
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
                  notifyListeners();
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
                  // setState(() {
                  startScan = false;
                  //   //  hideKeyboard();
                  // });
                  notifyListeners();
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
      // print("pageno: "+pageChanged.toString());
      // print("pageno: "+pageChanged.toString());
      // dataInward!.clear();
      if (pageChanged == 1) {
        pageController.animateToPage(--pageChanged,
            duration: Duration(milliseconds: 250), curve: Curves.bounceIn);
        //  print("pageno: "+pageChanged.toString());
        // dataInward!.clear();
        return Future.value(false);
      } else if (pageChanged == 2) {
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
}
