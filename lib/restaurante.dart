import 'package:flutter/material.dart';

double total = 0;
int personas = 1;
String agregarPropina = "no";
double porcentajePropina = 0;

class Restaurante extends StatelessWidget {
  const Restaurante({super.key});

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cuenta Restaurante")),
      body: Container(
       decoration:  BoxDecoration(
      image: DecorationImage(
        image: AssetImage("assets/img/fondoE2.jpg"),
        fit: BoxFit.fill,
      ),
    ),
        child: Column(children: [formulario(), btnCalcular(context)])),
    );
  }
}

Widget formulario() {
  return Container(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextField(
          decoration: const InputDecoration(labelText: "Total de la cuenta"),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            total = double.tryParse(value) ?? 0;
          },
        ),
        TextField(
          decoration: const InputDecoration(labelText: "Número de personas"),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            personas = int.tryParse(value) ?? 1;
          },
        ),
        TextField(
          decoration: const InputDecoration(
            labelText: "¿Agregar propina? (si/no)",
          ),
          onChanged: (value) {
            agregarPropina = value.toLowerCase();
          },
        ),
        TextField(
          decoration: const InputDecoration(labelText: "Porcentaje de propina"),
          keyboardType: TextInputType.number,
          onChanged: (value) {
            porcentajePropina = double.tryParse(value) ?? 0;
          },
        ),
      ],
    ),
  );
}

Widget btnCalcular(context) {
  return ElevatedButton(
    onPressed: () => calculo(context),
    child: const Text("Calcular"),
  );
}

void calculo(context) {
  double montoPropina = 0;
  double totalPagar = total;
  double cuota = 0;

  cuota = totalPagar / personas;
  if (agregarPropina == "si") {
    montoPropina = total * porcentajePropina / 100;
    totalPagar = total + montoPropina;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Resultado"),
          content: Text("Cuota por persona: $cuota"),
        );
      },
    );
  }
}
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}