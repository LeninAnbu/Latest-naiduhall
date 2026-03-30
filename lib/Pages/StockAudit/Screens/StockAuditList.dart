// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Constant/UserDetails.dart';
import 'package:whms/Models/OutwardModel/OutwardListModel.dart';
import 'package:whms/Pages/Outward/OutWardDetails.dart';
import 'package:whms/Widgets/LoadingScreen.dart';
import '../../../Api/StockAuditApi/StockAuditListApi.dart';
import '../../../Models/StockAuditModel/StockAuditListModel.dart';
import 'StockAuditBinValidate.dart';

class StockAuditList extends StatefulWidget {
  const StockAuditList({Key? key}) : super(key: key);

  @override
  State<StockAuditList> createState() => StockAuditListState();
}

class StockAuditListState extends State<StockAuditList> {
  Configuration configuration = Configuration();
  List<StockAuditListData> stockdata = [];
  List<StockAuditListData> flterstockdata = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    callApi();
  }

  callApi() {
    StockAuditListAPi.getData().then((value) {
      if (value.data != null && value.status == true) {
        if (value.data!.length > 0) {
          print("value id: " + value.data![0].Id.toString());
          setState(() {
            isloading = false;
            stockdata = value.data!;
            flterstockdata = stockdata;
            print(stockdata[0].AuditNo);
          });
        }
        // else{
        //   configuration.showDialogBox(
        //     "Error", "Try again", context);
        //    ifErrorGoBack();
        // }
      } else if (value.data == null && value.status == false) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.message.toString(), context);
        ifErrorGoBack();
      } else if (value.error != null &&
          value.message == 'Error' &&
          value.status == null) {
        setState(() {
          isloading = false;
        });
        configuration.showDialogBox(
            value.message, value.error.toString(), context);
        ifErrorGoBack();
      }
    });
  }

  ifErrorGoBack() {
    Future.delayed(Duration(milliseconds: 1000), () {
      Navigator.pop(context);
    });
    Future.delayed(Duration(milliseconds: 1100), () {
      Navigator.pop(context);
    });
  }

  bool isloading = true;
  @override
  Widget build(BuildContext context) {
    final themes = Theme.of(context);
    return Scaffold(
      appBar: appBar(context, 'Stock audit', Color(0xff6FA6E7)),
      body: stockdata.isEmpty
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
                            flterstockdata = stockdata.where((e) =>
                                e.AuditNo!
                                    .toString()
                                    .contains(v.toLowerCase()) ||
                                e.Remarks!
                                    .toLowerCase()
                                    .contains(v.toLowerCase())
                               ).toList();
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
                            itemCount: flterstockdata.length,
                            itemBuilder: (c, i) {
                              return 
                              // AnimationConfiguration.staggeredList(
                              //     position: i,
                              //     duration: const Duration(milliseconds: 400),
                              //     child:
                              //         //  SlideAnimation(
                              //         //   verticalOffset: 500.0,
                              //         //   horizontalOffset: 500,
                              //         // child:
                              //         ScaleAnimation(
                              //       curve: Curves.linear,
                              //       child: Padding(
                              //         padding: EdgeInsets.only(
                              //             top: Screens.width(context) * 0.01,
                              //             bottom:
                              //                 Screens.width(context) * 0.01),
                              //         child:
                                       Card(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15)),
                                        child: InkWell(
                                          onTap: () {
                                            StockAuditBinValidateState.auditID =
                                                flterstockdata[i].Id.toString();
                                            print(StockAuditBinValidateState.auditID);
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (BuildContext
                                                            context) =>
                                                        StockAuditBinValidate()));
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
                                                                "AuditNo: ${flterstockdata[i].AuditNo}",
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
                                                                "Remarks: ${flterstockdata[i].Remarks}",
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
                                                            0.55,
                                                        //        color: Colors.red,
                                                        child: Text(
                                                          "DocDate: " +
                                                              configuration.alignDate(
                                                                  flterstockdata[i]
                                                                      .AuditDate
                                                                      .toString()),
                                                        )),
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
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                  //   ),
                                  // ));
                            }))
                  ],
                ),
              ),
            ),
    );
  }
}
