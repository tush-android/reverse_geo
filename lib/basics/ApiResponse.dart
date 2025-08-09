import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:restart/basics/geoclass.dart';

Future<ApiResponse> reverseGeocode(double lat, double lng) async {
  final url = Uri.parse(
      'http://api.positionstack.com/v1/reverse?access_key=d264809397df4ed1f5190c0fb9fe9520&query=$lat,$lng');
  final res = await http.get(url).timeout(Duration(seconds: 30));
  if (res.statusCode == 200) {
    final jsonData = jsonDecode(res.body);
    return ApiResponse.fromJson(jsonData);
  } else {
    throw Exception('Failed to load data');
    //throw Exception('Failed to load data: ${res.statusCode}');
  }
}
