// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whms/Api/Login/LoginApi.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Models/LoginModel/LoginModel.dart';
import '../../Constant/Config.dart';
import '../../Themes/theme_manager.dart';
import '../../Widgets/customShakeTransition.dart';
import '../Dashboard/screens/Dashboard.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  Configuration configuration = Configuration();
  List<TextEditingController> mycontroller =
      List.generate(15, (i) => TextEditingController());
  final GlobalKey<FormState> formkey = GlobalKey();
  Future<SharedPreferences> pref = SharedPreferences.getInstance();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ThemeManager _themeManager = ThemeManager();
    final themeProv = Provider.of<ThemeManager>(context);
    TextTheme textThemes = Theme.of(context).textTheme;
    final theme = Theme.of(context);
    return Scaffold(
      //  backgroundColor: Color(0xFFFFFFFF),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Container(
          width: Screens.width(context),
          height:
              Screens.fullHeight(context) - MediaQuery.of(context).padding.top,
          child: Stack(
            children: [
              // Positioned(
              //   child: ClipPath(
              //     clipper: WaveClipperOne(flip: true), //reverse: true
              //     child: Container(
              //       height: Screens.padingHeight(context) * 0.3,
              //       width: Screens.width(context),
              //       decoration: BoxDecoration(
              //         gradient: LinearGradient(
              //             colors: [
              //               theme.primaryColor.withOpacity(0.1),
              //               theme.primaryColor
              //             ],
              //             begin: Alignment.topLeft,
              //             end: Alignment.bottomRight,
              //             stops: [0.0, 1.0],
              //             tileMode: TileMode.clamp),
              //       ),
              //       child: Center(),
              //     ),
              //   ),
              // ),
              // Positioned(
              //   // top: 10,
              //   child: ClipPath(
              //     clipper: WaveClipperOne(), //reverse: true
              //     child: Container(
              //       height: Screens.padingHeight(context) * 0.28,
              //       decoration: BoxDecoration(
              //         gradient: LinearGradient(
              //             colors: [
              //               theme.primaryColor,
              //               theme.primaryColor.withOpacity(0.1),
              //             ],
              //             begin: Alignment.topLeft,
              //             end: Alignment.bottomRight,
              //             stops: [0.0, 1.0],
              //             tileMode: TileMode.clamp),
              //       ),
              //       child: Center(),
              //     ),
              //   ),
              // ),
              Positioned(
               // top: Screens.padingHeight(context) * 0.3,
                // child: SingleChildScrollView(
                child: Container(
                    //  color: Colors.red,
                    width: Screens.width(context),
                    height: Screens.padingHeight(context) * 0.8,
                    padding: EdgeInsets.symmetric(
                        horizontal: Screens.width(context) * 0.02),
                    child: SingleChildScrollView(
                      child: Form(
                        key: formkey,
                        child: Column(
                          children: [
                            CustomShakeTransition(
                              duration: Duration(seconds: 2),
                              child: Container(
                              //  color: Colors.red,
                                  alignment: Alignment.centerLeft,
                                  width: Screens.width(context),
                                  height: Screens.padingHeight(context) * 0.08,
                                  child: Text(
                                    "Login Here",
                                    style: textThemes.headline4,
                                  )),
                            ),
                            CustomShakeTransition(
                              duration: Duration(seconds: 3),
                              child: Container(
                                  alignment: Alignment.centerLeft,
                                  width: Screens.width(context),
                                  height: Screens.padingHeight(context) * 0.05,
                                  child: Text(
                                    "UserCode",
                                    style: textThemes.subtitle1,
                                  )),
                            ),
                            CustomShakeTransition(
                              duration: Duration(seconds: 3),
                              child: Container(
                                width: Screens.width(context),
                                // child: Theme(
                                //   data: ThemeData(
                                //   inputDecorationTheme: InputDecorationTheme(
                                //     border:  OutlineInputBorder(
                                //         borderRadius: BorderRadius.circular(20),
                                //         borderSide: BorderSide(color: Colors.red),
                                //       ),
                                //   )
                                //   ),
                                child: TextFormField(
                                  controller: mycontroller[0],
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter Usercode";
                                    }
                                    //  else if(validatenew!.isEmpty){
                                    //     return "Invalid Check Yout Creadential";
                                    //   }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                      hintText: 'Usercode',
                                      prefixIcon: Icon(
                                        Icons.account_circle,
                                        color: theme.primaryColor,
                                      )),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.006,
                            ),
                            CustomShakeTransition(
                              duration: Duration(seconds: 3),
                              child: Container(
                                  alignment: Alignment.centerLeft,
                                  width: Screens.width(context),
                                  height: Screens.padingHeight(context) * 0.05,
                                  child: Text(
                                    "Password",
                                    style: textThemes.subtitle1,
                                  )),
                            ),
                            CustomShakeTransition(
                              duration: Duration(seconds: 3),
                              child: Container(
                                width: Screens.width(context),
                                child: TextFormField(
                                  controller: mycontroller[1],
                                  obscureText: true,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Enter Password";
                                    }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                      hintText: 'Password',
                                      prefixIcon: Icon(
                                        Icons.lock_outline,
                                        color: theme.primaryColor,
                                      ),
                                      suffixIcon: Icon(
                                        Icons.remove_red_eye_outlined,
                                        color: theme.primaryColor,
                                      )),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.02,
                            ),
                            // CustomFadeTransition(
                            //     duration: Duration(seconds: 1),
                            //     child: 
                                AnimatedContainer(
                                    duration: Duration(milliseconds: 200),
                                    width: anim == false
                                        ? Screens.width(context)
                                        : 70,
                                    curve: Curves.easeIn,
                                    height:
                                        Screens.padingHeight(context) * 0.065,
                                    child: isStretch
                                        ? buildButton()
                                        : buildSmallBtn(isdone))//),
                            // SizedBox(
                            //   height: Screens.padingHeight(context) * 0.05,
                            // ),
                            // CustomFadeTransition(
                            //   duration: Duration(seconds: 1),
                            //   child: Row(
                            //     mainAxisAlignment: MainAxisAlignment.center,
                            //     children: [
                            //       Text(
                            //         "Don't have an account? ",
                            //       ),
                            //       Text(
                            //         "Sign up here ",
                            //         style: textThemes.titleMedium?.copyWith(),
                            //       ),
                            //     ],
                            //   ),
                            // ),
                            // SizedBox(
                            //   height: Screens.padingHeight(context) * 0.02,
                            // ),
                            // CustomFadeTransition(
                            //   duration: Duration(seconds: 1),
                            //   child: Center(
                            //     child: Text(
                            //       "Forgot passward",
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    )),
              ),
              //  ),
            ],
          ),
        ),
      ),
    );
  }

  bool anim = false;
  bool loading = false;
  bool isStretch = true;
  bool isdone = false;
  checkLoginDetails() {
    if (formkey.currentState!.validate()) {
      setState(() => anim = true);
      Future.delayed(Duration(milliseconds: 190), () {
        setState(() => isStretch = false);
        callLoginApi();
      });
    }
  }

  List<LoginData> datas = [];
  callLoginApi() async {
    // print("datas.length: "+datas.length.toString());
   await LoginAPi.getData(mycontroller[0].text, mycontroller[1].text)
        .then((value) async {
      if (value.data != null && value.status == true) {
        print("value: " + value.data![0].Id.toString());
        setState(() => isdone = true);
        datas = value.data!;
        await setValues(datas);

        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => Dashboard()),
            (route) => false);
      } else if (value.data == null && value.status == false) {
        setState(() => isdone = true);
        configuration.showDialogBox(
            value.message == "No data found" ? 'Invalid Details' : 'Error',
            value.message == "No data found"
                ? 'Check your details!!..'
                : value.message,
            context);
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() => isdone = true);
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
      }
      initialState();
    });
  }

  initialState() {
    setState(() {
      isdone = false;
      isStretch = true;
      anim = false;
    });
  }

  setValues(List<LoginData> dataa) async {
    final SharedPreferences setPref = await pref;
    setPref.setString('alreadyLoggedIn', 'yes');
    print("data code222: " + dataa[0].Id.toString());
    setPref.setInt('Id', dataa[0].Id!);
    setPref.setString('Code', dataa[0].Code!);
    setPref.setString('FirstName', dataa[0].FirstName!);
    setPref.setString('Email', dataa[0].email!);
    // setPref.setString('deviceID', dataa[0].deviceID!);
  }

  Widget buildButton() => SizedBox(
        width: Screens.width(context),
        height: Screens.padingHeight(context) * 0.065,
        child: ElevatedButton(
            onPressed: () {
              checkLoginDetails();
            },
            child: Text(
              'Login',
              style: Theme.of(context)
                  .textTheme
                  .bodyText1
                  ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            )),
      );

  Widget buildSmallBtn(bool isDone) => Container(
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDone ? Colors.green : Theme.of(context).primaryColor),
        child: Center(
            child: isDone
                ? Icon(
                    Icons.done,
                    color: Colors.white,
                    size: 45,
                  )
                : CircularProgressIndicator(color: Colors.white)),
      );
  ButtonSate state = ButtonSate.init;
}

enum ButtonSate { init, loading, done }
 

   // OutlineButton(
  //       onPressed: () {
  //         setState(() => anim = true);
  //         Future.delayed(Duration(milliseconds: 290), () {
  //           setState(() => isStretch = false);
  //         });
  //         Future.delayed(Duration(milliseconds: 1000), () {
  //           setState(() => isdone = true);
  //         });
  //         Future.delayed(Duration(milliseconds: 1300), () {
  //           Navigator.push(
  //               context, MaterialPageRoute(builder: (context) => Dashboard()));
  //            setState(() {
  //           isdone = false;
  //           isStretch = true;
  //           anim = false;
  //            });
  //         });
  //       },
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  //       splashColor: Theme.of(context).primaryColor,
  //       borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
  //       child: Text(
  //         "Login",
  //         style: Theme.of(context)
  //             .textTheme
  //             .bodyText1
  //             ?.copyWith(color: Theme.of(context).primaryColor),
  //       ),
  //     );


    // setState(() => anim = true);
              // Future.delayed(Duration(milliseconds: 290), () {
              //   setState(() => isStretch = false);
              // });
              // Future.delayed(Duration(milliseconds: 1000), () {
              //   setState(() => isdone = true);
              // });
              // Future.delayed(Duration(milliseconds: 1300), () {
              //   Navigator.push(context,
              //       MaterialPageRoute(builder: (context) => Dashboard()));
              // });
              //   Future.delayed(Duration(milliseconds: 1350), () {
              //   setState(() {
              //     isdone = false;
              //     isStretch = true;
              //     anim = false;
              //   });
              // });