// ignore_for_file: avoid_unnecessary_containers, prefer_const_literals_to_create_immutables, require_trailing_commas, prefer_single_quotes, prefer_const_constructors, file_names

import 'package:flutter/material.dart';

import 'Screen.dart';

AppBar appBar(BuildContext context, String title,Color col) {
  final theme = Theme.of(context);
  return AppBar(
    automaticallyImplyLeading: false,
      backgroundColor: theme.primaryColor,//theme.primaryColor,col,
      title:
       StatefulBuilder(
        builder: (context, setState) => Container(
          child: Row(
            children: [
              Container(
               // color: Colors.red,
                width: Screens.width(context) * 0.9,
                alignment: Alignment.center,
                child: Text(
                  title,
                  style: TextStyle(
                      fontSize: title.length > 10
                          ? Screens.width(context) * 0.04
                          : Screens.width(context) * 0.045,
                      color: Colors.white,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      )
      );
}
