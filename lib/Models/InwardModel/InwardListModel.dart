import 'dart:convert';

class InwardListModal {
  List<InwardListData>? data;
  String message;
  bool? status;
  String? error;
  InwardListModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory InwardListModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<InwardListData> dataList =
          list.map((data) => InwardListData.fromJson(data)).toList();
      return InwardListModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return InwardListModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory InwardListModal.error(String jsons) {
    return InwardListModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class InwardListData {
  InwardListData({
    required this.Id,
    required this.CardCode,
    required this.CardName,
    required this.Cnt,
    required this.Name,
    required this.Qty,
    required this.DocDate,
    required this.DocNum,
    required this.PutAwayNo
  });

  int? Id;
  String? Name;
  String? CardCode;
  String? CardName;
  String? DocDate;
  String? DocNum;
  int? Cnt;
  int?PutAwayNo;
  double? Qty;

  factory InwardListData.fromJson(Map<String, dynamic> json) => InwardListData(
     Id: json['Id'], CardCode: json['CardCode'], CardName: json['CardName'],
     Cnt: json['Cnt'], Name: json['Name'], Qty: json['Qty'],DocDate: json['DocDate'],
      DocNum: json['DocNum'],PutAwayNo: json['PutAwayNo']);
}
