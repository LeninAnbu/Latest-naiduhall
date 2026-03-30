import 'dart:convert';

class OutwardListModal {
  List<OutwardListData>? data;
  String message;
  bool? status;
  String? error;
  int? stcode;
  OutwardListModal(
      {required this.data,
      required this.message,
      required this.status,
      required this.stcode,
      this.error});
  factory OutwardListModal.fromJson(Map<String, dynamic> jsons,int rescode) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<OutwardListData> dataList =
          list.map((data) => OutwardListData.fromJson(data)).toList();
      return OutwardListModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
        stcode: rescode
      );
    } else {
      return OutwardListModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
        stcode: rescode
      );
    }
  }

  factory OutwardListModal.error(String jsons,int rescode) {
    return OutwardListModal(
      stcode: rescode,
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class OutwardListData {
  OutwardListData({
    required this.Id,
    required this.CardCode,
    required this.CardName,
    required this.Cnt,
    required this.Name,
    required this.Qty,
    required this.DocDate,
    required this.DocNum,
    required this.PickListNo
  });

  int? Id;
  String? Name;
  String? CardCode;
  String? CardName;
  String? DocDate;
  String? DocNum;
  int? Cnt;
  int? PickListNo;
  double? Qty;

  factory OutwardListData.fromJson(Map<String, dynamic> json) => OutwardListData(
     Id: json['Id'], CardCode: json['CardCode'], CardName: json['CardName'],
     Cnt: json['Cnt'], Name: json['Name'], Qty: json['Qty'],DocDate: json['DocDate'],
      DocNum: json['DocNum'], PickListNo: json['PickListNo']);
}
