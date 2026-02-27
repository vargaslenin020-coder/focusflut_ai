import 'package:flutter/material.dart';

void main() => runApp(const FocusFlutApp());

class FocusFlutApp extends StatelessWidget {
  const FocusFlutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FocusFlut AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FocusFlut AI - Tareas Activas'),
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildContextCard(
            "Cerca del Supermercado", 
            "Comprar leche y fruta", 
            Icons.shopping_cart, 
            Colors.green
          ),
          _buildContextCard(
            "En la Oficina", 
            "Enviar reporte semanal", 
            Icons.work, 
            Colors.blue
          ),
          _buildContextCard(
            "En Casa", 
            "Leer 20 páginas del libro", 
            Icons.book, 
            Colors.orange
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Aquí irá la lógica de la cámara en el futuro
        },
        label: const Text('Escanear Tarea'),
        icon: const Icons.camera_alt,
      ),
    );
  }

  Widget _buildContextCard(String context, String task, IconData icon, Color color) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(task, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Contexto: $context"),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}