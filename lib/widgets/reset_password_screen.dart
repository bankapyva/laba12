import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

const String apiUrl = "https://flutterlaba12.requestcatcher.com/";

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  final Dio dio = Dio();

  bool isEmailValid(String email) {
    return RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email);
  }

  Future<void> sendResetData() async {
    try {
      await dio.post(
        apiUrl,
        data: {
          "action": "reset",
          "email": emailController.text,
        },
      );

      showDialog(
        context: context,
        builder: (_) => const AlertDialog(
          title: Text("Повідомлення"),
          content: Text("Запит на скидання паролю успішно надіслано!"),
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

                  // EMAIL
                  const Text(
                    "Email",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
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
                  const SizedBox(height: 20),

                  // СКИНУТИ ПАРОЛЬ
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          sendResetData(); // <-- тепер надсилає запит
                        }
                      },
                      child: const Text("Скинути пароль"),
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
