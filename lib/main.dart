import 'package:flutter/material.dart';
import 'package:prueba1/Masa.dart';
import 'package:prueba1/mostrar.dart';
import 'package:prueba1/paciente.dart';
import 'package:prueba1/restaurante.dart';

void main() {
  runApp(AppMain2());
}

class AppMain2 extends StatelessWidget {
  const AppMain2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavegacionPage(),
    );
  }
}

class NavegacionPage extends StatelessWidget {
  const NavegacionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Prueba 1"),
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text("Ejercicios de Programación"),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Programador: Bayron Alomoto"),
                        Text("Carrera: Desarrollo de Software"),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text("Cerrar"),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton(
              onPressed: () => irRestaurante(context),
              child: Text("Pantalla 1"),
            ),
            SizedBox(height: 20),
            FilledButton(
              onPressed: () => irMasa(context),
              child: Text("Pantalla 2"),
            ),
            FilledButton(
              onPressed: () => irpaciente(context),
              child: Text("Pantalla 3"),
            ),
            FilledButton(
              onPressed: () => irLista(context),
              child: Text("Pantalla 4"),
            ),
          ],
        ),
      ),
    );
  }
}

void irRestaurante(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => Restaurante()),
  );
}

void irMasa(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => Masa()),
  );
}
void irLista(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => Mostrar()),
  );
}void irpaciente(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => Paciente()),
  );
}
