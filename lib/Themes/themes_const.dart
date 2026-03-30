// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

import '../Color/colorpalates.dart';
import '../Constant/Screen.dart';
import '../color/colorGenarator.dart';

const colorPrimary = Color(0xFF1c305d);
const colorAccent = Color(0xFF1c305d);
//LIGHT
// ThemeData lightTheme = newMethod();

ThemeData lightTheme(BuildContext context) {
  return ThemeData(
  brightness: Brightness.light,
  primaryColor: Palettes.primary3,
  //primaryColorLight: colorPrimary,
  primarySwatch: generateMaterialColor(Palettes.primary3),//Palettes.primary Palettes.primary3

  appBarTheme: AppBarTheme(
    backgroundColor: Palettes.primary3,
    //  foregroundColor: Colors.red,
  ),

  floatingActionButtonTheme:
      FloatingActionButtonThemeData(backgroundColor: colorAccent),

  elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
          padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
              EdgeInsets.symmetric(vertical: 10, horizontal: 10)),
          shape: MaterialStateProperty.all<OutlinedBorder>(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0))),
          backgroundColor: MaterialStateProperty.all<Color>(
              Palettes.primary3.withOpacity(1)),
               textStyle: MaterialStateProperty.all<TextStyle>(
            TextStyle(color: Colors.white,fontFamily: 'Segoe'))
              )),

  textTheme: TextTheme(
    headline3: TextStyle(fontFamily: 'Segoe'),
    headline1: TextStyle(fontFamily: 'Segoe'),
    headline2: TextStyle(fontFamily: 'Segoe'),
    headline4: TextStyle(fontFamily: 'Segoe'),
    headline5: TextStyle(fontFamily: 'Segoe'),
    headline6: TextStyle(fontFamily: 'Segoe'),
    bodyText1: TextStyle(fontFamily: 'Segoe',),
    bodyText2: TextStyle(fontFamily: 'Segoe'),
    subtitle1: TextStyle(fontFamily: 'Segoe'),
    subtitle2: TextStyle(fontFamily: 'Segoe'),
  ),

  inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Palettes.primary3
          ),
          ),
          enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: Palettes.primary3
          ),
          ),
     // filled: true,
    //  fillColor: colorPrimary.withOpacity(0.1)
      ),

      iconTheme: IconThemeData(
        color: Colors.white
      ),

     // primaryIconTheme: IconThemeData(color: Colors.white)
      
);
}


//DARK
ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primarySwatch: generateMaterialColor(Palettes.primarydark),
  primaryColorDark: colorPrimary,//generateMaterialColor(Palette.primary),
  primaryColor:colorPrimary ,
  appBarTheme: AppBarTheme(
    backgroundColor: colorPrimary,
    // foregroundColor: Colors.red,
  ),
  floatingActionButtonTheme:
      FloatingActionButtonThemeData(backgroundColor: colorPrimary),

  elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
          padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
              EdgeInsets.symmetric(
            vertical: 10,
          ) //horizontal: 30
              ),
          shape: MaterialStateProperty.all<OutlinedBorder>(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0))),
          backgroundColor: MaterialStateProperty.all<Color>(colorPrimary),
          foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
          // overlayColor:  MaterialStateProperty.all<Color>(Colors.black26),
          textStyle: MaterialStateProperty.all<TextStyle>(
              TextStyle(color: Colors.white,fontFamily: 'Segoe')))),
  textTheme: TextTheme(
    headline3: TextStyle(fontFamily: 'Segoe'),
    headline1: TextStyle(fontFamily: 'Segoe'),
    headline2: TextStyle(fontFamily: 'Segoe'),
    headline4: TextStyle(fontFamily: 'Segoe'),
    headline5: TextStyle(fontFamily: 'Segoe'),
    headline6: TextStyle(fontFamily: 'Segoe'),
    bodyText1: TextStyle(fontFamily: 'Segoe'),
    bodyText2: TextStyle(fontFamily: 'Segoe'),
    subtitle1: TextStyle(fontFamily: 'Segoe'),
    subtitle2: TextStyle(fontFamily: 'Segoe'),
  ),
  
  // inputDecorationTheme: InputDecorationTheme(
  //     border: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
  //     filled: true,
  //     fillColor: Color(0xFF748DDA).withOpacity(0.3)),
    inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: colorPrimary
            ),
            
            ),
            enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: colorPrimary
            ),
            ),
       // filled: true,
      //  fillColor: colorPrimary.withOpacity(0.1)
        ),
 
  switchTheme: SwitchThemeData(
      trackColor: MaterialStateProperty.all<Color>(Colors.grey),
      thumbColor: MaterialStateProperty.all<Color>(Colors.white)),
 
  primaryIconTheme: IconThemeData(color: Colors.amber),
 
    iconTheme: IconThemeData(
          color: Colors.white
        )
);
