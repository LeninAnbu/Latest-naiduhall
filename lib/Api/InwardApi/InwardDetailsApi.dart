import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/InwardModel/InwardDetailsModel.dart';
import '../URL/url.dart';

class InwardDetailsAPi {
  static Future<InwardDetailsModal> getData(String id) async {
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'InwardDetails/$id'),////
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
      //  print(response.body);
          Map map = json.decode(response.body);
        // print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
        // print(varr);
         }
        return InwardDetailsModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       //print("response : "+response.body.toString());
       return InwardDetailsModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      //throw Exception(e.toString());
      return InwardDetailsModal.error(e.toString());
    }
  }
}
