import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final imageUrl ="data:image/jpeg;base64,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";
    return Drawer(
      
      child: Container(
        color: Colors.deepPurple,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
            padding: EdgeInsets.zero,
            child: UserAccountsDrawerHeader(
                margin: EdgeInsets.zero,
                decoration: BoxDecoration(color: Colors.deepPurple),
                accountName: Text("Shahbaz Farooqui"), 
                accountEmail: Text("msha34355@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  
                  backgroundImage: NetworkImage(imageUrl),
                ),
             ),
           ),
           ListTile(
            leading: Icon(
            CupertinoIcons.profile_circled,
            color: Colors.white,
            ),
            title: Text("Profile",
            style: TextStyle(
              color: Colors.white,
            ),
            ),
           ),
           ListTile(
            leading: Icon(
            CupertinoIcons.home,
            color: Colors.white,
            ),
            title: Text("Home",
            style: TextStyle(
              color: Colors.white,
            ),
            ),
           ),
           ListTile(
            leading: Icon(
            CupertinoIcons.mail,
            color: Colors.white,
            ),
            title: Text("Mail",
            style: TextStyle(
              color: Colors.white,
            ),
            ),
           ),
          ],
        ),
      ),
      

    );
  }
}