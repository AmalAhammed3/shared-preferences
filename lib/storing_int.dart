import 'package:flutter/material.dart';

class StoringInt extends StatefulWidget {
  const StoringInt({super.key});

  @override
  State<StoringInt> createState() => _StoringIntState();
}

class _StoringIntState extends State<StoringInt> {
  int _count = 0;

  void initState(){
    super.initState();
    loadCounter();
  }

  loadCounter() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _count = prefs.getInt('count',_count) ?? 0;
    });
  }
  IncrementCounter() async{ 
   SharedPreferences prefs = await SharedPreferences.getInstance();
   setState(() {
     prefs.SetInt('count',_count);
   });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shared preference example"),
        backgroundColor: Colors.blue,
      ),   
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Counter value:0"),
            ElevatedButton(onPressed: (){}, child: Text("Increment counter")),
          ],
        ),
      ),
      

      
      
      
    );
  }
}