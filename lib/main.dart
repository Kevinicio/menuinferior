import 'package:flutter/material.dart';
import 'pages/home.dart';
import 'pages/school.dart';
import 'pages/business.dart';
import 'pages/contabilidad.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Menú Inferior Animado',
      home: MenuInferior(),
    );
  }
}

class MenuInferior extends StatefulWidget {
  const MenuInferior({super.key});

  @override
  State<MenuInferior> createState() => _MenuInferiorState();
}

class _MenuInferiorState extends State<MenuInferior> {
  int _indiceSeleccionado = 0;

  final List<Widget> _paginas = const [
    HomePage(),
    SchoolPage(),
    BusinessPage(),
    ContabilidadPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _indiceSeleccionado = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color barraColor = Colors.teal; // 🎨 color único para arriba y abajo

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Inferior Animado'),
        backgroundColor: barraColor,
        foregroundColor: Colors.white, // texto blanco
        centerTitle: true,
      ),

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: _paginas[_indiceSeleccionado],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: barraColor, // 🔥 color igual al AppBar
        currentIndex: _indiceSeleccionado,
        selectedItemColor: Colors.white, // ícono/texto seleccionado en blanco
        unselectedItemColor: Colors.white70, // íconos no seleccionados más claros
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Escuela',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Negocios',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Contabilidad',
          ),
        ],
      ),
    );
  }
}
