import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
 
  @override
  State<StatefulWidget> createState(){
    return MainAppState();
  }
}

class MainAppState extends State<MainApp>{
   
  //String displaytext = "JOHN";
  List<String> fruit = ["Apple","Mango","Orange"];

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('ListView Builder')
          ),
          body: ListView.builder(

            itemCount: fruit.length,
            itemBuilder: (context, index){
              return Text(fruit[index]);
            }
            
            )));
  }
}