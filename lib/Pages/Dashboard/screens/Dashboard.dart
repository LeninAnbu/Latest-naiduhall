// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_string_interpolations

import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:dart_ping/dart_ping.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whms/Api/DashboardApi/DashBoardApi.dart';
import 'package:whms/Api/InwardApi/InwardListApi.dart';
import 'package:whms/Api/MobileConfigField/MobileConfigApi.dart';
import 'package:whms/Api/Outward/OutwardListApi.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/NavigationDrawer.dart';
import 'package:whms/DB/DBHelper.dart';
import 'package:whms/Models/DahsBoardModel/DashBoardApi.dart';
import 'package:whms/Models/InwardModel/InwardListModel.dart';
import 'package:whms/Models/MobileConfigApiModel/MobileConfigModel.dart';
import 'package:whms/Models/OutwardModel/OutwardListModel.dart';
import 'package:whms/Pages/Inward/screens/DetailsInwardNew.dart';
import 'package:whms/Pages/Outward/OutWardMain.dart';
import 'package:whms/Pages/Outward/OutWardDetails.dart';
import 'package:whms/Pages/PickSlip/Screens/PickSlipMain.dart';
import 'package:whms/Themes/theme_manager.dart';
import '../../../Color/colorpalates.dart';
import '../../../Constant/Screen.dart';
import '../../../Constant/UserDetails.dart';
import '../../../DB/DBModel/StockAudit.dart/StockAuditDataModelDB.dart';
import '../../../Models/demo.dart';
import '../../BinTransferIn/Screens/BinTransferIn.dart';
import '../../BinTransferOut/Screens/BintansferOut.dart';
import '../../Inward/screens/InwardMain.dart';
import '../../StockAudit/Screens/StockAuditList.dart';
import '../widgets/RoundedContainers.dart';
import '../widgets/TextContainers.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({Key? key}) : super(key: key);

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  Configuration configuration = Configuration();
  ThemeManager themeManager = ThemeManager();
  DBHelper dbHelper = DBHelper();
   Timer? timer;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAllValues();
  //timer = Timer.periodic(Duration(seconds: 15), (Timer t) => getTimeMS());
  }



    int add=0;
  Future<SharedPreferences> pref = SharedPreferences.getInstance();
  getAllValues()async{
     final SharedPreferences getPref = await pref;
     UserDetails.Email = getPref.getString('Email')!;
     UserDetails.FirstName = getPref.getString('FirstName')!;
     UserDetails.Id =  getPref.getInt('Id')!.toString();
     UserDetails.deviceID = getPref.getString('deviceID')!;
     UserDetails.userCode = getPref.getString('Code')!;
     print(" UserDetails.deviceID dashboard: "+ UserDetails.deviceID );
    callConfigApi();
   // checkAllDataGot();
   // callInOutListApi();
  }
  List<MobileConfigData> configData = [];
  List<OutwardListData> outWarddata = [];
  List<InwardListData> inWarddata = [];
  List<OutInListData> dashboardData=[];
List<FirstContainer> values1 = [];

  callConfigApi()async{
  await MobileConfigAPi.getData().then((value) {
         if (value.data != null && value.status == true) {
        print("In_BatchCode_Camera: " + value.data![0].In_BatchCode_Camera .toString());
          configData = value.data!;         
          DetailsInwardNewState.configData = configData;
           DetailsOutwardState.configData = configData;
       
      } else if (value.data == null && value.status == false) {
        setState(() {
            isloading = false;
        });
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
            isloading = false;
        });
      }
    });

    //

  await   InwardListAPi.getData( UserDetails.deviceID).then((value) {
      if (value.data != null && value.status == true) {
           print("InwardListAPi InwardListAPi: ");
         print("add $add");
           inWarddata = value.data!;
          values1.add(FirstContainer(values: inWarddata.length.toString(),names: "Inward"));      
      } else if (value.data == null && value.status == false) {
        setState(() {
            isloading = false;
        });
       
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
            isloading = false;
        });
      }
    });


    await     OutwardListAPi.getData(UserDetails.deviceID).then((value) {
      if (value.data != null && value.status == true) {
        // print("value id: " + value.data![0].Id.toString());
         outWarddata = value.data!;
          values1.add(FirstContainer(values: outWarddata.length.toString(),names: "Outward"),);
           values1.add(FirstContainer(values: "20",names: "Bintransfer"));
           log("OutwardListAPi OutwardListAPi: ");
           setState(() {
              isloading = false;
              });        
      } else if (value.data == null && value.status == false) {
        setState(() {
            isloading = false;
        });
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
            isloading = false;
        });
      }
    });
  }
 
  // callInOutListApi(){
  //   OutInListAPi.getData().then((value){
  //     if (value.data != null && value.status == true) {
  //     //  print("Type Type: " + value.data![0].Type .toString());
  //       /// int checkallDataGet =   checkAllDataGot();
  //         dashboardData = value.data!;
  //          print("OutInListAPi OutInListAPi: ");
        
  //        print("add $add");
  //        add = add+1;
  //       if(add == 4){
  //          setState(() {
  //             isloading = false;
  //             });
  //      }
  //        setState(() {});
  //     } else if (value.data == null && value.status == false) {
  //       setState(() {
  //           isloading = false;
  //       });
  //       // configuration.showDialogBox(
  //       //     value.message, value.message.toString(), context);
  //     } else if (value.error != null &&
  //         value.message == 'Error' &&
  //         value.status == null) {
  //       setState(() {
  //           isloading = false;
  //       });
  //       // configuration.showDialogBox(
  //       //     value.message, value.error.toString(), context);
  //     }
  //   });
  // }
  bool isloading = true;
  
  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    bool darkMode = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
        // backgroundColor: Color(0xFFFFFFFF),
        drawer: naviDrawer(context, UserDetails.FirstName , UserDetails.Email),
        body: Stack(
          children: [
            CustomScrollView(
              slivers: [
                SliverAppBar(
                  automaticallyImplyLeading: false,
                  backgroundColor: themes.primaryColor,
                  pinned: true,
                  expandedHeight: Screens.padingHeight(context) * 0.2,
                  flexibleSpace: FlexibleSpaceBar(
                    background:
                        Image.asset(
                      'assets/apb.jpg',
                      fit: BoxFit.fill,
                      colorBlendMode: BlendMode.darken,
                      color: Colors.black54,
                    ),
                    title: Text(
                      "Dashboard",
                      style: themes.textTheme.headline6?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    centerTitle: true,
                  ),
                  // leading: Icon(
                  //   Icons.menu,
                  //   color: Colors.white,
                  // ),
                  // actions: [Icon(Icons.account_circle,color: Colors.white)],
                ),
                //   buildContainersMAIN(themes),
                buildContainers(themes),
                buildContainers2(themes, darkMode),
               // titleContainer(themes),
               // buildListView(themes)
              ],
            ),
            SafeArea(child: Visibility(
              visible: isloading,
              child: Container(
                width:Screens.width(context),
                height: Screens.padingHeight(context),
                color: Colors.white,
                child: Center(child: CircularProgressIndicator()),
              )))
          ],
        ));
  }

  Widget buildContainers(ThemeData themes) => SliverToBoxAdapter(//menuss--
          child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: Padding(
          padding: EdgeInsets.only(
            left: Screens.width(context) * 0.015,
            right: Screens.width(context) * 0.015,
            top: Screens.padingHeight(context) * 0.005,
            bottom: Screens.padingHeight(context) * 0.005,
          ),
          child: GridView.builder(
            // scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, crossAxisSpacing: 5, mainAxisSpacing: 5),
            itemCount: values2.length,
            shrinkWrap: true,
            primary: false,
            itemBuilder: (context, index) =>
                AnimationConfiguration.staggeredList(
              position: values2.length,
              duration: const Duration(milliseconds: 375),
              child: ScaleAnimation(
                  duration: Duration(milliseconds: 500),
                  child: InkWell(
                      onTap: () {
                        print(index);
                        if (index == 0) {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ImwardMain()));
                        } else if (index == 1) {
                          // themeManager.checkDark();
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => OutWardMain()));
                        } else if(index == 2){
                               Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PickSlipMain()));
                        } else if(index == 3){
                               Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => StockAuditList()));
                        } else if(index == 4){
                               Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => BinTransferOut()));//BinTransferOut
                        } else if(index == 5){
                               Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => BinTransferIn()));
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.all(Screens.width(context) * 0.015),
                        decoration: BoxDecoration(
                          //color: ,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              width: Screens.width(context) * 0.15,
                              height: Screens.padingHeight(context) * 0.065,
                              decoration: BoxDecoration(
                                color: themes.primaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Icon(
                                values2[index].icon,
                                color:
                                    values2[index].color, //themes.primaryColor,
                                size: Screens.width(context)*0.08,
                              ),
                            ),
                            Container(
                              alignment: Alignment.center,
                              width: Screens.width(context),
                              //  height: Screens.padingHeight(context)*0.05,
                              //color: Colors.yellow,
                              child: Text(values2[index].names),
                            )
                          ],
                        ),
                      ))),
            ),
          ),
        ),
      ));
  Widget buildContainers2(ThemeData themes, bool darkMode) =>
      SliverToBoxAdapter(
          child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              removeBottom: true,
              child: Padding(
                padding: EdgeInsets.only(
                  left: Screens.width(context) * 0.015,
                  right: Screens.width(context) * 0.015,
                  top: Screens.padingHeight(context) * 0.005,
                  bottom: Screens.padingHeight(context) * 0.015,
                ),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 5),
                  itemCount: values1.length,
                  shrinkWrap: true,
                  primary: false,
                  itemBuilder: (context, i) =>
                      AnimationConfiguration.staggeredList(
                          position: i,
                          duration: const Duration(milliseconds: 375),
                          child:
                              //SlideAnimation(
                              // verticalOffset: 50.0,
                              //      horizontalOffset: 100.0,
                              // duration: Duration(milliseconds: 1000),
                              //   child:
                              ScaleAnimation(
                            duration: Duration(milliseconds: 500),
                            child: (Container(
                              width: Screens.width(context) * 0.2,
                              height: Screens.padingHeight(context) * 0.1,
                              decoration: BoxDecoration(
                                  color: themes.primaryColor,

                                  ///Colors.brown[300],
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.grey.withOpacity(0.5),
                                        spreadRadius: 1,
                                        blurRadius: 1)
                                  ]),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  RoundContainer(
                                      color: Palettes
                                          .primary5, //Colors.brown[100],
                                      child: Text(
                                        values1[i].values,
                                        style: themes.textTheme.bodyText1
                                            ?.copyWith(
                                                color: darkMode
                                                    ? Colors.black
                                                    : Colors.black),
                                      )),
                                  TextContainer(
                                    height:
                                        Screens.padingHeight(context) * 0.06,
                                    width: Screens.width(context) * 0.9,
                                    values2: values1[i].names.toString(),
                                    themes: themes,
                                  )
                                ],
                              ),
                            )),
                          )),
                  //  ),
                ),
              )));

  Widget titleContainer(ThemeData themes) => SliverToBoxAdapter(
        child: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            removeBottom: true,
            child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: Screens.width(context) * 0.015,
                    vertical: Screens.padingHeight(context) * 0.01),
                child: Container(
                  width: Screens.width(context),
                  //  height: Screens.padingHeight(context)*0.05,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        alignment: Alignment.centerLeft,
                        width: Screens.width(context) * 0.5,
                        child: Text(
                          "Open Transaction",
                          style: themes.textTheme.subtitle1
                        ),
                        // color: Colors.red,
                      ),
                      Container(
                        alignment: Alignment.centerRight,
                        width: Screens.width(context) * 0.3,
                        child: Text(
                          "",
                          style: themes.textTheme.headline6?.copyWith(
                            fontWeight: FontWeight.w100
                          ),
                        ),
                        // color: Colors.red,
                      )
                    ],
                  ),
                ))),
      );
  Widget buildListView(ThemeData themes) => SliverToBoxAdapter(
      child: MediaQuery.removePadding(
          context: context,
          removeTop: true,
          removeBottom: true,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: Screens.width(context) * 0.015,
              // vertical: Screens.padingHeight(context) * 0.005
            ),
            child: ListView.builder(
              itemCount: dashboardData.length,
              shrinkWrap: true,
              primary: false,
              itemBuilder: (context, i) =>
                  AnimationConfiguration.staggeredList(
                position: i,
                duration: const Duration(milliseconds: 900),
                child: SlideAnimation(
                  verticalOffset: 100.0,
                  child: FlipAnimation(
                    // ScaleAnimation   FadeInAnimation  SlideAnimation
                    child: Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: Screens.padingHeight(context) * 0.005),
                        child:
                            // CustomFadeTransition(
                            //   duration: Duration(milliseconds: 1200),
                            //   child: (
                            InkWell(
                              onTap:(){
                               print( dashboardData[i].Id.toString());
                                if(dashboardData[i].Type == 1){
                                     DetailsInwardNewState.apiId = dashboardData[i].Id.toString();
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (BuildContext
                                                            context) =>
                                                    DetailsInwardNew()));
                                }else if(dashboardData[i].Type == 2){
                                     DetailsOutwardState.apiId = dashboardData[i].Id.toString();
                                             print( DetailsOutwardState.apiId);
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (BuildContext
                                                            context) =>
                                                        DetailsOutward()));
                                }
                                 
                              } ,
                              child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: Screens.width(context) * 0.02,
                                      vertical:
                                          Screens.padingHeight(context) * 0.01),
                                  width: Screens.width(context),
                               //   height: Screens.padingHeight(context) * 0.1,
                                  decoration: BoxDecoration(
                                        //color: Colors.grey[300],
                                      borderRadius: BorderRadius.circular(10),
                                      border:
                                          Border.all(color: themes.primaryColor)),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                       
                                    children: [
                                      Container(
                                        width: Screens.width(context),
                                        //height: Screens.padingHeight(context) * 0.05,
                                        //  color: Colors.yellowAccent,
                                        child: Text("${dashboardData[i].Document_Name}",//'Inward Tansfer',
                                            style: themes.textTheme.subtitle2!
                                                .copyWith(
                                                    // color: themes.primaryColor
                                                    )), //color: themes.primaryColor
                                      ),
                                       SizedBox(height: Screens.padingHeight(context)*0.01,),
                                      Container(
                                        width: Screens.width(context),
                                        // height: Screens.padingHeight(context) * 0.05,
                                        //  color: Colors.yellowAccent,
                                        child: Text(
                                          'From ${dashboardData[i].CardName}',
                                          style: themes.textTheme.bodySmall !.copyWith(
                                              color: Colors
                                                  .grey), //color: themes.primaryColor
                                        ),
                                      ),
                                      SizedBox(height: Screens.padingHeight(context)*0.01,),
                                      Container(
                                        width: Screens.width(context),
                                        //  height: Screens.padingHeight(context) * 0.05,
                                        //  color: Colors.yellowAccent,
                                        child: Text('${dashboardData[i].Cnt}/${dashboardData[i].Qty!.toStringAsFixed(0)}',
                                            style: themes.textTheme.bodySmall!
                                                .copyWith(
                                                    color: Colors
                                                        .grey)), //color: themes.primaryColor
                                      ),
                                    ],
                                  )),
                            )),
                  ),
                ),
                //  )),
              ),
            ),
          )));
  List<SecondContainer> values2 = [
    SecondContainer(
        icon: Icons.arrow_downward, names: 'Inward', color: Color(0xff6FE77B)),
    SecondContainer(
        icon: Icons.arrow_upward, names: 'Outward', color: Color(0xff6FA6E7)),
    SecondContainer(
        icon: Icons.arrow_forward, names: 'Pick slip', color: Color(0xffE7B76F)),
     SecondContainer(
        icon: Icons.shopping_cart_checkout_rounded, names: 'Stock audit', color: Color(0xffFD9680)),
     SecondContainer(
        icon: Icons.transform, names: 'Bin Tnf.Out', color: Color(0xff80FDFD)),
     SecondContainer(
        icon: Icons.airline_stops_sharp, names: 'Bin Tnf.In', color: Color(0xffEC80FD)),
  ];
  // List<FirstContainer> values = [
  //   FirstContainer(values: "14", names: "Open Inward"),
  //   FirstContainer(values: "23", names: "Open OutWard"),
  //   FirstContainer(values: "35", names: "Open Bintransfer"),
  // ];
}
