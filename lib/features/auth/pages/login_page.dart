import 'package:flutter/material.dart';
import 'register_page.dart';
import '../services/auth_service.dart';
import '../../home/home_page.dart';
import '../../home/main_navigation.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  @override
  final emailController = TextEditingController();
final passwordController = TextEditingController();
final authService = AuthService();
@override
void dispose() {
  emailController.dispose();
  passwordController.dispose();
  super.dispose();
}
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.school,
                    size: 90,
                    color: Colors.blue,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "MiUniversidad",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Toda tu universidad en un solo lugar",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 17),
                  ),

                  const SizedBox(height: 40),

                  TextField(
  controller: emailController,
                    decoration: InputDecoration(
                      labelText: "Correo electrónico",
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextField(
  controller: passwordController,
  obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Contraseña",
                      prefixIcon: Icon(Icons.lock),
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () async {

  final error = await authService.login(
    email: emailController.text.trim(),
    password: passwordController.text.trim(),
  );

  if (!mounted) return;

  if (error == null) {

    Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (_) => const MainNavigation(),
  ),
);

  } else {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error)),
    );

  }

},
                      child: const Text(
                        "Iniciar sesión",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),
                  TextButton(
  onPressed: () async {
    if (emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Ingresa tu correo primero"),
        ),
      );
      return;
    }

    final error = await authService.resetPassword(
      email: emailController.text.trim(),
    );

    if (!mounted) return;

    if (error == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Te enviamos un correo para restablecer tu contraseña",
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
    }
  },
  child: const Text("¿Olvidaste tu contraseña?"),
),

                  TextButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RegisterPage(),
      ),
    );
  },
  child: const Text("Crear una cuenta"),
),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
