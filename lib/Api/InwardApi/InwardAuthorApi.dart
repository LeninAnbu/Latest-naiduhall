import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:whms/Models/InwardModel/InwardAuthorModel.dart';
import '../URL/url.dart';

class InwardAuthorAPi {
  static Future<InwardAuthorModal> getData(String id) async {
    print('http://164.52.214.147:670/api/getInwardScanDetails/$id');
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'getInwardScanDetails/$id'),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        print(response.body);
          Map map = json.decode(response.body);
         print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
         print(varr);
         }
        return InwardAuthorModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       print("response : "+response.body.toString());
       return InwardAuthorModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      print("e:$e");
      //throw Exception(e.toString());
      return InwardAuthorModal.error(e.toString());
    }
  }
}
