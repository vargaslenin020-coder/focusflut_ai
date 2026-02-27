import 'package:flutter/material.dart';

void main() => runApp(const FocusFlutApp());

class FocusFlutApp extends StatelessWidget {
  const FocusFlutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> _tareas = [
    {"titulo": "Comprar víveres", "ctx": "Supermercado", "icon": Icons.shopping_cart},
  ];

  final TextEditingController _controller = TextEditingController();
  String _categoriaSeleccionada = 'Trabajo'; 

  void _agregarTarea() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _tareas.add({
          "titulo": _controller.text,
          "ctx": _categoriaSeleccionada,
          "icon": _categoriaSeleccionada == 'Supermercado' ? Icons.shopping_cart : 
                  _categoriaSeleccionada == 'Trabajo' ? Icons.work : Icons.fitness_center,
        });
        _controller.clear();
      });
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FocusFlut AI - Organizado'), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _seccionCategoria("Supermercado", Colors.green),
            _seccionCategoria("Trabajo", Colors.blue),
            _seccionCategoria("Gimnasio", Colors.orange),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _mostrarDialogo(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _seccionCategoria(String categoria, Color color) {
    final tareasFiltradas = _tareas.where((t) => t['ctx'] == categoria).toList();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(categoria, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        ),
        if (tareasFiltradas.isEmpty)
          const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Text("No hay tareas aquí")),
        ...tareasFiltradas.map((tarea) => Card(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: ListTile(
            leading: Icon(tarea['icon'] ?? Icons.task, color: color),
            title: Text(tarea['titulo'] ?? "Sin nombre"),
          ),
        )).toList(),
        const Divider(),
      ],
    );
  }

  void _mostrarDialogo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Nueva Tarea'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: _controller, decoration: const InputDecoration(hintText: "Nombre de la tarea")),
              const SizedBox(height: 10),
              DropdownButton<String>(
                value: _categoriaSeleccionada,
                isExpanded: true,
                items: ['Supermercado', 'Trabajo', 'Gimnasio'].map((String value) {
                  return DropdownMenuItem<String>(value: value, child: Text(value));
                }).toList(),
                onChanged: (val) {
                  setDialogState(() => _categoriaSeleccionada = val!);
                },
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
            ElevatedButton(onPressed: _agregarTarea, child: const Text('Guardar')),
          ],
        ),
      ),
    );
  }
}