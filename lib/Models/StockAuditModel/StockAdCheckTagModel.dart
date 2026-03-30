import 'dart:convert';

class StockAuditCheckTagModal {
  List<StockAuditCheckTagData>? data;
  String message;
  bool? status;
  String? error;
  StockAuditCheckTagModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory StockAuditCheckTagModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<StockAuditCheckTagData> dataList =
          list.map((data) => StockAuditCheckTagData.fromJson(data)).toList();
      return StockAuditCheckTagModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return StockAuditCheckTagModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory StockAuditCheckTagModal.error(String jsons) {
    return StockAuditCheckTagModal(
        data: null, message: 'Error', status: null, error: jsons);
  }

   factory StockAuditCheckTagModal.nodata(String jsons) {
    return StockAuditCheckTagModal(
        data: null, message: 'No data', status: null, error: jsons);
  }
}

class StockAuditCheckTagData {
  StockAuditCheckTagData({
    required this.TagCode,
  });

  String? TagCode;
 
  factory StockAuditCheckTagData.fromJson(Map<String, dynamic> json) => StockAuditCheckTagData(
     TagCode:json['TagCode'], );
}
