import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';


class OnePage extends StatelessWidget {
  const OnePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center( 
        child:ElevatedButton(
          onPressed: () {
            Navigator.of(context).pushNamed('/twoPage', arguments: 'Teste')//pushReplacementNamed('/twoPage', arguments: 'Teste')//arguments serve para passar argumentos atraves da rota
            .then((value) => print(value), );  //pegando um valor quando navegamos
            
          },
            child: Text('Ir para segunda page')
        )
      )
    );
  }
}