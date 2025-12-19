import 'package:flutter/material.dart';

class Masa extends StatelessWidget {
  const Masa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculo de Masa"),),
      body: Column(
        children: [
          formulario(),
          btncalculoM(context),
        ],
      ),
    );
  }
}

double masa = 0;
double velocidad = 0;

Widget formulario(){
  return Column(
    children: [
      Text("Volumen a infundir (mL)"),
      TextField(
        onChanged: (value) {
          masa = double.tryParse(value) ?? 0;
        },
      ),
      Text("Tiempo (horas)"),
      TextField(
        onChanged: (value) {
          velocidad = double.tryParse(value) ?? 0;
        },
      ),
    ],
  );
}

Widget btncalculoM(context){
  return ElevatedButton(onPressed: ()=>calulosM(context), child: Text("Calcular"));
}
void calulosM(context){
  double resultado = 0;
  if(velocidad == 0){
    showDialog(context: context, builder: (context) {
      return AlertDialog(title: Text("La velocidad no puede ser 0"),);
    },);
  }else{
  resultado = (1/2)* masa * (velocidad*velocidad);
   showDialog(context: context, builder: (context) {
    return AlertDialog(title: Text("Resultado"),
    content: Text("El resultado es $resultado"),
    );
    
  },);
  }
  
 


}