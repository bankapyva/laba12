import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import './signup_screen.dart';
import './reset_password_screen.dart';

const String apiUrl = "https://flutterlaba12.requestcatcher.com/";

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final Dio dio = Dio();

  bool isEmailValid(String email) {
    return RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email);
  }

  Future<void> sendLoginData() async {
    try {
      await dio.post(
        apiUrl,
        data: {
          "action": "login",
          "email": emailController.text,
          "password": passwordController.text,
        },
      );

      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text("Повідомлення"),
          content: Text("Ви увійшли!"),
        ),
      );
    } catch (e) {
      print("Помилка при надсиланні: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Image.network(
                      "https://upload.wikimedia.org/wikipedia/commons/thumb/4/44/Google-flutter-logo.svg/1024px-Google-flutter-logo.svg.png",
                      width: 200,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // EMAIL
                  const Text("Email", style: TextStyle(fontWeight: FontWeight.bold)),
                  TextFormField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      hintText: "Введіть email",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Поле не може бути пустим";
                      }
                      if (!isEmailValid(value)) {
                        return "Некоректний email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  // PASSWORD
                  const Text("Пароль", style: TextStyle(fontWeight: FontWeight.bold)),
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: "Введіть пароль",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Поле не може бути пустим";
                      }
                      if (value.length < 7) {
                        return "Пароль має бути не менше 7 символів";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // LOGIN BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          sendLoginData(); // <-- тепер надсилає на requestcatcher
                        }
                      },
                      child: const Text("Увійти"),
                    ),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const SignupScreen()),
                          );
                        },
                        child: const Text("Реєстрація"),
                      ),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const ResetPasswordScreen()),
                          );
                        },
                        child: const Text("Забули пароль?"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
