import 'package:flutter/material.dart';

class Paciente extends StatelessWidget {
  const Paciente({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title:Text("Paciente")),
      body: Column(
        children: [
       formulario(), 
       btnMedicina(context),
        ],
      ), 
    );
  }
}
double volumen = 0;      
double tiempo = 0;          
int factorGoteo = 20; 

Widget formulario() {
  return Column(
    children: [
      Text("Volumen a infundir (mL)"),
      TextField(
        onChanged: (value) {
          volumen = double.tryParse(value) ?? 0;
        },
      ),
      Text("Tiempo (horas)"),
      TextField(
        onChanged: (value) {
          tiempo = double.tryParse(value) ?? 0;
        },
      ),
      Text("Factor de goteo (ej: 20 gotas/mL)"),
      TextField(
        onChanged: (value) {
          factorGoteo = int.tryParse(value) ?? 20;
        },
      ),
    ],
  );
}

Widget btnMedicina(BuildContext context){
  return ElevatedButton(
    onPressed: () => calculo(context),
    child: Text("Calcular Medicina"),
  );
}

void calculo(context){
  if (tiempo == 0) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Text("Error: el tiempo debe ser mayor a 0."),
      ),
    );
    return;
  }

  double gotasMin = (volumen * factorGoteo) / (tiempo * 60);

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      content: Text("Gotas/min: $gotasMin"),
    ),
  );
}