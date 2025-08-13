import 'package:flutter/material.dart';

class StoringString extends StatefulWidget {
  const StoringString({super.key});

  @override
  State<StoringString> createState() => _StoringStringState();
}

class _StoringStringState extends State<StoringString> {
  String name = '';

  void initState(){
    super.initState();
    loadName();
  }
  loadName() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      name=prefs.getString('name') ?? "No Name Saved";
    });
  }
  SaveName(String name) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      prefs.setString('name', name);
     });
     loadName();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Storing String"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Name Saved:$name"),
            SizedBox(height: 25,),
            SizedBox(
              height: 60,
              width: 300,
              child: TextField(
                onChanged: (val) {
                  name = val;
                  SaveName(name);
                } ,
                decoration: InputDecoration(labelText: "Enter Name"),),
            )
          ],
        ),
      ),
    );
  }
}