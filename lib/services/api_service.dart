import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo_model.dart';

class ApiService {
  static Future<List<Amiibo>> fetchAmiibo() async {
    final url = Uri.parse("https://www.amiiboapi.com/api/amiibo");
    final res = await http.get(url);
    final data = jsonDecode(res.body)["amiibo"] as List;
    return data.map((e) => Amiibo.fromJson(e)).toList();
  }
}
