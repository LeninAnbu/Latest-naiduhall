import 'dart:convert';

class GitBinINStockModal {
  List<GitBinINStockData>? data;
  String message;
  bool? status;
  String? error;
  GitBinINStockModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory GitBinINStockModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<GitBinINStockData> dataList =
          list.map((data) => GitBinINStockData.fromJson(data)).toList();
      return GitBinINStockModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return GitBinINStockModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory GitBinINStockModal.error(String jsons) {
    return GitBinINStockModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class GitBinINStockData {
  GitBinINStockData(
      {required this.Quantity,
      required this.TagNo,
      required this.scanneqty,
      required this.frombin,
      required this.deviceCode,
      required this.scanID,
      required this.scanTime,
      required this.toBin});

  int? Quantity;
  String? TagNo;
  int? scanneqty;
  String? frombin;
  String? toBin;
  int? scanID;
  String? deviceCode;
  String? scanTime;

  factory GitBinINStockData.fromJson(Map<String, dynamic> json) =>
      GitBinINStockData(
          Quantity: json['StkQty'],
          TagNo: json['Tagcode'],
          scanneqty: 0,
          frombin: null,
          deviceCode: '',
          scanID: 0,
          scanTime: '',
          toBin: null);
}
