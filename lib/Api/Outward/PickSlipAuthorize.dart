import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:whms/Models/InwardModel/PickSlipAuthoriseModel.dart';
import '../URL/url.dart';

class PickSlipAuthorAPi {
  static Future<PickSlipAuthorModal> getData(String id) async {
   // print(URL.url+'getOutwardScanDetails/$id');
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'getOutwardScanDetails/$id'),
        headers: {"Content-Type": "application/json"},
      );
   //   print(response.body);

      if (response.statusCode == 200) {
        print(response.body);
          Map map = json.decode(response.body);
         print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
         print(varr);
         }
        return PickSlipAuthorModal.fromJson(json.decode(response.body),response.statusCode); //as Map<String, dynamic>
      } else {
       return PickSlipAuthorModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..',response.statusCode);
      }
    } catch (e) {
      return PickSlipAuthorModal.error(e.toString(),500);
    }
  }
}
