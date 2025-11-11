import 'package:flutter/material.dart';
import 'package:flutter_catalog/pages/login_page.dart';
import 'package:flutter_catalog/pages/new_page.dart';
import 'package:flutter_catalog/pages/setting_page.dart';
import 'package:flutter_catalog/utils/routes.dart';
import 'package:flutter_catalog/widgets/theme.dart';


import 'pages/home_page.dart';

void main(){
  runApp(MyApp());
  
}
 class MyApp extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
        themeMode: ThemeMode.light,
        theme: MyTheme.lightTheme(context),
        darkTheme: MyTheme.DarkTheme(context),
        
        debugShowCheckedModeBanner: false,
       
        initialRoute: "/Homepage",
        routes: {
          "/": (context) =>LoginPage(),
         "/Home": (context) =>HomePage(),
          "/login": (context) =>LoginPage(),
          "/Menu": (context) =>NewPage(),
          "/Setting":(context) =>SettingPage(),
          
        },
     );
   }
 }
 