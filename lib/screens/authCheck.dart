import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:urban_harmony/screens/my_screen.dart';
import 'package:urban_harmony/screens/login_screen.dart';

class authCheck extends StatefulWidget {
  @override
  _authCheck createState() => _authCheck();
}

class _authCheck extends State<authCheck> {
  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    bool result = prefs.getBool("isLoggedin") ?? false;
    if (result) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => MyScreen()));
    } else {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => LoginScreen()));
    }
  }

  @override
  Widget build(BuildContext build) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
