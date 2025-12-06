import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'api_endpoint.dart';

class FetchData {

  static Future<http.Response> getJobList(
    String provideUrl,
    Map<String, String> param,
    Map<String, String> header,
  ) async {
    var url = Uri.https(ApiEndpoint.baseUrl.replaceAll('https://', ''), provideUrl, param);
    try {
      final response = await http
          .get(url, headers: header)
          .timeout(const Duration(seconds: 10));
      return response;
    } on SocketException {
      throw Exception('Network connection failed');
    } on TimeoutException {
      throw Exception('Request timed out');
    }
  }

 
}