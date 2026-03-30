import 'dart:convert';

class GetBinOutStockModal {
  List<GetBinOutStockData>? data;
  String message;
  bool? status;
  String? error;
  GetBinOutStockModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory GetBinOutStockModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<GetBinOutStockData> dataList =
          list.map((data) => GetBinOutStockData.fromJson(data)).toList();
      return GetBinOutStockModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return GetBinOutStockModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory GetBinOutStockModal.error(String jsons) {
    return GetBinOutStockModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class GetBinOutStockData {
  GetBinOutStockData({
    required this.Quantity,
    required this.TagNo,
    required this.Bin,
    required this.scanneqty,
    required this.frombin,
    required this.deviceCode,
    required this.scanID,
    required this.scanTime,
    required this.toBin
  });

  int? Quantity;
  String? TagNo;
  String? Bin;

  int? scanneqty;
  String? frombin;
  String? toBin ;
  int? scanID;
  String? deviceCode;
  String? scanTime;

  factory GetBinOutStockData.fromJson(Map<String, dynamic> json) => GetBinOutStockData(
     Quantity: json['Quantity'], 
     Bin: json['Bin'],
     TagNo:json['TagNo'],
     scanneqty: 0, frombin: null,
     deviceCode: '', scanID: null, 
     scanTime: '', toBin: null );
}
