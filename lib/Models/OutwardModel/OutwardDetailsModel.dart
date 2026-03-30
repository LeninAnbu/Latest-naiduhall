import 'dart:convert';

class OutwardDetailsModal {
  List<OutwardDetailsData>? data;
  String message;
  bool? status;
  String? error;
  OutwardDetailsModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory OutwardDetailsModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<OutwardDetailsData> dataList =
          list.map((data) => OutwardDetailsData.fromJson(data)).toList();
      return OutwardDetailsModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return OutwardDetailsModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory OutwardDetailsModal.error(String jsons) {
    return OutwardDetailsModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class OutwardDetailsData {
  OutwardDetailsData({
    required this.Id,
    required this.CardCode,
    required this.CardName,
   // required this.Cnt,
  //  required this.Name,
    required this.Qty,
    required this.DocDate,
    required this.DocNum,
    required this.ItemCode,
    required this.ItemName,
    required this.ListID,
    required this.TagCode,
    required this.TagID,
    required this.PickListNo,
    required this.binNo,
    required this.binOrder
  });

  int? Id;
  int? ListID;
  int? TagID;
 // String? Name;
  String? CardCode;
  String? CardName;
   String? ItemCode;
  String? ItemName;
  String? DocDate;
  String? DocNum;
  //int? Cnt;
  double? Qty;
  String? TagCode;
  int? PickListNo;
  String binNo;
  int? binOrder;

  factory OutwardDetailsData.fromJson(Map<String, dynamic> json) => OutwardDetailsData(
     Id: json['Id'], CardCode: json['CardCode'], CardName: json['CardName'],
    // Cnt: json['Cnt'], 
    // Name: json['Name'],
      Qty: json['Qty'],DocDate: json['DocDate'],
      DocNum: 'DocNum', ItemCode: json['ItemCode'], ItemName:json['ItemName'], ListID: json['ListId'], TagCode:json['TagCode'],
       TagID: json['TagId'], PickListNo: json['PickListNo'], binNo: json['BinNo'],binOrder: json['BinOrder']);
}
// {Id: 1, TagId: 1, ListId: 1, PickListNo: 1, DocNum: 226700000150, DocDate: 2022-03-26T00:00:00,
//  CardCode: C000145, CardName: COIMBATORE BRANCH, ItemCode: 12345, ItemName: Fuel Filter,
//   Qty: 25.0, BinNo: 1AR01B01, TagCode: 1234516, BinOrder: 0}, 
