import 'dart:convert';

class MobileConfigModal {
  List<MobileConfigData>? data;
  String message;
  bool? status;
  String? error;
  MobileConfigModal(
      {required this.data,
      required this.message,
      required this.status,
      this.error});
  factory MobileConfigModal.fromJson(Map<String, dynamic> jsons) {
    if (jsons["data"] != null) {
      var list = json.decode(jsons["data"]) as List;
      List<MobileConfigData> dataList =
          list.map((data) => MobileConfigData.fromJson(data)).toList();
      return MobileConfigModal(
        data: dataList,
        message: jsons["message"],
        status: jsons["status"],
      );
    } else {
      return MobileConfigModal(
        data: null,
        message: jsons["message"],
        status: jsons["status"],
      );
    }
  }

  factory MobileConfigModal.error(String jsons) {
    return MobileConfigModal(
        data: null, message: 'Error', status: null, error: jsons);
  }
}

class MobileConfigData {
  MobileConfigData({
    required this.In_BatchCode_Camera,
    required this.In_BatchCode_Manual,
    required this.In_BatchCode_Scan,
    required this.In_BinCode_Camera,
    required this.In_BinCode_Manual,
    required this.In_BinCode_Scan,
    required this.In_Field_1,
    required this.In_Field_2,
    required this.In_Field_3,
    required this.In_ItemCode_Camera,
    required this.In_ItemCode_Manual,
    required this.In_ItemCode_Scan,
    required this.In_Keep_BatchCode,
    required this.In_Keep_BinCode,
    required this.In_Keep_ItemCode,
    required this.In_Qty_Consideration,
    required this.Out_BatchCode_Camera,
    required this.Out_BatchCode_Manual,
    required this.Out_BatchCode_Scan,
    required this.Out_BinCode_Camera,
    required this.Out_BinCode_Manual,
    required this.Out_BinCode_Scan,
    required this.Out_Field_1,
    required this.Out_Field_2,
    required this.Out_Field_3,
    required this.Out_ItemCode_Camera,
    required this.Out_ItemCode_Manual,
    required this.Out_ItemCode_Scan,
    required this.Out_Keep_BatchCode,
    required this.Out_Keep_BinCode,
    required this.Out_Keep_ItemCode,
    required this.Out_Qty_Consideration,
  });

  String? In_Field_1;
  String? In_Field_2;
  String? In_Field_3;
  bool? In_Keep_ItemCode;
  bool? In_Keep_BinCode;
  bool? In_Keep_BatchCode;
  int? In_Qty_Consideration;
  int? In_ItemCode_Camera;
  int? In_ItemCode_Manual;
  int? In_ItemCode_Scan;
  int? In_BinCode_Camera;
  int? In_BinCode_Manual;
  int? In_BinCode_Scan;
  int? In_BatchCode_Camera;
  int? In_BatchCode_Manual;
  int? In_BatchCode_Scan;
  String? Out_Field_1;
  String? Out_Field_2;
  String? Out_Field_3;
  bool? Out_Keep_ItemCode;
  bool? Out_Keep_BinCode;
  bool? Out_Keep_BatchCode;
  int? Out_Qty_Consideration;
  int? Out_ItemCode_Camera;
  int? Out_ItemCode_Manual;
  int? Out_ItemCode_Scan;
  int? Out_BinCode_Camera;
  int? Out_BinCode_Manual;
  int? Out_BinCode_Scan;
  int? Out_BatchCode_Camera;
  int? Out_BatchCode_Manual;
  int? Out_BatchCode_Scan;

  factory MobileConfigData.fromJson(Map<String, dynamic> json) =>
      MobileConfigData(
          In_BatchCode_Camera: json['In_BatchCode_Camera'],
          In_BatchCode_Manual: json['In_BatchCode_Manual'],
          In_BatchCode_Scan: json['In_BatchCode_Scan'],
          In_BinCode_Camera:json['In_BinCode_Camera'],
          In_BinCode_Manual:json['In_BinCode_Manual'],
          In_BinCode_Scan: json['In_BinCode_Scan'],
          In_Field_1:json['In_Field_1'],
          In_Field_2: json['In_Field_2'],
          In_Field_3:json['In_Field_3'],
          In_ItemCode_Camera: json['In_ItemCode_Camera'],
          In_ItemCode_Manual: json['In_ItemCode_Manual'],
          In_ItemCode_Scan: json['In_ItemCode_Scan'],
          In_Keep_BatchCode: json['In_Keep_BatchCode'],
          In_Keep_BinCode: json['In_Keep_BinCode]'],
          In_Keep_ItemCode: json['In_Keep_ItemCode'],
          In_Qty_Consideration: json['In_Qty_Consideration'],
          Out_BatchCode_Camera: json['Out_BatchCode_Camera'],
          Out_BatchCode_Manual: json['Out_BatchCode_Manual'],
          Out_BatchCode_Scan: json['Out_BatchCode_Scan'],
          Out_BinCode_Camera: json['Out_BinCode_Camera'],
          Out_BinCode_Manual: json['Out_BinCode_Manual'],
          Out_BinCode_Scan: json['Out_BinCode_Scan'],
          Out_Field_1: json['Out_Field_1'],
          Out_Field_2: json['Out_Field_2'],
          Out_Field_3: json['Out_Field_3'],
          Out_ItemCode_Camera: json['Out_ItemCode_Camera'],
          Out_ItemCode_Manual: json['Out_ItemCode_Manual'],
          Out_ItemCode_Scan: json['Out_ItemCode_Scan'],
          Out_Keep_BatchCode:json['Out_Keep_BatchCode'],
          Out_Keep_BinCode: json['Out_Keep_BinCode'],
          Out_Keep_ItemCode: json['Out_Keep_ItemCode'],
          Out_Qty_Consideration: json['Out_Qty_Consideration']);
}
