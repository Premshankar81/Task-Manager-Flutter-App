import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task_manager/provider/auth_provider.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String? emailError;
  String? passError;
  String? nameError;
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
                  height: 100,
                  width: 100,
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
                        controller: nameCtrl,
                        decoration: InputDecoration(
                          labelText: "Full Name",
                          errorText: nameError,
                        ),
                      ),
                      const SizedBox(height: 12),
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
                                  if (nameError == null &&
                                      emailError == null &&
                                      passError == null) {
                                    final res = await auth.register(
                                      nameCtrl.text.trim(),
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
                                        "/login",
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
                              : const Text(
                                  "Register",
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
                                text: "You already have an account! ",
                                style: TextStyle(
                                  color: Color(0xFF808080),
                                  fontSize: 15,
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                    text: "Sign In",
                                    style: TextStyle(
                                      color: Color(0xFF377DFF),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ).onTap(() {
                              Navigator.pushReplacementNamed(context, "/login");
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
      final nameText = nameCtrl.text.trim();

      if (nameText.isEmpty) {
        nameError = "Username required";
      } else {
        nameError = null;
      }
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
