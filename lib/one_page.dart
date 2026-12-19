import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

int indexOfPages = 0;

class OnePage extends StatefulWidget {
  const OnePage({super.key});

  @override
  State<OnePage> createState() => _OnePageState();
}

class _OnePageState extends State<OnePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text('Page 1', style: TextStyle ( color: Colors.white,),
        ),
       
      ),
      body:Center( 
        child:ElevatedButton(
          onPressed: () {
            Navigator.of(context).pushNamed('/twoPage', arguments: 'Teste')//pushReplacementNamed('/twoPage', arguments: 'Teste')//arguments serve para passar argumentos atraves da rota
            .then((value) => print(value), );  //pegando um valor quando navegamos
            
          },
            child: Text('Ir para segunda page')
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexOfPages,
        onTap: (int pages) {

          setState(() {
            indexOfPages = pages;
             
             if(indexOfPages ==1) {
              Navigator.of(context).pushNamed('/twoPage', arguments: 'Teste');
             };
          

          });
          
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label:('Home'),
          
            ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insert_comment_sharp),
            label:('Page 2 ')
          ),
      ]),
    );
  }
}