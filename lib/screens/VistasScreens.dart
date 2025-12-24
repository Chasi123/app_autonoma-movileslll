import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class Vistasscreens extends StatelessWidget {
  const Vistasscreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gestión de Gastos")),
      body: SingleChildScrollView(child: Vistas(context)),
    );
  }
}

Widget Vistas(BuildContext context) {
  // Controladores para el formulario
  final TextEditingController titulo = TextEditingController();
  final TextEditingController descripcion = TextEditingController();
  final TextEditingController precio = TextEditingController();

  return Center(
    child: Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const Icon(Icons.account_tree_outlined, size: 60, color: Colors.blue),
          const SizedBox(height: 20),
          
          TextField(
            controller: titulo,
            decoration: const InputDecoration(labelText: "Título", border: OutlineInputBorder()),
          ),

          const SizedBox(height: 10),
          TextField(
            controller: descripcion,
            decoration: const InputDecoration(labelText: "Descripción", border: OutlineInputBorder()),
          ),

          const SizedBox(height: 10),
          TextField(
            controller: precio,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Precio", border: OutlineInputBorder()),
          ),
          
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => guardarGasto(titulo.text, descripcion.text, precio.text, context),
              icon: const Icon(Icons.save),
              label: const Text("Guardar Gasto"),
            ),
          ),
          
          const Divider(height: 50),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/vistatTotal'),
              icon: const Icon(Icons.list),
              label: const Text("Ver Todos los Gastos"),
            ),
          ),
          
          const SizedBox(height: 10),

          TextButton.icon(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacementNamed(context, '/login');
            },
            icon: const Icon(Icons.logout, color: Colors.red),
            label: const Text("Cerrar Sesión", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    ),
  );
}

// Función para guardar en Firebase Realtime Database
Future<void> guardarGasto(String t, String d, String p, BuildContext context) async {
  final String? uid = FirebaseAuth.instance.currentUser?.uid;

  if (uid != null) {
    DatabaseReference ref = FirebaseDatabase.instance.ref("usuarios/$uid/gastos");
    
    await ref.push().set({
      "titulo": t,
      "descripcion": d,
      "precio": p,
    });
    
    // Feedback simple
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Gasto registrado correctamente")),
    );
  }
}