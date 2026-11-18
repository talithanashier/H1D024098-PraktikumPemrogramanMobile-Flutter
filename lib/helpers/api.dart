import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_mobile1/helpers/user_info.dart';
import 'package:flutter_mobile1/helpers/app_exception.dart';

class Api {
  Future<dynamic> post(dynamic url, dynamic data) async {
    var token = await UserInfo().getToken();
    var responseJson;
    try {
      final response = await http.post(
        Uri.parse(url),
        body: jsonEncode(data),
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token"
        },
      );
      responseJson = _returnResponse(response);
    } catch (e) {
      if (e is AppException) rethrow;
      throw FetchDataException('Gagal terhubung ke server: $e');
    }
    return responseJson;
  }

  Future<dynamic> get(dynamic url) async {
    var token = await UserInfo().getToken();
    var responseJson;
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token"
        },
      );
      responseJson = _returnResponse(response);
    } catch (e) {
      if (e is AppException) rethrow;
      throw FetchDataException('Gagal terhubung ke server: $e');
    }
    return responseJson;
  }

  Future<dynamic> put(dynamic url, dynamic data) async {
    var token = await UserInfo().getToken();
    var responseJson;
    try {
      final response = await http.put(
        Uri.parse(url),
        body: jsonEncode(data),
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token"
        },
      );
      responseJson = _returnResponse(response);
    } catch (e) {
      if (e is AppException) rethrow;
      throw FetchDataException('Gagal terhubung ke server: $e');
    }
    return responseJson;
  }

  Future<dynamic> delete(dynamic url) async {
    var token = await UserInfo().getToken();
    var responseJson;
    try {
      final response = await http.delete(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          if (token != null) "Authorization": "Bearer $token"
        },
      );
      responseJson = _returnResponse(response);
    } catch (e) {
      if (e is AppException) rethrow;
      throw FetchDataException('Gagal terhubung ke server: $e');
    }
    return responseJson;
  }

  dynamic _returnResponse(http.Response response) {
    if (response.statusCode == 200 || response.statusCode == 400) {
      return json.decode(response.body);
    }

    switch (response.statusCode) {
      case 401:
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 422:
        throw InvalidInputException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
            'Error occurred while Communication with Server with StatusCode : ${response.statusCode}');
    }
  }
}
