import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:whms/Models/InwardModel/CheckBinModel.dart';
import '../URL/url.dart';

class TransOutCheckBinAPi {
  static Future<CheckBinModal> getData(String binNo) async {
    try {
      print(URL.url + 'GetbindetailsforTrfr/$binNo');
      final response = await http.get(
        Uri.parse(//
            URL.url + 'GetbindetailsforTrfr/$binNo'),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
       print('Scan Responce::'+response.body);
          Map map = json.decode(response.body);
         print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
        // print(varr);
         }
        return CheckBinModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       //print("response : "+response.body.toString());
       return CheckBinModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      //throw Exception(e.toString());
      return CheckBinModal.error(e.toString());
    }
  }
}
