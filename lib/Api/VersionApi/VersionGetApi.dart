import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:whms/Models/VersionModel/GetVersionModel.dart';
import '../URL/url.dart';

class VersionAPi {

  static Future<GetVersionModal> getData() async {
    try {

      log("kkkk::"+"${URL.url + 'VersionGet'}");
      final response = await http.get(
        Uri.parse(//
            URL.url + 'VersionGet'),
        headers: {"Content-Type": "application/json"},
      );
       print(URL.url + 'VersionGet');

 print("res: "+response.body);
 print("statusCode: "+response.statusCode.toString());

      if (response.statusCode == 200) {
      //  print(response.body);
          Map map = json.decode(response.body);
      //  print(map);
         if(map["data"] !=null){
           var varr = json.decode(map["data"]);
      //   print(varr);
         }
        return GetVersionModal.fromJson(json.decode(response.body)); //as Map<String, dynamic>
      } else {
       // throw Exception("Error");
       print("response : "+response.body.toString());
       return GetVersionModal.error(response.body==''?'${response.statusCode} Please try again!!..':'${response.body}\n${response.statusCode} Please try again!!..');
      }
    } catch (e) {
      //throw Exception(e.toString());
      print("Exceptionversion: "+e.toString());
      return GetVersionModal.error(e.toString());
    }
  }
}

//post api
//http://164.52.214.147:670/api/VersionInsert
// {
// "version":"1.0.1",
// "URL":"https://drive.google.com/file/d/1R12ukgdBtfnKuE0-mEk44nOwZuphzvEC/view?usp=sharing",
// "Content":"Click yes to update"
// }
