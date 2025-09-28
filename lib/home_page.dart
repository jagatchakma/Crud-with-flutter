import 'package:flutter/material.dart';
import 'package:md_tast_front/create.dart';
import 'package:md_tast_front/read.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
      ),
      body: Column(
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> Create()));
          }, child: const Text("CREATE")),
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => Read()));
          }, child: const Text("READ")),
          ElevatedButton(onPressed: (){}, child: const Text("UPDATE")),
          ElevatedButton(onPressed: (){}, child: const Text("DELETE")),
        ],
      )
    );
  }
}
