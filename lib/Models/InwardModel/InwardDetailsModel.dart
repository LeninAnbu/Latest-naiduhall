import 'dart:convert';

class InwardDetailsModal {
  List<InwardDetailsData>? data;
  String message;
  bool? status;
  String? error;
  InwardDetailsModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory InwardDetailsModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<InwardDetailsData> dataList =
          list.map((data) => InwardDetailsData.fromJson(data)).toList();
      return InwardDetailsModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return InwardDetailsModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory InwardDetailsModal.error(String jsons) {
    return InwardDetailsModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class InwardDetailsData {
  InwardDetailsData({
    required this.Id,
    required this.CardCode,
    required this.CardName,
    required this.Cnt,
    required this.Name,
    required this.Qty,
    required this.DocDate,
    required this.DocNum,
    required this.ItemCode,
    required this.ItemName,
    required this.ListID,
    required this.TagCode,
    required this.TagID,
    required this.TagSeqNo,
    required this.binNo,
    required this.binOrder
  });

  int? Id;
  int? ListID;
  int? TagID;
  String? Name;
  String? CardCode;
  String? CardName;
   String? ItemCode;
  String? ItemName;
  String? DocDate;
  String? DocNum;
  int? Cnt;
  double? Qty;
  String? TagCode;
  int? TagSeqNo;
  String binNo;
  int? binOrder;

  factory InwardDetailsData.fromJson(Map<String, dynamic> json) => InwardDetailsData(
     Id: json['Id'], CardCode: json['CardCode'], CardName: json['CardName'],
     Cnt: json['Cnt'], Name: json['Name'], Qty: json['Quantity'],DocDate: json['DocDate'],
      DocNum: json['DocNum'], ItemCode: json['ItemCode'], ItemName:json['ItemName'], ListID: json['ListID'], TagCode:json['TagCode'],
       TagID: json['TagID'], TagSeqNo: json['TagSeqNo'], binNo: json['BinNo'],binOrder: json['BinOrder']);
}

