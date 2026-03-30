// ignore_for_file: prefer_const_constructors, unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Pages/BinTranfer/screens/BinTransfer.dart';
import 'package:whms/Pages/Login/Login.dart';
import 'package:whms/Pages/Outward/OutWardMain.dart';

import '../Pages/Dashboard/screens/Dashboard.dart';
import '../Themes/theme_manager.dart';
import 'UserDetails.dart';

class Selection {
  static List<bool> selected = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false
  ];
}
 
Drawer naviDrawer(BuildContext context,String userName,String email) {
  Future<SharedPreferences> pref = SharedPreferences.getInstance();
  final height = MediaQuery.of(context).size.height;
  final width = MediaQuery.of(context).size.width;
  final theme  = Theme.of(context);
  final themeProv = Provider.of<ThemeManager>(context);
  
  return Drawer(
    child:
        ListView(
      shrinkWrap: true,
      children: [
        UserAccountsDrawerHeader(
          currentAccountPicture: CircleAvatar(
            backgroundColor: Colors.white70,
          //  backgroundImage: AssetImage(""),
          ),
        accountEmail: Text('$email'),
          accountName: Text('$userName'),
          decoration: BoxDecoration(
            color:theme.primaryColor ,
        
          ),
        ),
        ListTile(
    
          leading: Icon(Icons.home),
          onTap: () {
            Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Dashboard()))
                .then((value) {
              Selection.selected[0] = true;
            });
          },
          title: Text(
            "DashBord",
    
          ),
        ),
        Builder(
          builder: (context) => ListTile(
            leading: Icon(Icons.contact_mail),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => OutWardMain()));
            },
            title: Text(
              "Outward",
          
            ),
          ),
        ),
        Builder(
          builder: (context) => ListTile(
            leading: Icon(Icons.drafts_sharp),
            onTap: () {
              // Navigator.pop(context);
              // Navigator.push(
              //     context, MaterialPageRoute(builder: (context) => Inwardmain()));
            },
            title: Text(
              "Inward",
          
            ),
          ),
        ),
          Builder(
          builder: (context) => ListTile(
            leading: Icon(Icons.data_exploration_outlined),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => BinTransfer()));
            },
            title: Text(
              "Bin Transfer",
          
            ),
          ),
        ),
        Builder(
          builder: (context) => ListTile(
            leading: Icon(
              Icons.logout,
            ),
            onTap: () async{
               final SharedPreferences pref2 = await pref;
                pref2.remove("alreadyLoggedIn");
              Navigator.pop(context);
            
                Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => Login()),
                    (route) => false);
            },
            title: Text(
              "LogOut",
            
            ),
          ),
        ),
        SizedBox(
          height: Screens.padingHeight(context)*0.39,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              alignment: Alignment.centerLeft,
              width: Screens.width(context)*0.5,
            //  color: Colors.red,
              child: SelectableText("${UserDetails.deviceID}",
              style:theme.textTheme.bodyText2?.copyWith(
                color: Colors.grey
              ) ,
              ),
            ),
            Container(
              alignment: Alignment.centerRight,
               width: Screens.width(context)*0.2,
            //  color: Colors.yellow,
              child: Text("3.0.2",//${Configuration.appVersionBM}
              style:theme.textTheme.bodyText2?.copyWith(
                color: Colors.grey
              ) ,
              ),
            )
          ],
        )
      //       Builder(
      //     builder: (context) => ListTile(
      //       leading:   Switch(value:  themeProv.isDarkTheme, onChanged: (v){
      //    themeProv.changeTheme();
      //  }),
      //       onTap: () {
      //         Navigator.pop(context);
      //       },
      //       title: Text(
      //         "Dark Mode",
            
      //       ),
      //     ),
     
      //   ),
     
      ],
    ),
   
  );
}
