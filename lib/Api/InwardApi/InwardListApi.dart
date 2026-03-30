import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:whms/Models/InwardModel/InwardListModel.dart';
import '../URL/url.dart';

class InwardListAPi {

  static Future<InwardListModal> getData(String deviceCode) async {
  //  print("Deviced id: $deviceCode");
   // print(URL.url + 'PendingInward/$deviceCode');
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'PendingInward/$deviceCode'),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
      //  print(response.body);
          Map map = json.decode(response.body);
       //  print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
        // print(varr);
         }
        return InwardListModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       //print("response : "+response.body.toString());
       return InwardListModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      //throw Exception(e.toString());
      return InwardListModal.error(e.toString());
    }
  }
}
