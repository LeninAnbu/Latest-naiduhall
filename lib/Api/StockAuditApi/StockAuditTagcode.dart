 import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/StockAuditModel/StockAdCheckTagModel.dart';
import '../URL/url.dart';

class StockAuditCheckTagcodeApi{
 
 static Future<StockAuditCheckTagModal> getData() async {
  //  print("Deviced id: $deviceCode");
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'GetDocNum'),
        headers: {"Content-Type": "application/json"},
      );
          // print(response.body);
          //   print(response.statusCode);
      if (response.statusCode == 200) {
        // print(response.body);
          Map map = json.decode(response.body);
         print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
        // print(varr);
         }
        return StockAuditCheckTagModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       //print("response : "+response.body.toString());
       return StockAuditCheckTagModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
     // throw Exception(e.toString());
    return StockAuditCheckTagModal.error(e.toString());
    }
  }
 }