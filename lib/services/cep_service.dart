import 'dart:convert';

import 'package:http/http.dart' as http;

class CepService {
  static String token = "26142|5PNiFbFNkGSCDUFWU4GcbCUqjAK7LeaA";


  static Future<String> validateCep(String cep) async{
    try{
      final response = await http.get(
        Uri.parse("https://api.invertexto.com/v1/cep/$cep?token=$token"),
      );
      if (response.statusCode == 200){
        final data = jsonDecode(response.body);
        return "Cep valido";
      }else{
        return "Cep invalido";
      }


    }catch(e){
      return '"Erro Validator API: $e"';

    }
  }

}