import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: formularioLogin(context));
  }
}

Widget formularioLogin(BuildContext context) {
  final TextEditingController correo = TextEditingController();
  final TextEditingController contrasena = TextEditingController();

  return Padding(
    padding: const EdgeInsets.all(20.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.login, size: 80),
        const SizedBox(height: 20),
        TextField(
          controller: correo,
          decoration: const InputDecoration(
            labelText: "Email",
            prefixIcon: Icon(Icons.email),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: contrasena,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: "Password",
            prefixIcon: Icon(Icons.lock),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () {
            loginUsuario(correo.text, contrasena.text, context);
          },
          child: const Text("Iniciar Sesión"),
        ),
      ],
    ),
  );
}

Future<void> loginUsuario(
  String correo,
  String contrasena,
  BuildContext context,
) async {
  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: correo.trim(),
      password: contrasena,
    );
    Navigator.pushNamed(context, '/vistas');
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      print('No se encontró usuario para ese correo.');
    } else if (e.code == 'wrong-password') {
      print('Contraseña incorrecta.');
    } else {
      print('Error: ${e.message}');
    }
  } catch (e) {
    print(e);
  }
}
