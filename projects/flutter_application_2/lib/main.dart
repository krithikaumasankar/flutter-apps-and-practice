import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Container(
            height: 200,
            width: 250,
            //alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.blue
            ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,  //start,center,end
            crossAxisAlignment: CrossAxisAlignment.center, //start,center,end
            children:[
               Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.pink
            ),
            padding: EdgeInsets.all(10),
            child: Text('Hello World!'),
          ),
           Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.pink
            ),
            padding: EdgeInsets.all(10),
            child: Text('Hello World!'),
          ),
          ],
          ),
        ),
      )
      ),
    );
  }
}