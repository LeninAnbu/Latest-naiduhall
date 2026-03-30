import 'dart:convert';

class BinOutPostModal {
  List<BinOutPostData>? data;
  String message;
  bool? status;
  String? error;
  BinOutPostModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory BinOutPostModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<BinOutPostData> dataList =
          list.map((data) => BinOutPostData.fromJson(data)).toList();
      return BinOutPostModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return BinOutPostModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory BinOutPostModal.error(String jsons) {
    return BinOutPostModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class BinOutPostData {
  BinOutPostData({
    required this.msg
  });

  String? msg;

  factory BinOutPostData.fromJson(Map<String, dynamic> json) => BinOutPostData(
    msg: json['Msg']);
}
