import 'package:flutter/material.dart';


class HomePage extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Center(
          child: Text("Resturant App",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          
        ),
          
          
        ),
      ),
      body: Center(
        child: Container(
          child: Text(
            "Welcome To My Resturant App",
            style: TextStyle(
              color: Colors.black,
              fontSize:20,
              fontWeight: FontWeight.bold,
            ),
            ),
          
        ),
      ),
      drawer: Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.deepOrangeAccent),
            child: Center( 
              child : Text("Home Page", 
            style: TextStyle(color: Colors.white,
             fontSize: 20),
             ),
            ),
          ),
          
          ListTile(
            leading: Icon(Icons.menu),
            title: Text("Menu"),
            onTap: () {
              Navigator.pushNamed(context, '/Menu');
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
          )
          
        ],
      ),
    ),
    );
  }
}

// import 'package:flutter/material.dart';

// class HomePage extends StatelessWidget {
//   final int days = 30;
//   final String name = "codepur";
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
      
//          title: Center(
//           child: Text("Catalog App"),
//         )
//       ),
//       body: Center(
//         child: Container(
//           child: Text("Welcome Dude $days of flutter by $name"),
//         ),
//       ),
//       drawer: Drawer(),
//     );
//   }
// }