import 'package:flutter/material.dart';
class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      backgroundColor: Colors.amber[200],
      appBar: AppBar(
      
        title: Center(
         child: Text("Setting",
         
         style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
         color: Colors.black
         ),
         ), 
        ),
       
      ),
      body: Center(
        child: Container(
          child:  Center(
                child: Text(
                  "Welcome To Setting",
                  style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                ),
              ),
          ),
        ),
      
    );
  }
}