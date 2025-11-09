import 'package:flutter/material.dart';
class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      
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

    );
   }
}