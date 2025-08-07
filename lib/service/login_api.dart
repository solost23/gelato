import 'dart:convert'; 
import 'package:gelato/service/base_api.dart';
import 'package:http/http.dart' as http;

import 'package:gelato/model/response/result_dto.dart'; 

class LoginApi extends BaseApi{
  Future<ResultDTO<String>> login({
    required String account, 
    required String password, 
    }) async {
    final body = jsonEncode({
      'data': {
        'account': account, 
        'password': password, 
        'platform': platform, 
      }
    }); 

    try {
      final resp = await http.post(
        Uri.parse('$domain/gw/v1/user/login/login'), 
        headers: headers, 
        body: body, 
      ); 

      if (resp.statusCode == 200) {
        return ResultDTO.fromJson(jsonDecode(utf8.decode(resp.bodyBytes)));
      } else {
        throw Exception('Login failed: ${resp.statusCode}'); 
      }
    } catch (e) {
      throw Exception('Login error: $e'); 
    }
  }
}
