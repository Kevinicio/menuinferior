import 'package:flutter/material.dart';

class ContabilidadPage extends StatelessWidget {
  const ContabilidadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 255, 255, 255),
      child: const Center(
        child: Text(
          'Página de Contabilidad',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
