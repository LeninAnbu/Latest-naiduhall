import 'dart:convert';

class PickSlipAuthorModal {
  List<PickSlipAuthorData>? data;
  String message;
  bool? status;
  String? error;
  int? stcode;
  PickSlipAuthorModal(
      {required this.data,
      required this.message,
      required this.status,
      required this.stcode,
      this.error});
  factory PickSlipAuthorModal.fromJson(Map<String, dynamic> jsons,int rescode) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<PickSlipAuthorData> dataList =
          list.map((data) => PickSlipAuthorData.fromJson(data)).toList();
      return PickSlipAuthorModal(
        stcode: rescode,
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return PickSlipAuthorModal(
        stcode: rescode,
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory PickSlipAuthorModal.error(String jsons,int rescode) {
    return PickSlipAuthorModal(
      stcode: rescode,
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class PickSlipAuthorData {
  PickSlipAuthorData({
    required this.InWardItemId,
    required this.bin,
    required this.Qty,
    required this.ScanId,
    required this.ScanTime,
    required this.DeviceCode,
    required this.AppQty,
    required this.AppDeviceCode,
    required this.AppScanTime,
    required this.ItemCode,
    required this.ItemName,
    required this.TagNo,
  });
  int InWardItemId;
  String bin;
  String Qty;
  int ScanId;
  String ScanTime;
  String DeviceCode;
  String? AppQty;
  String? AppDeviceCode;
  String? AppScanTime;
  String ItemCode;
  String? ItemName;
  String? TagNo;

  factory PickSlipAuthorData.fromJson(Map<String, dynamic> json) => PickSlipAuthorData(
    InWardItemId: json['InWardItemId'],bin: json['Bin'],Qty: json['Quantity'],ScanId: json['ScanId'],
    ScanTime: json['ScanTime'], DeviceCode: json['DeviceCode'], AppQty: json['AppQty']=="null" ? '':json['AppQty'],
     AppDeviceCode: json['AppDeviceCode'].toString(),
     AppScanTime: json['AppScanTime'].toString(), ItemCode: json['ItemCode'], ItemName: json['ItemName'], TagNo: json['TagNo'], 
   );
}
// {\"Id\":32,
// \"InWardItemId\":4,
// \"Bin\":\"2AR012B01\",
// \"Quantity\":\"1\",
// \"ScanId\":1,
// \"ScanTime\":\"2022-05-13 19:23:58\",
// \"DeviceCode\":\"9639eefbe8e51dd3\",
// \"AppQty\":\"null\",
// \"AppDeviceCode\":\"null\",
// \"AppScanTime\":\"null\",
// \"ItemCode\":\"WRWXXXXXXXXX40REWN\",
// \"ItemName\":\"Women-Night Wear-Nighty Woven-XX-XXXX-XXX-40/L-REG-WOVEN\",\"TagNo\":\"N4364048\"
//}