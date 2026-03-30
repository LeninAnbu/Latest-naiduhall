import 'dart:convert';

class InwardPosttModal {
  List<InwardPostData>? data;
  String message;
  bool? status;
  String? error;
  int? rescode;
  InwardPosttModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error,
      required this.rescode
      });
  factory InwardPosttModal.fromJson(Map<String, dynamic> jsons,int rescode) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<InwardPostData> dataList =
          list.map((data) => InwardPostData.fromJson(data)).toList();
      return InwardPosttModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
        rescode: rescode
      );
    } else {
      return InwardPosttModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
        rescode: rescode
      );
    }
  }

  factory InwardPosttModal.error(String jsons,int rescode) {
    return InwardPosttModal(
        data: null, message: 'Error', status: null, error: jsons,rescode: rescode);
  }
}

class InwardPostData {
  InwardPostData({
    required this.msg
  });

  String? msg;

  factory InwardPostData.fromJson(Map<String, dynamic> json) => InwardPostData(msg: json['Msg']);
}
