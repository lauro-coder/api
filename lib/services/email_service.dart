import 'dart:convert';

import 'package:http/http.dart' as http;

class EmailService {
  static String token = "26142|5PNiFbFNkGSCDUFWU4GcbCUqjAK7LeaA";


  static Future<String> validateEmail(String email) async{
    try{
      final response = await http.get(
        Uri.parse("https://api.invertexto.com/v1/email-validator/$email?token=$token"),
      );
      if (response.statusCode == 200){
        final data = jsonDecode(response.body);
        if(data['valid_format'] == true){
          return "Email valido";
        }else{
        return "Email invalido";
        }
      }else{
        return "Tente Novamente";
      }


    }catch(e){
      return '"Erro Validator API: $e"';

    }
  }

}