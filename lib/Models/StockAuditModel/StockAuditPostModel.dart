import 'dart:convert';

class StockInsertPosttModal {
  List<StockInsertPostData>? data;
  String message;
  bool? status;
  String? error;
  StockInsertPosttModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory StockInsertPosttModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<StockInsertPostData> dataList =
          list.map((data) => StockInsertPostData.fromJson(data)).toList();
      return StockInsertPosttModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return StockInsertPosttModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory StockInsertPosttModal.error(String jsons) {
    return StockInsertPosttModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class StockInsertPostData {
  StockInsertPostData({
    required this.msg
  });

  String? msg;

  factory StockInsertPostData.fromJson(Map<String, dynamic> json) => StockInsertPostData(
    msg: json['Msg']);
}
