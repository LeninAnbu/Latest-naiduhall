import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Models/LoginModel/LoginModel.dart';
import '../URL/url.dart';

class LoginAPi {

  static Future<LoginModal> getData(String usercode,String passwaord) async {
   // print(URL.url + 'Logincheck/$usercode/$passwaord');
    try {
      final response = await http.get(
        Uri.parse(//
            URL.url + 'Logincheck/$usercode/$passwaord'),////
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
        return LoginModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       print("response : "+response.body.toString());
       return LoginModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      //throw Exception(e.toString());
      return LoginModal.error(e.toString());
    }
  }
}
