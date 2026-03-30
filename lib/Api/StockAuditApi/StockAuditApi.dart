 import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/OutwardModel/OutwardDetailsModel.dart';
import '../URL/url.dart';

class StockAuditApi{
 
 static Future<OutwardDetailsModal> getData(String id) async {
  //  print("Deviced id: $deviceCode");
    print(URL.url + 'OutwardDetails/1');
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'OutwardDetails/1'),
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
        return OutwardDetailsModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
        throw Exception("Error");
       //print("response : "+response.body.toString());
      // return OutwardDetailsModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      throw Exception(e.toString());
      //return OutwardDetailsModal.error(e.toString());
    }
  }
 }