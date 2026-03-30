import 'dart:convert';

class InwardAuthorModal {
  List<InwardAuthorData>? data;
  String message;
  bool? status;
  String? error;
  InwardAuthorModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory InwardAuthorModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<InwardAuthorData> dataList =
          list.map((data) => InwardAuthorData.fromJson(data)).toList();
      return InwardAuthorModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return InwardAuthorModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory InwardAuthorModal.error(String jsons) {
    return InwardAuthorModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class InwardAuthorData {
  InwardAuthorData({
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

// \"AppDeviceCode\":null,\"AppScanTime\":null,\"ItemCode\":\"B2FXXXXXXXXX0MFSKK\",
// \"ItemName\":\"Boys-Regular Wear-2Pcs - Full Set-XX-XXXX-XXX-0/M/14-FS-KNITTED/KNITTED\",
// \"TagNo\":\"V0000041\""}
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

  factory InwardAuthorData.fromJson(Map<String, dynamic> json) => InwardAuthorData(
    InWardItemId: json['InWardItemId'],bin: json['Bin'],Qty: json['Quantity'],ScanId: json['ScanId'],
    ScanTime: json['ScanTime'], DeviceCode: json['DeviceCode'], AppQty: json['AppQty'] ?? '', AppDeviceCode: json['AppDeviceCode'],
     AppScanTime: json['AppScanTime'], ItemCode: json['ItemCode'], ItemName: json['ItemName'], TagNo: json['TagNo'], 
   );
}

