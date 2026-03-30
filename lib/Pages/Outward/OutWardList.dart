// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:whms/Api/Outward/OutwardListApi.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Constant/UserDetails.dart';
import 'package:whms/Models/OutwardModel/OutwardListModel.dart';
import 'package:whms/Pages/Outward/OutWardDetails.dart';
import 'package:whms/Widgets/LoadingScreen.dart';

class OutWardList extends StatefulWidget {
  const OutWardList({Key? key}) : super(key: key);

  @override
  State<OutWardList> createState() => OutWardListState();
}

class OutWardListState extends State<OutWardList> {
  Configuration configuration = Configuration();
  List<OutwardListData> OutWarddata = [];
  List<OutwardListData> filterData = [];
String? errormsg='';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    callApi();
  }

  callApi() async{
    errormsg='';

  await  OutwardListAPi.getData(UserDetails.deviceID).then((value) {
      print("DEVICE ID OutwardListAPi111: ${UserDetails.deviceID}");
      if (value.stcode! >= 200 && value.stcode! <= 210){
 if (value.data != null && value.status == true) {
         if (value.data!.length>0) {
        print("value id: " + value.data![0].Id.toString());
        setState(() {
          isloading = false;
          OutWarddata = value.data!;
          filterData = OutWarddata;
          print(OutWarddata[0].PickListNo);
        });}
        // else{
        //   configuration.showDialogBox(
        //     "Error", "Try again", context);
        //    ifErrorGoBack();
        // }
      } else if (value.data == null && value.status == false) {
        setState(() {
            isloading = false;
            errormsg='No data';
        });
        configuration.showDialogBox(
            value.message, value.message.toString(), context);
            ifErrorGoBack();
      }
      }else{
 if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
            isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
            ifErrorGoBack();
      }
      }
      
    });
  }

  ifErrorGoBack(){
        Future.delayed(Duration(milliseconds:1000 ),(){
              Navigator.pop(context);
            });
             Future.delayed(Duration(milliseconds:1100 ),(){
              Navigator.pop(context);
            });
    }

  bool isloading = true;
  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    return Scaffold(
      appBar: appBar(context, 'Outward',Color(0xff6FA6E7)),
      body: OutWarddata.isEmpty
          ? LoadingScreen()
          : Center(
              child: Container(
                alignment: Alignment.center,
                width: Screens.width(context),
                height: Screens.bodyheight(context),
                padding: EdgeInsets.only(
                    left: Screens.width(context) * 0.04,
                    right: Screens.width(context) * 0.04,
                    top: Screens.width(context) * 0.06,
                    bottom: Screens.width(context) * 0.02),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: Screens.bodyheight(context) * 0.06,
                      decoration: BoxDecoration(
                        color: themes.primaryColor
                            .withOpacity(0.1), //Colors.grey[200],
                        borderRadius: BorderRadius.circular(
                            Screens.width(context) * 0.02),
                      ),
                      child: TextField(
                        //  controller: mycontroller[0],
                        autocorrect: false,
                        //   style: TextStyles.bodytext2(context),
                        onChanged: (v) {
                          setState(() {
                            filterData = OutWarddata
                                .where((e) =>
                                    e.CardName!
                                        .toLowerCase()
                                        .contains(v.toLowerCase()) ||
                                    e.CardCode!
                                        .toLowerCase()
                                        .contains(v.toLowerCase()) ||
                                    e.DocNum!
                                        .toLowerCase()
                                        .contains(v.toLowerCase())||
                                    e.PickListNo!
                                        .toString()
                                        .contains(v.toLowerCase()))
                                .toList();
                          });
                        },
                        decoration: InputDecoration(
                          filled: false,
                          hintText: 'Search Here!!..',
                          // AppLocalizations.of(context)!
                          //     .search_sales_quot,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          prefixIcon: IconButton(
                            icon: const Icon(Icons.search),
                            onPressed: () {
                              FocusScopeNode focus = FocusScope.of(context);
                              if (!focus.hasPrimaryFocus) {
                                focus.unfocus();
                              }
                            }, //
                            color: themes.primaryColor,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 5,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                        child: ListView.builder(
                            itemCount: filterData.length,
                            itemBuilder: (c, i) {
                              return 
                              // AnimationConfiguration.staggeredList(
                              //     position: i,
                              //     duration: const Duration(milliseconds: 400),
                              //     child:
                                      //  SlideAnimation(
                                      //   verticalOffset: 500.0,
                                      //   horizontalOffset: 500,
                                      // child:
                                    //   ScaleAnimation(
                                    // curve: Curves.linear,
                                    // child: Padding(
                                    //   padding: EdgeInsets.only(
                                    //       top: Screens.width(context) * 0.01,
                                    //       bottom:
                                    //           Screens.width(context) * 0.01),
                                    //  child:
                                       Card(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: InkWell(
                                          onTap: () {
                                          
                                             DetailsOutwardState.apiId = filterData[i].Id.toString();
                                             print( DetailsOutwardState.apiId);
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (BuildContext
                                                            context) =>
                                                        DetailsOutward())).then((value){
                                                          setState(() {
                                                              OutWarddata.clear();
                                                            filterData.clear();
                                                          callApi(); 
                                                          });
                                                          
                                                        });
                                          },
                                          child: Container(
                                            // color: Colors.grey[200],
                                            width: Screens.width(context),
                                            padding: EdgeInsets.only(
                                                left: Screens.width(context) *
                                                    0.02,
                                                right: Screens.width(context) *
                                                    0.02,
                                                top: Screens.width(context) *
                                                    0.02,
                                                bottom: Screens.width(context) *
                                                    0.02),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                border: Border.all(
                                                    color:
                                                        themes.primaryColor)),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                      width: Screens.width(
                                                              context) *
                                                          0.6,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                             Container(
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.6,
                                                              //    color: Colors.red,
                                                              child: Text(
                                                                "Pick Slip: ${filterData[i].PickListNo}",
                                                              )),
                                                          SizedBox(
                                                            height: Screens
                                                                    .bodyheight(
                                                                        context) *
                                                                0.005,
                                                          ),
                                                          Container(
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.6,
                                                              //    color: Colors.red,
                                                              child: Text(
                                                                "CardCode: ${filterData[i].CardCode}",
                                                              )),
                                                          SizedBox(
                                                            height: Screens
                                                                    .bodyheight(
                                                                        context) *
                                                                0.005,
                                                          ),
                                                          Container(
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.6,
                                                              //    color: Colors.red,
                                                              child: Text(
                                                                "CardName: ${filterData[i].CardName}",
                                                              )),
                                                          SizedBox(
                                                            height: Screens
                                                                    .bodyheight(
                                                                        context) *
                                                                0.005,
                                                          ),
                                                          Container(
                                                              width: Screens.width(
                                                                      context) *
                                                                  0.6,
                                                              //  color: Colors.red,
                                                              child: Text(
                                                                "DocNo:  ${filterData[i].DocNum}",
                                                              )),
                                                          SizedBox(
                                                            height: Screens
                                                                    .bodyheight(
                                                                        context) *
                                                                0.005,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Container(
                                                      alignment:
                                                          Alignment.center,
                                                      width: Screens.width(
                                                              context) *
                                                          0.2,
                                                      decoration: BoxDecoration(
                                                          // color: Colors.red,
                                                          shape:
                                                              BoxShape.circle,
                                                          border: Border.all(
                                                              color: themes
                                                                  .primaryColor)),
                                                      child: CircleAvatar(
                                                        radius: Screens.width(
                                                                context) *
                                                            0.06,
                                                        backgroundColor: themes
                                                            .primaryColor
                                                            .withOpacity(0.1),
                                                        child: Icon(
                                                          Icons
                                                              .arrow_right_alt_rounded,
                                                          color: themes
                                                              .primaryColor,
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Container(
                                                        width: Screens.width(
                                                                context) *
                                                            0.55,
                                                        //        color: Colors.red,
                                                        child: Text(
                                                          "DocDate: "+configuration.alignDate(filterData[i].DocDate.toString()) ,
                                                        )),
                                                    Container(
                                                        alignment:
                                                            Alignment.center,
                                                        width: Screens.width(
                                                                context) *
                                                            0.2,
                                                        //  color: Colors.blue,
                                                        child: Text(
                                                          "${filterData[i].Cnt}/${filterData[i].Qty!.toStringAsFixed(0)}",
                                                        )),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                  //   ),
                                  //   // )
                                  // ));
                            }))
                  ],
                ),
              ),
            ),
    );
  }
}
