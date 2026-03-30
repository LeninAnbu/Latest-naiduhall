import 'dart:convert';


class GetVersionModal{
  List<GetVersionData>? data ;
  String message;
  bool? status;
  String? error;
  GetVersionModal({
    required this.data,
    required this.message,
     required this.status,
     this.error
  });
   factory GetVersionModal.fromJson(Map<String, dynamic> jsons) {
     if(jsons["data"] != null){
         var list = json.decode(jsons["data"]) as List; 
   List<GetVersionData> dataList = list.map((data) => GetVersionData.fromJson(data)).toList();  
    return GetVersionModal(
      data: dataList,
      message: jsons["message"],
      status: jsons["status"],
    );
     }else{
       return GetVersionModal(
      data: null,
      message: jsons["message"],
      status: jsons["status"],
    );
     }
  
     }

      factory GetVersionModal.error(String jsons) {
    
       return GetVersionModal(
      data: null,
      message: 'Error',
      status: null,
      error: jsons
    );
    
     }
}

class GetVersionData {
    GetVersionData({
   
        required this.version,
        required this.url,
        required this.content,
  
    });

    String? version;
    String? url;
    String? content;
 


    factory GetVersionData.fromJson(Map<String, dynamic> json) => GetVersionData(
      content: json['Content'], url: json['URL'], version: json['Version'], 
     );
 
}

