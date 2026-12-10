import 'package:http/http.dart' as http;
import 'dart:convert';
class ApiServices {
  static dynamic getData(String url) async {
    try{
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        var value = jsonDecode(response.body);
        return value;
      } 
      else {
        throw ("code : ${response.statusCode} Raison : ${response.reasonPhrase}");
       
      }
    } catch (e , stackTrace) {
      print("$e $stackTrace");
      
    }
  }
}