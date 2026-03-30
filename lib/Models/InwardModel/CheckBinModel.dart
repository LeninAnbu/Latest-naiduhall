import 'dart:convert';

class CheckBinModal {
  List<CheckBinData>? data;
  String message;
  bool? status;
  String? error;
  CheckBinModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory CheckBinModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<CheckBinData> dataList =
          list.map((data) => CheckBinData.fromJson(data)).toList();
      return CheckBinModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return CheckBinModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory CheckBinModal.error(String jsons) {
    return CheckBinModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class CheckBinData {
  CheckBinData({
  
    required this.status
  });


  int status;

  factory CheckBinData.fromJson(Map<String, dynamic> json) => CheckBinData(
     status: json['Status'], );
}

