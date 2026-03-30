import 'dart:convert';

class OutInListModal {
  List<OutInListData>? data;
  String message;
  bool? status;
  String? error;
  OutInListModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory OutInListModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<OutInListData> dataList =
          list.map((data) => OutInListData.fromJson(data)).toList();
      return OutInListModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return OutInListModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory OutInListModal.error(String jsons) {
    return OutInListModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class OutInListData {
  OutInListData({
    required this.Type,
    required this.CardCode,
    required this.CardName,
    required this.Cnt,
    required this.Qty,
    required this.DocDate,
    required this.DocNum,
    required this.Document_Name,
    required this.Id
  });
// {\"Type\":1,\"Id\":1,\"CardCode\":\"V10001\",\"CardName\":\"Dhanam Auto Stores\",\"DocNum\":\"221700000152\",
// \"DocDate\":\"2022-03-18T00:00:00\",\"Cnt\":1,\"Qty\":25.00000,\"PutAwayNo\":1,\"Document_Name\":\"GRPO\"}
  int? Type;
  int?Id;
  String? CardCode;
  String? CardName;
  String? DocDate;
  String? DocNum;
  int? Cnt;
  double? Qty;
  String Document_Name;

  factory OutInListData.fromJson(Map<String, dynamic> json) => OutInListData(
     Id: json['Id'], CardCode: json['CardCode'], CardName: json['CardName'],
     Cnt: json['Cnt'], Document_Name: json['Document_Name'], Qty: json['Qty'],DocDate: json['DocDate'],
      DocNum: 'DocNum', Type: json['Type'],);
}
