import 'package:flutter/material.dart';
import 'package:task_manager/provider/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String? emailError;
  String? passError;
  @override
  void initState() {
    setStatusBarColor(Color(0xFF377DFF));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFF377DFF),
        body: Stack(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 24),
              child: Align(
                alignment: Alignment.topCenter,
                child: SvgPicture.asset(
                  'images/task_mng.svg',
                  height: 150,
                  width: 150,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 200),
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(15),
                  topLeft: Radius.circular(15),
                ),
                color: context.cardColor,
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        controller: emailCtrl,
                        decoration: InputDecoration(
                          labelText: "Email",
                          errorText: emailError,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: passCtrl,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: "Password",
                          errorText: passError,
                        ),
                      ),
                      const SizedBox(height: 20),

                      /// LOGIN BUTTON
                      Container(
                        width: MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF377DFF),
                            padding: EdgeInsets.all(12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                          onPressed: auth.loading
                              ? null
                              : () async {
                                  validate();
                                  if (emailError == null && passError == null) {
                                    final res = await auth.login(
                                      emailCtrl.text.trim(),
                                      passCtrl.text.trim(),
                                    );

                                    if (res["status"] == 200) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            res["message"] ?? "",
                                            style: TextStyle(fontSize: 15),
                                          ),
                                          backgroundColor: Color(0xFF377DFF),
                                        ),
                                      );
                                      Navigator.pushReplacementNamed(
                                        context,
                                        "/dashboard",
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            res["message"] ?? "",
                                            style: TextStyle(fontSize: 15),
                                          ),
                                          backgroundColor: Color(0xFF377DFF),
                                        ),
                                      );
                                    }
                                  }
                                },
                          child: auth.loading
                              ? SizedBox(
                                  width: 25,
                                  height: 25,
                                  child: CircularProgressIndicator(),
                                )
                              : Text(
                                  "Login",
                                  style: TextStyle(
                                    color: whiteColor,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                      20.height,
                      Align(
                        alignment: Alignment.bottomCenter,
                        child:
                            Text.rich(
                              TextSpan(
                                text: "You don't have an account! ",
                                style: TextStyle(
                                  color: Color(0xFF808080),
                                  fontSize: 15,
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                    text: "Sign Up",
                                    style: TextStyle(
                                      color: Color(0xFF377DFF),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ).onTap(() {
                              Navigator.pushReplacementNamed(
                                context,
                                "/register",
                              );
                            }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void validate() {
    setState(() {
      final emailText = emailCtrl.text.trim();
      final passText = passCtrl.text.trim();

      // Required checks
      if (emailText.isEmpty) {
        emailError = "Email required";
      } else {
        // Email validation
        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');

        if (!emailRegex.hasMatch(emailText)) {
          emailError = "Enter valid email";
        } else {
          emailError = null;
        }
      }

      // Password
      if (passText.isEmpty) {
        passError = "Password required";
      } else {
        passError = null;
      }
    });
  }
}
