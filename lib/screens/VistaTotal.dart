import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';

class Vistatotal extends StatelessWidget {
  const Vistatotal({super.key});

  @override
  Widget build(BuildContext context) {
    final String uid = FirebaseAuth.instance.currentUser!.uid;
    final Query dbRef = FirebaseDatabase.instance.ref("usuarios/$uid/gastos");

    return Scaffold(
      appBar: AppBar(title: const Text("Lista de Gastos")),
      body: FirebaseAnimatedList(
        query: dbRef,
        itemBuilder: (context, snapshot, animation, index) {
          Map item = snapshot.value as Map;
          item['key'] = snapshot.key; 

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              onTap: () => mostrarDetalles(context, item), 
              title: Text("${item['titulo']}"),
              subtitle: Text("\$ ${item['precio']}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => mostrarFormularioEdicion(context, item),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => eliminarGasto(item['key']),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  
  void eliminarGasto(String key) {
    final String uid = FirebaseAuth.instance.currentUser!.uid;
    FirebaseDatabase.instance.ref("usuarios/$uid/gastos/$key").remove();
  }

 
  void mostrarDetalles(BuildContext context, Map gasto) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Detalle del Gasto", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Divider(),
            Text("Título: ${gasto['titulo']}"),
            Text("Precio: \$ ${gasto['precio']}"),
            Text("Descripción: ${gasto['descripcion']}"),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- MODAL EDICIÓN ---
  void mostrarFormularioEdicion(BuildContext context, Map gasto) {
    final tituloController = TextEditingController(text: gasto['titulo']);
    final precioController = TextEditingController(text: gasto['precio']);
    final descController = TextEditingController(text: gasto['descripcion']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Editar Gasto"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: tituloController, decoration: InputDecoration(labelText: "Título")),
            TextField(controller: precioController, decoration: InputDecoration(labelText: "Precio")),
            TextField(controller: descController, decoration: InputDecoration(labelText: "Descripción")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Cancelar")),
          FilledButton(
            onPressed: () {
              actualizarGasto(gasto['key'], tituloController.text, precioController.text, descController.text);
              Navigator.pop(context);
            },
            child: Text("Actualizar"),
          ),
        ],
      ),
    );
  }

  void actualizarGasto(String key, String t, String p, String d) {
    final String uid = FirebaseAuth.instance.currentUser!.uid;
    FirebaseDatabase.instance.ref("usuarios/$uid/gastos/$key").update({
      "titulo": t,
      "precio": p,
      "descripcion": d,
    });
  }
}