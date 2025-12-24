import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Registerscreen extends StatelessWidget {
  const Registerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(), 
      body: formularioRegister(context));
  }
}

Widget formularioRegister(BuildContext context) {
  final TextEditingController correo = TextEditingController();
  final TextEditingController contrasena = TextEditingController();

  return Padding(
    padding: const EdgeInsets.all(20.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.app_registration, size: 80),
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
            // Pasamos los datos en el orden correcto
            registrarUsuario(correo.text, contrasena.text, context);
          },
          child: const Text("Registrar"),
        ),
      ],
    ),
  );
}

Future<void> registrarUsuario(String correo, String contrasena, BuildContext context) async {
  try {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: correo.trim(), // trim() limpia espacios en blanco accidentales
      password: contrasena,
    );
    Navigator.pushNamed(context, '/login');
  } on FirebaseAuthException catch (e) {
    if (e.code == 'weak-password') {
      print('La contraseña es muy débil.');
    } else if (e.code == 'email-already-in-use') {
      print('El correo ya está registrado.');
    } else {
      print('Error: ${e.message}');
    }
  } catch (e) {
    print(e);
  }
}