import 'package:flutter/material.dart';
import 'package:flutter_catalog/pages/cart_page.dart';
import 'package:flutter_catalog/pages/login_page.dart';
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
         MyRoutes.HomeRoute: (context) =>HomePage(),
          MyRoutes.LoginRoute: (context) =>LoginPage(),
          MyRoutes.CartRoute: (context) =>CartPage(),
          
        },
     );
   }
 }
 