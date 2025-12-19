import 'package:flutter/material.dart';
import 'package:prueba1/paciente.dart';
import 'package:prueba1/restaurante.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const VistaPrincipal(),
    );
  }
}

class VistaPrincipal extends StatefulWidget {
  const VistaPrincipal({super.key});

  @override
  State<VistaPrincipal> createState() => _VistaPrincipalState();
}

class _VistaPrincipalState extends State<VistaPrincipal> {
  bool mostrarInfo = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vista Principal"),
        actions: [
          IconButton(
            icon: const Icon(Icons.info),
            onPressed: () {
              setState(() {
                mostrarInfo = !mostrarInfo;
              });
            },
          ),
          FilledButton(onPressed: ()=>iraRestaurante(context), child: Text("Ir Restaurante")),
          FilledButton(onPressed: ()=>irPaciente(context), child: Text("Ir Paciente"))
        ],
      ),
      body: Center(
        child: mostrarInfo
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text("Ejercicios de Programación"),
                  Text("Programador: Bayron Alomoto"),
                  Text("Carrera: Desarrollo de Software"),
                ],
              )
            : const Text("Presiona el botón para ver la información"),
      ),
    );
  }
}
void iraRestaurante(context){
  Navigator.push(context, MaterialPageRoute(builder: (context) => Cuenta(),));
}

void irPaciente(context){
    Navigator.push(context, MaterialPageRoute(builder: (context) => Paciente(),));

}