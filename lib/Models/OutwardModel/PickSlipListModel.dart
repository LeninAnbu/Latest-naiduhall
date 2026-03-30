import 'dart:convert';

class PickSlipListModal {
List<PickSlipListData>? data;
  String message;
  bool? status;
  String? error;
  int? stcode;
  PickSlipListModal(
      {required this.data,
      required this.message,
      required this.status,
      required this.stcode,
      this.error});
  factory PickSlipListModal.fromJson(Map<String, dynamic> jsons,int rescode) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<PickSlipListData> dataList =
          list.map((data) => PickSlipListData.fromJson(data)).toList();
      return PickSlipListModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
        stcode: rescode
      );
    } else {
      return PickSlipListModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
        stcode: rescode
      );
    }
  }

  factory PickSlipListModal.error(String jsons,int rescode) {
    return PickSlipListModal(
      stcode: rescode,
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class PickSlipListData {
  PickSlipListData({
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

  factory PickSlipListData.fromJson(Map<String, dynamic> json) => PickSlipListData(
     Id: json['Id'], CardCode: json['CardCode'], CardName: json['CardName'],
     Cnt: json['Cnt'], Name: json['Name'], Qty: json['Qty'],DocDate: json['DocDate'],
      DocNum: json['DocNum'], PickListNo: json['PickListNo']);
}
