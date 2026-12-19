import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

class TwoPage extends StatelessWidget {
  
  const TwoPage({super.key, });

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.blue.shade100,
      body: Center(
        child: ElevatedButton(
          onPressed: () {
             if(Navigator.of(context).canPop());{ //canPop ->Verifica se eh possivel fazer o pop
               Navigator.of(context).pop('Retorno');
             }
             
              // );//
          },
          child: Text('Voltar para page anterior, $args '),
        )
      )
    );
  }
}