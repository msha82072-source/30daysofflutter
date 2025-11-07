import 'package:flutter/material.dart';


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
      drawer: Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: const Color.fromARGB(255, 98, 164, 32)),
            child: Center( 
              child : Text("Main Menu", 
            style: TextStyle(color: Colors.white,
             fontSize: 20),
             ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text("Home"),
            onTap: () {
              Navigator.pushNamed(context, '/Home');

            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            onTap: () {
              Navigator.pushNamed(context, '/Setting');
            },
          ),
          
          ListTile(
            leading: Icon(Icons.arrow_back),
            title: Text("Back To Login"),
            onTap: () {
              Navigator.pushNamed(context, '/');
            },
          ),
          
          
        ],
      ),
    ),
      
    ),
    );
  }
}