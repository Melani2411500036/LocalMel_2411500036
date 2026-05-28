import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  void logout(BuildContext context) async {

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    await prefs.remove('isLogin');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Padding(
        padding:
            const EdgeInsets.all(20),

        child: Center(
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              const Text(
                "Hallo,\nSelamat datang, Melani Cantik!",

                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.yellow,
                  ),

                  onPressed: () {
                    logout(context);
                  },

                  child:
                      const Text("Logout"),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}