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
   
  String displaytext = "JOHN";

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Change Hi to Bye ')
          ),
          body: Column(children: [
            Text(displaytext),
            MaterialButton(
              color: Colors.blue,
              onPressed: (){
                
                setState(() {
                  displaytext = "JAMES";
                });
                
              },
              child: Text("Click"),
              )
          ],
          )));
  }
}