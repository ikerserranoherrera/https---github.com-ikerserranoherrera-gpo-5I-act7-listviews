import 'package:flutter/material.dart';

void main() => runApp(const AppCarlsjr());

class AppCarlsjr extends StatelessWidget {
  const AppCarlsjr({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Carl's Jr App",
      home: Hamburguesa(),
    );
  }
}

class Hamburguesa extends StatelessWidget {
  const Hamburguesa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Carl's Jr Isaac",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.black,
        centerTitle: true,
        leading: const Icon(Icons.restaurant_menu, color: Colors.white),
        actions: const [
          Icon(Icons.food_bank_outlined, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.warning, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.camera_alt, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          const Text(
            "Nuestro Menú Digital",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          // Usamos iconos en lugar de URLs de imágenes
          itemTarjetaIcono(Icons.lunch_dining, "Famous Star", Colors.orange),
          itemTarjetaIcono(Icons.fastfood, "Western Bacon", Colors.brown),
          itemTarjetaIcono(Icons.local_fire_department, "Jalapeño Burger", Colors.red),
          itemTarjetaIcono(Icons.layers, "Double Western", Colors.amber),
        ],
      ),
    );
  }

  // Nueva función que utiliza Iconos en lugar de imágenes
  Widget itemTarjetaIcono(IconData icono, String nombre, Color colorIcono) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        leading: CircleAvatar(
          backgroundColor: colorIcono.withOpacity(0.2),
          radius: 30,
          child: Icon(icono, size: 35, color: colorIcono),
        ),
        title: Text(
          nombre,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: const Text("Disponible para entrega inmediata"),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Aquí podrías agregar una acción al tocar la hamburguesa
        },
      ),
    );
  }
}
