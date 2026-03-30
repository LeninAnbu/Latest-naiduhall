import 'dart:convert';

class StockAuditListModal {
  List<StockAuditListData>? data;
  String message;
  bool? status;
  String? error;
  StockAuditListModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory StockAuditListModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<StockAuditListData> dataList =
          list.map((data) => StockAuditListData.fromJson(data)).toList();
      return StockAuditListModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return StockAuditListModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory StockAuditListModal.error(String jsons) {
    return StockAuditListModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class StockAuditListData {
  StockAuditListData(
      {required this.Id,
      required this.Remarks,
      required this.User_id,
      required this.LocationType,
      required this.AuditNo,
      required this.Status,
      required this.AuditDate,
      required this.CreatedDate,
      required this.Location_Id});

  int? Id;
  int? AuditNo;
  String? Remarks;
  int? LocationType;
  String? AuditDate;
  String? CreatedDate;
  int? User_id;
  int? Location_Id;
  int? Status;

  factory StockAuditListData.fromJson(Map<String, dynamic> json) =>
      StockAuditListData(
          Id: json['Id'],
          AuditNo: json['AuditNo'],
          LocationType: json['LocationType'],
          AuditDate: json['AuditDate'],
          CreatedDate: json['CreatedDate'],
          User_id: json['User_id'],
          Location_Id: json['Location_Id'],
          Status: json['Status'],
          Remarks: json['Remarks']);
}
