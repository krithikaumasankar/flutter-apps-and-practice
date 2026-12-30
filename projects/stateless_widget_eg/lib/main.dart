import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  //const MainApp({super.key});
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
                displaytext = "JAMES";
                print(displaytext);
              },
              child: Text("Click"),
              )
          ],
          )));
  }
}
