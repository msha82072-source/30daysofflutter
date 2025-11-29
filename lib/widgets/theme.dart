import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTheme{
  static ThemeData lightTheme(BuildContext context) => ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: GoogleFonts.poppins().fontFamily,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0.0,
          iconTheme: IconThemeData(color: Colors.black),
        ),
      );
      static ThemeData DarkTheme(BuildContext context) => ThemeData(
       
          brightness: Brightness.dark,
        );
    //colors
    static Color creamcolor = Color(0xfff5f5f5);
    static Color darkblueishColor = Color(0xff403b58);
    }