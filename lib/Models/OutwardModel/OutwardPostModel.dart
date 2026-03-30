import 'dart:convert';

class OutwardPosttModal {
  List<OutwardPostData>? data;
  String message;
  bool? status;
  String? error;
  int?rescode;
  OutwardPosttModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error,
      required this.rescode
      });
  factory OutwardPosttModal.fromJson(Map<String, dynamic> jsons,int rescode) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<OutwardPostData> dataList =
          list.map((data) => OutwardPostData.fromJson(data)).toList();
      return OutwardPosttModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
        rescode: rescode
      );
    } else {
      return OutwardPosttModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
        rescode: rescode
      );
    }
  }

  factory OutwardPosttModal.error(String jsons,int rescode) {
    return OutwardPosttModal(
        data: null, message: 'Error', status: null, error: jsons,rescode: rescode);
  }
}

class OutwardPostData {
  OutwardPostData({
    required this.msg
  });

  String? msg;

  factory OutwardPostData.fromJson(Map<String, dynamic> json) => OutwardPostData(msg: json['Msg']);
}
