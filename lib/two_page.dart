import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:navegacao_entre_pages/one_page.dart';

class TwoPage extends StatefulWidget {
  const TwoPage({super.key, });

  @override
  State<TwoPage> createState() => _TwoPageState();
}

class _TwoPageState extends State<TwoPage> {
  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Colors.blue.shade100,
      body: Center(
        child: ElevatedButton(
          onPressed: () {
             if(Navigator.of(context).canPop());{ //canPop ->Verifica se existe alguma página anterior para retornar.
               Navigator.of(context).pop('Retorno');
             }
             
              // );//
          },
          child: Text('Voltar para page anterior, $args '),
        )
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexOfPages,
        onTap: (int pages) {
          setState(() {
            indexOfPages = pages;
            if(indexOfPages ==0) {
              Navigator.of(context).pushNamed('/');
            }
          }
          );
        },
        items: const[

        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label:('Page 2 '),
          ),
         BottomNavigationBarItem(
            icon: Icon(Icons.insert_comment_sharp),
            label:('Page 2 ')
          ),

      ]
      ),
    );
  }
}