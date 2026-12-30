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

      appBar: AppBar(title: Text("Contact List..."),backgroundColor: Colors.lightBlue,
        //centerTitle: true,
      ),

      body: ListView(

        children: [
          Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.purple)]),
            height: 70,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Kavya", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("9876543211"),
            ],)

        ),

          Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.purple)]),
            height: 70,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Hema", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("9876542211"),
            ],)

        ),

        Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.purple)]),
            height: 70,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Uma", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("9874443211"),
            ],)

        ),

        Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.purple)]),
            height: 70,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Krithika", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("9874444311"),
            ],)

        ),

        Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 20,
            offset: Offset(0, 5),
            color: Colors.purple)]),
            height: 70,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Sankar", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("9122334455"),
            ],)
        ),

        Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.purple)]),
            height: 70,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Suriya", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("9874444211"),
            ],)
        ),

        Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.purple)]),
            height: 70,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Prakash", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("9474443211"),
            ],)

        ),

        Container(

            decoration: BoxDecoration(color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(spreadRadius: 2, blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.purple)]),
            height: 70,
            width: double.infinity,
            margin: EdgeInsets.all(10),   //for creating space outside of the container
            padding: EdgeInsets.all(10),  //for creating space inside of the container


            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Rajesh", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("9874445211"),
            ],)

        ),

      ],

      )

    )
    );
  }
}



//scaffold -> appbar,body,footer