import 'package:flutter/material.dart';
import 'package:flutter_catalog/widgets/Menu_drawer.dart';


class NewPage extends StatelessWidget {
  const NewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 61, 160, 3),
        title: Center(
          child: Text("Menu",
          style: TextStyle(
            color: Colors.black,
          )),
        ),
      ),
      body: Center(
        child: Container(
          child: Text("Welcome To Menu",
          
          style: TextStyle(
                color: const Color.fromARGB(255, 18, 0, 0),
                fontSize:25,
                fontWeight: FontWeight.bold,
              ),
          ),
        ),
      ),
    
      backgroundColor: const Color.fromARGB(255, 185, 221, 178),
      drawer:MenuDrawer(),
      
    ),
    );
  }
}