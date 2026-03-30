// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import '../../Constant/Screen.dart';

class AlertDialogs extends StatefulWidget {
  const AlertDialogs({Key? key}) : super(key: key);

  @override
  State<AlertDialogs> createState() => _AlertDialogState();
}

class _AlertDialogState extends State<AlertDialogs> {
  final GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      content: Container(
        width: Screens.width(context) * 0.8,
        height: Screens.bodyheight(context) * 0.3,
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                //  height: Screens.bodyheight(context) * 0.05,
                  child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Barcode";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 5, horizontal:5),
                        hintText: 'Barcode',
                          
                      ))),
              SizedBox(
                  child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Quantity";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        hintText: 'Quantity',
                      ))),
              SizedBox(
                  child: TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Enter Reason";
                        }
                        return null;
                      },
                     // maxLines: 3,
                      decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        hintText: 'Reason',
                      ))),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Cancel"),
        ),
        TextButton(
          onPressed: () {
            validdateFields();
          },
          child: Text("Send"),
        ),
              ],
            )
            ],
            
          ),
        ),
      ),
    );
  }

  void validdateFields() {
    if(formkey.currentState!.validate()){
      print("Success");
    }
  }
}
