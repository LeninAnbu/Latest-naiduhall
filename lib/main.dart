// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, unnecessary_string_interpolations

import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:ui';
import 'package:connectivity/connectivity.dart';
import 'package:dart_ping/dart_ping.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whms/Api/VersionApi/VersionGetApi.dart';
import 'package:whms/Controller/StockAuditController.dart/StockAuditController.dart';
import 'package:whms/DB/DBHelper.dart';
import 'package:whms/Pages/AlertDialog/AlertDialog.dart';
import 'Api/UserIDAPi/CheckDeviceID.dart';
import 'Constant/Config.dart';
import 'Constant/Screen.dart';
import 'Constant/UserDetails.dart';
import 'DB/DBModel/StockAudit.dart/StockAuditDataModelDB.dart';
import 'Pages/Dashboard/screens/Dashboard.dart';
import 'Pages/Login/Login.dart';
import 'Themes/theme_manager.dart';
import 'Themes/themes_const.dart';
import 'Widgets/customprogressbar.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_background_service_android/flutter_background_service_android.dart';

Configuration configuration = Configuration();
  DBHelper dbHelper = DBHelper();
  
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await  dbHelper.createDB();
 //  await initializeService();
  runApp(const MyApp());
}

Future<void> initializeService() async {
  final service = FlutterBackgroundService();
  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: onStart,

      autoStart: true,
      isForegroundMode: true,
    ),
    iosConfiguration: IosConfiguration(
      autoStart: true,

      onForeground: onStart,

      onBackground: onIosBackground,
    ),
  );
  service.startService();
}

bool onIosBackground(ServiceInstance service) {
  WidgetsFlutterBinding.ensureInitialized();
  print('FLUTTER BACKGROUND FETCH');
  return true;
}

void onStart(ServiceInstance service) async {
  DartPluginRegistrant.ensureInitialized();

  SharedPreferences preferences = await SharedPreferences.getInstance();
  await preferences.setString("hello", "world");

  if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });

    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
    });
  }

  service.on('stopService').listen((event) {
    service.stopSelf();
  });

  timePeriod(service);

}

  
void timePeriod(ServiceInstance service) {
  Timer.periodic(const Duration(seconds: 15), (timer) async {

    if (service is AndroidServiceInstance) {
      service.setForegroundNotificationInfo(
        title: "My App Service",
        content: "Updated at ${DateTime.now()}",
      );
    }

    getTimeMS();
    String? device;

    service.invoke(
      'update',
      {
        "current_date": DateTime.now().toIso8601String(),
        "device": device,
      },
    );
  });
}

  getTimeMS()async{
    List<NetworkMonitorData> netMonT = [];
      final ping = Ping('192.168.14.18', count: 5);
  ping.stream.listen((event) {

  //print("decode toJson: "+json.decode(event.toJson().toString()).toString());
 var data = json.decode(event.toJson());
 if(data['response'] !=null){
 var time = data['response'];
  netMonT.add(NetworkMonitorData(
    dateTime: configuration.currentDate(), 
    timeMS: time['time'].toString()));
    dbHelper.insertTimeMS(netMonT);
 }});}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeManager()),
          ChangeNotifierProvider(create: (_) => StockAuditController()),

        ],
        child: Consumer<ThemeManager>(
            builder: (BuildContext context, themes, Widget? child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'WMS',
            theme: lightTheme(context), //lightTheme,
            // darkTheme: darkTheme,
            // themeMode: themes.isDarkTheme ? ThemeMode.dark : ThemeMode.light,
            //(_themeManager.isDarkTheme == true)?ThemeMode.dark : ThemeMode.light, // ThemeMode.system,
            home: const MyHomePage(),
            //   ),
            // ),
          );
        }));
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    Key? key,
  }) : super(key: key);
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
//ThemeManager _themeManager = ThemeManager();

class _MyHomePageState extends State<MyHomePage> {
  Configuration configuration = Configuration();
  bool noInternet = false;
  StreamSubscription? subscription;

  @override
  void initState() {
    configuration.getDeviceID().then((valu) {
      //  print("deviceID:22222 "+valu);
      setValues(valu);
      //  setValues("810e61762b172415");
      // connectivityAlert(valu);
      // showConnection();
    });
  }

  setValues(String val)async {
    final SharedPreferences setPref = await pref;
    UserDetails.deviceID = val;
     setPref.setString('deviceID', val);
    // print("device Code: " + setPref.getString("deviceID").toString());

   await callVersionApi();
  }

  callVersionApi() async{
   await VersionAPi.getData().then((value) {
      if (value.data != null && value.status == true) {
        if (value.data!.length > 0) {
          if (value.data![0].version == Configuration.appVersion) {
           //  print("version: "+value.data![0].version .toString());
            // Future.delayed(Duration(milliseconds: 100),(){
            log("going to user check");
            checkUserIDApi();
            //  });
          } else if (value.data![0].version != Configuration.appVersion) {
            updateDialog(value.data![0].content.toString(),
                value.data![0].url.toString());
          }
        }
      } else if (value.data == null && value.status == false) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox("Error", value.message.toString(), context);
        Future.delayed(Duration(milliseconds: 1000), () {
          Navigator.pop(context);
        });
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        //  print("dddddd"+value.message);
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
        Future.delayed(Duration(milliseconds: 1000), () {
          Navigator.pop(context);
        });
      }
    });
  }

  checkUserIDApi() {
    CheckDeviceIDAPi.getData(UserDetails.deviceID).then((value) {
      print(UserDetails.deviceID);
      if (value.data != null && value.status == true) {
        //  print("value: "+value.data![0].Id.toString());
        setState(() {
          isloading = false;
        });
        checkAlreadyLoggedIn();
      } else if (value.data == null && value.status == false) {
        setState(() {
          isloading = false;
        });
        configuration.snackBarRegister(
            context, "You are not register!!..", UserDetails.deviceID);
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        // print("dddddd"+value.message);
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
        Future.delayed(Duration(milliseconds: 1500), () {
          Navigator.pop(context);
        });
      }
    });
  }

  String? alreadyLoggedIn;
  checkAlreadyLoggedIn() async {
    SharedPreferences preff = await SharedPreferences.getInstance();
    alreadyLoggedIn = preff.getString("alreadyLoggedIn");
    //  print("alreadyLoggedIn: "+alreadyLoggedIn.toString());
    if (alreadyLoggedIn == null) {
      //   Navigator.push(context,MaterialPageRoute(builder: (context) => Login()));
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => Login()), (route) => false);
    } else if (alreadyLoggedIn != null || alreadyLoggedIn == 'yes') {
      //  Navigator.push(context,MaterialPageRoute(builder: (context) => Dashboard()));

      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => Dashboard()),
          (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textThemes = Theme.of(context).textTheme;
    bool isdarks = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.only(
              top: Screens.padingHeight(context) * 0.005,
              bottom: Screens.padingHeight(context) * 0.005,
              left: Screens.width(context) * 0.02,
              right: Screens.width(context) * 0.02),
          decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [
                  theme.primaryColor.withOpacity(0.2),
                  theme.primaryColor
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [0.0, 1.0],
                tileMode: TileMode.clamp),
          ),
          width: Screens.width(context),
          height: Screens.fullHeight(context),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              SizedBox(
                height: Screens.padingHeight(context) * 0.05,
              ),
             // Zoom(
                //  duration: Duration(milliseconds: 1000),
               // child: 
                Container(
                  width: Screens.width(context) * 0.6,
                  height: Screens.padingHeight(context) * 0.4,
                  padding: EdgeInsets.all(Screens.padingHeight(context) * 0.03),
                  decoration: BoxDecoration(
                      color: Color(
                          0xFFA2EAF3), // theme.primaryColor.withOpacity(0.6),
                      shape: BoxShape.circle),
                  child: Container(
                    padding:
                        EdgeInsets.all(Screens.padingHeight(context) * 0.025),
                    width: Screens.width(context) * 0.45,
                    height: Screens.padingHeight(context) * 0.2,
                    decoration: BoxDecoration(
                        color: Color(
                            0xFF94E7F1), //theme.primaryColor.withOpacity(0.1),
                        shape: BoxShape.circle),
                   // child:
                    //  Container(
                    //   padding:
                    //       EdgeInsets.all(Screens.padingHeight(context) * 0.03),
                    //   width: Screens.width(context) * 0.45,
                    //   height: Screens.padingHeight(context) * 0.2,
                    //   decoration: BoxDecoration(
                    //       color: Color(
                    //           0xFF84DFEA), //theme.primaryColor.withOpacity(0.1),
                    //       shape: BoxShape.circle),
                      child: CircleAvatar(
                        radius: Screens.padingHeight(context) * 0.4,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/bnr.png'),
                      ),
                  //  ),
                  ),
                ),
            //  ),
              // SizedBox(
              //   height: Screens.padingHeight(context) * 0.15,
              // ),
              Visibility(
                visible: isloading,
                child:
                // CustomFadeTransition(
                //  duration: Duration(milliseconds: 1200),
                 // child: 
                  CustomLoadingIndicator(
                    loading: true,
                    size: Screens.padingHeight(context) * 0.055,
                    lodingcolor: Colors.white,
                  ),
               // ),
              ),
              // SizedBox(
              //   height:isloading==false? Screens.padingHeight(context) * 0.1: Screens.padingHeight(context) * 0.05,
              // ),
              // CustomFadeTransition(
              //   duration: Duration(milliseconds: 1300),
              //   child: 
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      alignment: Alignment.centerLeft,
                      width: Screens.width(context) * 0.6,
                      //    color: Colors.red,
                      child: InkWell(
                        onTap: () {
                          showDialog<dynamic>(
                              context: context,
                              builder: (_) {
                                return AlertDialogs();
                              });
                        },
                        child: Text(
                          'www.Buson.in',
                          style: textThemes.bodyText2?.copyWith(
                              //  fontSize: Screens.padingHeight(context)*0.03
                              ),
                        ),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerRight,
                      width: Screens.width(context) * 0.3,
                      // color: Colors.white,
                      child: Text(
                        '${Configuration.appVersionBM}',
                        style: textThemes.bodyText2?.copyWith(
                            //   fontSize: Screens.padingHeight(context)*0.03
                        ),
                      ),
                    )
                  ],
                //),
              )
            ],
          ),
        ),
      ),
    );
  }

  bool isloading = true;

  ///auto update
  Future<SharedPreferences> pref = SharedPreferences.getInstance();
  Future<void> updateDialog(String content, String url) {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return WillPopScope(
              onWillPop: dialogBackBun,
              child: AlertDialog(
                //content:
                title: Text("Update is Available!!"),
                content: Container(
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [Text(content.toString())])),
                actions: <Widget>[
                  TextButton(
                      onPressed: () {
                        //  Navigator.of(context).pop();
                        // Navigator.of(context).pop(true);
                        exit(0);
                      },
                      child: Text(
                        "No",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      style: TextButton.styleFrom(foregroundColor: Colors.red)),
                  TextButton(
                      onPressed: () async {
                        final SharedPreferences pref2 = await pref;
                        pref2.remove("alreadyLoggedIn");
                        setState(() {
                          _launchInBrowser(url);
                        });
                      },
                      child: Text(
                        "Yes",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ))
                ],
              ),
            );
          });
        });
  }

  Future<void> _launchInBrowser(String url) async {
    if (await canLaunch(url)) {
      await launch(
        url,
        forceSafariVC: false,
        forceWebView: false,
        headers: <String, String>{'my_header_key': 'my_header_value'},
      );
    } else {
      throw 'Could not launch $url';
    }
  }

  DateTime? currentBackPressTime;
  Future<bool> dialogBackBun() {
    //if is not work check material app is on the code
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 1)) {
      setState(() {
        currentBackPressTime = now;
      });
      //  print("object");
      return Future.value(false);
    }
    // print("objectqqqqq");
    return Future.value(false);
  }

  connectivityAlert(String valu) {
    subscription = Connectivity().onConnectivityChanged.listen((event) {
      final hasInternet = event != ConnectivityResult.none;
      if (hasInternet == true) {
        setState(() {
          noInternet = false;
          isloading = true;
          ScaffoldMessenger.of(context).removeCurrentSnackBar();
          setValues(valu);
        });
      } else {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            "Error", "You have no internet please check!!..", context);
      }
    });
  }

  void showConnection() async {
    final result = await Connectivity().checkConnectivity();
    final hasInternet = result != ConnectivityResult.none;
    if (hasInternet == false) {
      setState(() {
        noInternet = true;
        isloading = false;
      });

      configuration.showDialogBox(
          "Error", "You have no internet please check!!..", context);
    } else {
      setState(() {
        noInternet = false;
        isloading = true;
      });
    }
  }
}


///=

//ThemeManager _themeManager = ThemeManager();

// class MyApp extends StatefulWidget {
//   const MyApp({Key? key, }) : super(key: key);
//   @override
//   State<MyApp> createState() => HomePageState();
// }
// class HomePageState extends State<MyApp> {
//    @override
//   void initState() {
//     // TODO: implement initState
//   //  _themeManager.addListener(themeListener);
//     super.initState();
//   }
//   themeListener(){
//     if(mounted){
//       setState(() {

//       });
//     }
//   }
//   @override
//   void dispose() {
//     // TODO: implement dispose
//   //  _themeManager.removeListener(themeListener);
//     super.dispose();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_)=>ThemeManager()),
//       ],
//       child: Consumer<ThemeManager>(

//         builder: (BuildContext context,  themes, Widget? child) => MaterialApp(
//           debugShowCheckedModeBanner: false,
//           title: 'Flutter Demo',
//           theme:lightTheme,
//           darkTheme: darkTheme,
//           themeMode:(themes.isDarkTheme == true)?ThemeMode.dark : ThemeMode.light ,
//           //(_themeManager.isDarkTheme == true)?ThemeMode.dark : ThemeMode.light, // ThemeMode.system,
//           home: const MyHomePage(),
//         ),
//       ),
//     );
//   }
// }
