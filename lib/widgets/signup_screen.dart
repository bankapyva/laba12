import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

const String apiUrl = "https://flutterlaba12.requestcatcher.com/";

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final Dio dio = Dio();

  bool isEmailValid(String email) {
    return RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email);
  }

  Future<void> sendSignupData() async {
    try {
      await dio.post(
        apiUrl,
        data: {
          "action": "signup",
          "name": nameController.text,
          "email": emailController.text,
          "password": passwordController.text,
        },
      );

      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text("Повідомлення"),
          content: Text("Ви успішно зареєструвалися!"),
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
                children: [
                  Center(
                    child: Image.network(
                      "https://upload.wikimedia.org/wikipedia/commons/thumb/4/44/Google-flutter-logo.svg/1024px-Google-flutter-logo.svg.png",
                      width: 150,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ІМ'Я
                  const Text("Ім'я", style: TextStyle(fontWeight: FontWeight.bold)),
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      hintText: "Введіть ім'я",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Поле не може бути пустим";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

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

                  // РЕЄСТРАЦІЯ
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          sendSignupData(); // <-- тепер надсилає POST-запит
                        }
                      },
                      child: const Text("Реєстрація"),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // НАЗАД
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Назад"),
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
