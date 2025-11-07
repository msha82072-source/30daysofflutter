import 'package:flutter/material.dart';
class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
         child: Text("Setting",
         style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.amber),
         ),
        ),
      ),
      body: Center(
        child: Container(
          child: Column(
            children: [
              Text("Welcome to setting")
            ],
          ),
        ),
      ),
    );
  }
}