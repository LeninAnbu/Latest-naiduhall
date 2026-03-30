import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/CheckUserModel/checkUserModal.dart';
import '../URL/url.dart';

class CheckDeviceIDAPi {

  static Future<CheckUserModal> getData(String deviceID) async {
  print(URL.url + 'checkDeviceId/$deviceID');
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'checkDeviceId/$deviceID'),////39f4127ba2cfb165
        headers: {"Content-Type": "application/json"},
      );
    //  print("res: "+response.body);
      if (response.statusCode == 200) {
      //  print(response.body);
         Map map = json.decode(response.body);
      //  print(map);
        if(map["data"] !=null){
          var varr = json.decode(map["data"]);
       // print("1.userDetails: "+varr.toString());
        }
        return CheckUserModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       print("response : "+response.body.toString());
       return CheckUserModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      //throw Exception(e.toString());
      print("Exception: "+e.toString());
      return CheckUserModal.error(e.toString());
    }
  }
}
