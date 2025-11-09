import 'package:flutter/material.dart';
import 'package:flutter_catalog/widgets/drawer.dart';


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
      drawer:MyDrawer(),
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