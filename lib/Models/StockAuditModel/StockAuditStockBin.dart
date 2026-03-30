import 'dart:convert';

class StockAuditBinStockModal {
  List<StockAuditBinStockData>? data;
  String message;
  bool? status;
  String? error;
  StockAuditBinStockModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory StockAuditBinStockModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<StockAuditBinStockData> dataList =
          list.map((data) => StockAuditBinStockData.fromJson(data)).toList();
      return StockAuditBinStockModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return StockAuditBinStockModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory StockAuditBinStockModal.error(String jsons) {
    return StockAuditBinStockModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class StockAuditBinStockData {
  StockAuditBinStockData({
    required this.Quantity,
    required this.TagNo,
    required this.Bin,
    required this.scanneqty,
    required this.auditID,
    required this.deviceCode,
    required this.scanID,
    required this.scanTime,
  });

  int? Quantity;
  String? TagNo;
  String? Bin;
  int? scanneqty;
  int? auditID;
  int? scanID;
  String? deviceCode;
  String? scanTime;

  factory StockAuditBinStockData.fromJson(Map<String, dynamic> json) => StockAuditBinStockData(
     Quantity: json['Quantity'], 
     Bin: json['Bin'],
     TagNo:json['TagNo'],
     scanneqty: 0, auditID: null,
     deviceCode: '', scanID: null, 
     scanTime: '' );
}
