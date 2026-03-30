import 'dart:convert';

class StockAuditBinValiModal {
  List<StockAuditBinValiData>? data;
  String message;
  bool? status;
  String? error;
  StockAuditBinValiModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory StockAuditBinValiModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<StockAuditBinValiData> dataList =
          list.map((data) => StockAuditBinValiData.fromJson(data)).toList();
      return StockAuditBinValiModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return StockAuditBinValiModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory StockAuditBinValiModal.error(String jsons) {
    return StockAuditBinValiModal(
        data: null, message: 'Error', status: null, error: jsons);
  }

   factory StockAuditBinValiModal.nodata(String jsons) {
    return StockAuditBinValiModal(
        data: null, message: 'No data', status: null, error: jsons);
  }
}

class StockAuditBinValiData {
  StockAuditBinValiData({
    required this.Id,
    required this.LocationType_Id,
    required this.Code,
    required this.ParentLocation_Id
  });

  int? Id;
  int? LocationType_Id;
  String? Code;
  int? ParentLocation_Id;
 
  factory StockAuditBinValiData.fromJson(Map<String, dynamic> json) => StockAuditBinValiData(
     Id: json['Id'], LocationType_Id: json['LocationType_Id'], ParentLocation_Id: json['ParentLocation_Id'], 
     Code:json['Code'], );
}
