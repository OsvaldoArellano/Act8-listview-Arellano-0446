import 'package:flutter/material.dart';

void main() => runApp(AppPapeleria());

class AppPapeleria extends StatelessWidget {
  const AppPapeleria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Papeleria",
      home: Empleados(),
    )
    ;
  }
}// fin clase AppPapeleria

class Empleados extends StatelessWidget {
  const Empleados({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            appBar: AppBar(
        title: const Text(
          'Papelería Arellano 6J',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.camera_alt, color: Color.fromARGB(255, 255, 0, 0)),
          onPressed: () {
            // Acción para la cámara
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Color.fromARGB(255, 253, 27, 216)),
            onPressed: () {
              // Acción para el corazón
            },
          ),
          IconButton(
            icon: const Icon(Icons.print_disabled, color: Colors.black),
            onPressed: () {
              // Acción para el lápiz
            },
          ),
        ],
      ),

    body: (() {
  // 1. Definimos los datos de los 4 elementos
  final List<Map<String, dynamic>> items = [
    {'titulo': 'Productos', 'sub': 'Nuestros productos', 'icon': Icons.print_sharp, 'color': Colors.orange},
    {'titulo': 'Perfil', 'sub': 'Configura tu cuenta', 'icon': Icons.person, 'color': Colors.blue},
    {'titulo': 'Pagos', 'sub': 'Ver pedidos', 'icon': Icons.card_membership_rounded, 'color': Colors.purple},
    {'titulo': 'Favoritos', 'sub': 'Tus guardados', 'icon': Icons.favorite, 'color': Colors.red},
  ];

  // 2. Retornamos la lista construida dinámicamente
  return ListView.separated(
    itemCount: items.length,
    padding: const EdgeInsets.all(12),
    separatorBuilder: (context, index) => const Divider(height: 1), // Línea divisoria entre elementos
    itemBuilder: (context, index) {
      final item = items[index];
      
      return ListTile(
        leading: CircleAvatar(
          backgroundColor: item['color'],
          child: Icon(item['icon'], color: Colors.white),
        ),
        title: Text(item['titulo'], style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(item['sub']),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          // Aquí es donde se vuelve funcional
          //print('Presionaste en: ${item['titulo']}');
          
          // Ejemplo de acción funcional: Mostrar un aviso rápido (SnackBar)
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Abriendo ${item['titulo']}...'),
              backgroundColor: item['color'],
              duration: const Duration(seconds: 1),
            ),
          );
        },
      );
    },
  );
})(),

    );
  }
}