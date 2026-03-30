import 'dart:convert';


class CheckUserModal{
  List<CheckUserData>? data ;
  String message;
  bool? status;
  String? error;
  CheckUserModal({
    required this.data,
    required this.message,
     required this.status,
     this.error
  });
   factory CheckUserModal.fromJson(Map<String, dynamic> jsons) {
     if(jsons["data"] != null){
         var list = json.decode(jsons["data"]) as List; 
   List<CheckUserData> dataList = list.map((data) => CheckUserData.fromJson(data)).toList();  
    return CheckUserModal(
      data: dataList,
      message: jsons["message"],
      status: jsons["status"],
    );
     }else{
       return CheckUserModal(
      data: null,
      message: jsons["message"],
      status: jsons["status"],
    );
     }
  
     }

      factory CheckUserModal.error(String jsons) {
    
       return CheckUserModal(
      data: null,
      message: 'Error',
      status: null,
      error: jsons
    );
    
     }
}

class CheckUserData {
    CheckUserData({
        this.Code,
        required this.Id,
        required this.APIKey,
        required this.FirstName,
        required this.FromTS,
        required this.LastName,
        required this.MiddleName,
        required this.ToTS,
        required this.deviceID,
        required this.email,
        required this.isActive,
        required this.lastOTP,
        required this.otpValidation,
        required this.password,
        required this.phNo,
        required this.whatsapp,
        required this.whs_id
    });

    String? Code;
    int? Id;
    String? FirstName;
    String? LastName;
    String? MiddleName;
    int? whs_id;
    String? phNo;
    String? whatsapp;
    String? email;
    String? deviceID;
    String? password;
    String? lastOTP;
    String? otpValidation;
    bool? isActive;
    String? FromTS;
    String? ToTS;
    String? APIKey;



    factory CheckUserData.fromJson(Map<String, dynamic> json) => CheckUserData(
      Id: json['Id'], APIKey: json['APIKey'], FirstName: json['FirstName'], 
      FromTS: json['FromTS'], LastName: json['LastName'], MiddleName: json['MiddleName'],
      ToTS: json['ToTS'], deviceID: json['DeviceCode'], email: json['Email'], 
      isActive: json['IsActive'],
      lastOTP: json['LastOTP'], otpValidation: json['OTPValidUpto'],
      password: json['Password'], phNo: json['Phone'], whatsapp: json['WhatsApp'],
      whs_id: json['WHS_Id']);
    Map<String, dynamic> toJson() => {
        "Code": Code,
      
    };
}

