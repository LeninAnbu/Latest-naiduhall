import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:whms/Models/OutwardModel/OutwardListModel.dart';
import '../URL/url.dart';

class OutwardListAPi {
  static Future<OutwardListModal> getData(String deviceCode) async {
   // print(URL.url + 'PendingOutward/$deviceCode');
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'PendingOutward/$deviceCode'),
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
        return OutwardListModal.fromJson(json.decode(response.body),response.statusCode); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       //print("response : "+response.body.toString());
       return OutwardListModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..',response.statusCode);
      }
    } catch (e) {
      //throw Exception(e.toString());
      return OutwardListModal.error(e.toString(),500);
    }
  }
}
