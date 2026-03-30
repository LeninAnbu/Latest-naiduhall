import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:whms/Models/OutwardModel/OutwardDetailsModel.dart';
import '../URL/url.dart';

class OutwardDetailsAPi {
  static Future<OutwardDetailsModal> getData(String id) async {
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'OutwardDetails/$id'),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
      //  print(response.body);
          Map map = json.decode(response.body);
        // print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
         print("outward: "+varr.toString());
         }
        return OutwardDetailsModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       //print("response : "+response.body.toString());
       return OutwardDetailsModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      //throw Exception(e.toString());
      return OutwardDetailsModal.error(e.toString());
    }
  }
}
