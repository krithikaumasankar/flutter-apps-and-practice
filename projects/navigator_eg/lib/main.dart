import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MaterialApp(
    home: MainPage()
  ));
}


class MainPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Main Page"),),
      body: MaterialButton(onPressed:   (){

        Navigator.push(context, MaterialPageRoute(builder: (context)=> SecondPage("Hello World..","hi ellarukum")));

      },
      color: Colors.green,
      child: Text("Go to Second Page"),
      )
    );
  }
}

class SecondPage extends StatefulWidget{

  String label = "";
  String label2 = "";

  SecondPage(this.label,this.label2);

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Second Page.."),backgroundColor: Colors.greenAccent,),
      body: Center(child: Column(
        children: [
          Text(widget.label),
          Text(widget.label2),

          MaterialButton(
            color: Colors.red,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Go Back (POP)"))
        ]
      ))
    );
  }
}
