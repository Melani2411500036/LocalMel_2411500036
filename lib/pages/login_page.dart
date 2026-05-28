import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'beranda_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {

  TextEditingController username =
      TextEditingController();

  TextEditingController password =
      TextEditingController();

  bool rememberMe = false;

  void login() async {

    if (username.text == "nim" &&
        password.text == "12345") {

      SharedPreferences prefs =
          await SharedPreferences.getInstance();

      if (rememberMe) {
        await prefs.setBool(
          'isLogin',
          true,
        );
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const BerandaPage(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Username atau Password salah",
          ),
        ),
      );

    }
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
                "Login Page",

                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: username,

                decoration:
                    const InputDecoration(
                  hintText:
                      "Masukan username",

                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: password,
                obscureText: true,

                decoration:
                    const InputDecoration(
                  hintText:
                      "Masukan password",

                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [

                  Checkbox(
                    value: rememberMe,

                    onChanged: (value) {
                      setState(() {
                        rememberMe =
                            value!;
                      });
                    },
                  ),

                  const Text(
                    "Remember me",
                  ),

                ],
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: login,

                  child:
                      const Text("Login"),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}