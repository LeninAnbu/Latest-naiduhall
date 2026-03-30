import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:whms/Models/OutwardModel/PickSlipListModel.dart';
import '../URL/url.dart';

class PickSlipListGetItemAPi {
  static Future<PickSlipListModal> getData(String itemcode) async {
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'OutwardOpenListByPickNo/$itemcode'),//402582
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        print(response.body);
          Map map = json.decode(response.body);
         print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
        // print(varr);
         }
        return PickSlipListModal.fromJson(json.decode(response.body),response.statusCode); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       //print("response : "+response.body.toString());
       return PickSlipListModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..',response.statusCode);
      }
    } catch (e) {
      //throw Exception(e.toString());
      return PickSlipListModal.error(e.toString(),500);
    }
  }
}
