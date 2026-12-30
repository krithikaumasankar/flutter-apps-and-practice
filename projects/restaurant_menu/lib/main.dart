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

      appBar: AppBar(title: Text("Restaurant Menu..."),backgroundColor: Colors.redAccent,
        //centerTitle: true,
      ),

      body: ListView(

        children: [
          Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.black26)]),
            height: 90,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Chicken Noodles", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("Delicious chicken noodles with spices"),
              Text("100.05", style: TextStyle(fontWeight: FontWeight.bold)),
            ],)

        ),

          Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.black26)]),
            height: 90,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Chicken 65", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("Delicious chicken 65 with spices"),
              Text("70.05", style: TextStyle(fontWeight: FontWeight.bold)),
            ],)

        ),

        Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.black26)]),
            height: 90,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Chocolate Cake", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("Rich and moist chocolate cake"),
              Text("85.58", style: TextStyle(fontWeight: FontWeight.bold)),
            ],)

      ),

      ],

      )

    )
    );
  }
}



//scaffold -> appbar,body,footer