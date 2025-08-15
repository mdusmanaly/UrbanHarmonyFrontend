import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Storage {
  getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  setLogin(token) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool("isLoggedin", true);
    prefs.setString("token", token);
  }

  removeLogin() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove("isLoggedin");
    prefs.remove("token");
  }

  Future getDBProducts(limit) async {
    http.Response response;
    final uri = Uri.parse("http://localhost:3000/api/product?limit=${limit}");
    response = await http.get(uri, headers: {"Authorization": 'Bearer ${getToken()}'});
    return response;
  }
}
