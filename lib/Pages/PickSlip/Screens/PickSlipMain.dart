// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:whms/Constant/Appbar.dart';
import 'package:whms/Constant/Config.dart';
import 'package:whms/Constant/Screen.dart';
import 'package:whms/Constant/UserDetails.dart';
import 'package:whms/Pages/PickSlip/Screens/PickScanningPage.dart';
import 'package:whms/Widgets/LoadingScreen.dart';
import '../../../Api/Outward/PickSlipListApi.dart';
import '../../../Api/PickSlipApi/PickSlipGetItemApi.dart';
import '../../../Constant/AppBarSearch.dart';
import '../../../Models/OutwardModel/PickSlipListModel.dart';

class PickSlipMain extends StatefulWidget {
  const PickSlipMain({Key? key}) : super(key: key);

  @override
  State<PickSlipMain> createState() => PickSlipState();
}

class PickSlipState extends State<PickSlipMain> {
  Configuration configuration = Configuration();
  List<PickSlipListData> OutWarddata = [];
  List<PickSlipListData> filterData = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    callApi();
  }

  final GlobalKey<FormState> formkey = GlobalKey();
  String? errormsg = '';
  callApi() async{
    errormsg = '';
   await PickSlipListAPi.getData(UserDetails.deviceID).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.data != null && value.status == true) {
          if (value.data!.length > 0) {
            // print("value id1111: " + value.data![0].Id.toString());
            setState(() {
              isloading = false;
              OutWarddata = value.data!;
              filterData = OutWarddata;
              // print(OutWarddata[0].PickListNo);
            });
          }
          setState(() {
            errormsg = '';
          });
          // else{
          //   configuration.showDialogBox(
          //     "No Data", "Try again", context);
          //    ifErrorGoBack();
          // }
        } else if (value.data == null && value.status == false) {
          setState(() {
            isloading = false;
            errormsg = '${value.message}';
          });
          // configuration.showDialogBox(
          //     value.message, value.message.toString(), context);
          //  ifErrorGoBack();
        }
      } else {
        if (value.error != null &&
            value.message == 'Error' &&
            value.status == null) {
          setState(() {
            isloading = false;
             errormsg = '${value.error}';
          });
          // configuration.showDialogBox(
          //     value.message, value.error.toString(), context);
          //  ifErrorGoBack();
        }
      }
      //  else if (value.error != null &&
      //     value.message == 'Error' &&
      //     value.status == null) {
      //   setState(() {
      //       isloading = false;
      //   });
      //   // configuration.showDialogBox(
      //   //     value.message, value.error.toString(), context);
      //     //  ifErrorGoBack();
      // }
    });
  }

  callSearchApi() async{
    setState(() {
      isloading = true;
      OutWarddata.clear();
    });
  await  PickSlipListGetItemAPi.getData(mycontroller[1].text).then((value) {
      if (value.stcode! >= 200 && value.stcode! <= 210) {
        if (value.data != null && value.status == true) {
          if (value.data!.length > 0) {
            print("value id1111: " + value.data![0].Id.toString());
            setState(() {
              isloading = false;
              OutWarddata = value.data!;
              filterData = OutWarddata;
              print(OutWarddata[0].PickListNo);
              mycontroller[1].clear();
            });
          }
        } else if (value.data == null && value.status == false) {
          setState(() {
            isloading = false;
          });
          configuration.showDialogBox(
              value.message, value.message.toString(), context);
          ifErrorGoBack();
        }
      } else {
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

//   clickSearch(){
//     showSheet(context);
//   }
//  final GlobalKey<FormState> formkey = GlobalKey();
//    void showSheet(BuildContext contextm) {
//        final theme = Theme.of(context);
//     showModalBottomSheet<dynamic>(
//       isDismissible: false,
//       isScrollControlled: true,
//       context: context,
//       builder: (context) => StatefulBuilder(
//           builder: (context, setState) => Container(
//                 padding:
//                     EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
//                 child: Container(
//                   child: Padding(
//                     padding: MediaQuery.of(context).viewInsets,
//                     child: Form(
//                       key:formkey ,
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                          Center(child: Text("Search",style: theme.textTheme.headline5,),),
//                          SizedBox(height: Screens.bodyheight(context)*0.01,),
//                            Container(
//                         height: Screens.bodyheight(context) * 0.06,
//                         decoration: BoxDecoration(
//                           color: theme.primaryColor
//                               .withOpacity(0.1), //Colors.grey[200],
//                           borderRadius: BorderRadius.circular(
//                               Screens.width(context) * 0.02),
//                         ),
//                         child: TextField(
//                             controller: mycontroller[1],
//                           autocorrect: false,
//                           decoration: InputDecoration(
//                             filled: false,
//                             hintText: 'Enter value..!!',
//                             enabledBorder: InputBorder.none,
//                             focusedBorder: InputBorder.none,

//                             contentPadding: const EdgeInsets.symmetric(
//                               vertical: 15,
//                               horizontal: 5,
//                             ),
//                           ),
//                         ),
//                       ),
//                        SizedBox(height: Screens.bodyheight(context)*0.01,),
//                        Row(
//                          mainAxisAlignment: MainAxisAlignment.spaceAround,
//                          children: [
//                             ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(5)),
//                                   primary: theme.primaryColor,
//                                 ),
//                                 onPressed: () {
//                                   if(formkey.currentState!.validate()){
//                                      callSearchApi();
//                                   Navigator.pop(context);
//                                   }

//                                 },
//                                 child: Text(
//                                   "Search",
//                                   //style: TextStyles.btnText(context),
//                                 )),

//                                  ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(5)),
//                                   primary: theme.primaryColor,
//                                 ),
//                                 onPressed: () {
//                                   Navigator.pop(context);
//                                 },
//                                 child: Text(
//                                   "Cancel",
//                                   //style: TextStyles.btnText(context),
//                                 )),
//                          ],
//                        )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               )),
//     );
//   }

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
      appBar: appBarSearch(
          context, 'Pick Slip', Color(0xff6FA6E7), showBottomSheet),
      body:( OutWarddata.isEmpty) && errormsg!.isNotEmpty
          ? Center(
              child: Text("${errormsg}"),
            )
          : OutWarddata.isEmpty && errormsg!.isEmpty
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
                                filterData = OutWarddata.where((e) =>
                                    e.CardName!
                                        .toLowerCase()
                                        .contains(v.toLowerCase()) ||
                                    e.CardCode!
                                        .toLowerCase()
                                        .contains(v.toLowerCase()) ||
                                    e.DocNum!
                                        .toLowerCase()
                                        .contains(v.toLowerCase()) ||
                                    e.PickListNo.toString()
                                        .contains(v.toLowerCase())).toList();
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
                                  showBottomSheet();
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
                                      //         //  SlideAnimation(
                                      //         //   verticalOffset: 500.0,
                                      //         //   horizontalOffset: 500,
                                      //         // child:
                                      //         ScaleAnimation(
                                      //       curve: Curves.linear,
                                      //       child: Padding(
                                      // padding: EdgeInsets.only(
                                      //     top: Screens.width(context) * 0.01,
                                      //     bottom:
                                      //         Screens.width(context) * 0.01),
                                      // child:
                                      Card(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(15)),
                                    child: InkWell(
                                      onTap: () {
                                        PickSlipScanningState.id =
                                            filterData[i].Id.toString();
                                        Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (BuildContext
                                                            context) =>
                                                        PickSlipScanning()))
                                            .then((value) {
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
                                            left: Screens.width(context) * 0.02,
                                            right:
                                                Screens.width(context) * 0.02,
                                            top: Screens.width(context) * 0.02,
                                            bottom:
                                                Screens.width(context) * 0.02),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            border: Border.all(
                                                color: themes.primaryColor)),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                  width:
                                                      Screens.width(context) *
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
                                                        height:
                                                            Screens.bodyheight(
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
                                                        height:
                                                            Screens.bodyheight(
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
                                                        height:
                                                            Screens.bodyheight(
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
                                                        height:
                                                            Screens.bodyheight(
                                                                    context) *
                                                                0.005,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  alignment: Alignment.center,
                                                  width:
                                                      Screens.width(context) *
                                                          0.2,
                                                  decoration: BoxDecoration(
                                                      // color: Colors.red,
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                          color: themes
                                                              .primaryColor)),
                                                  child: CircleAvatar(
                                                    radius:
                                                        Screens.width(context) *
                                                            0.06,
                                                    backgroundColor: themes
                                                        .primaryColor
                                                        .withOpacity(0.1),
                                                    child: Icon(
                                                      Icons
                                                          .arrow_right_alt_rounded,
                                                      color:
                                                          themes.primaryColor,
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
                                                    width:
                                                        Screens.width(context) *
                                                            0.55,
                                                    //        color: Colors.red,
                                                    child: Text(
                                                      "DocDate: " +
                                                          configuration.alignDate(
                                                              filterData[i]
                                                                  .DocDate
                                                                  .toString()),
                                                    )),
                                                Container(
                                                    alignment: Alignment.center,
                                                    width:
                                                        Screens.width(context) *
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

  List<TextEditingController> mycontroller =
      List.generate(15, (i) => TextEditingController());
  showBottomSheet() {
    final width = MediaQuery.of(context).size.width;
    final theme = Theme.of(context);
    //nznznz
    showModalBottomSheet(
      isDismissible: true,
      isScrollControlled: true,
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Container(
          padding: EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 0),
          // child: Form(
          // key: formkey[2],
          // child: Container(
          child: SingleChildScrollView(
            child: Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: Form(
                key: formkey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(
                          child: Text("Search",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    SizedBox(
                      child: TextFormField(
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Enter Document No";
                          }
                          return null;
                        },
                        controller: mycontroller[1],
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          labelText: "Document No",
                          labelStyle: TextStyle(
                            color: theme.primaryColor,
                          ),
                          // border: OutlineInputBorder(
                          //   borderRadius: BorderRadius.circular(10),
                          //   borderSide: BorderSide(color: Colors.green),
                          // ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: theme.primaryColor),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: theme.primaryColor, width: 2.0),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        cursorColor: Colors.green,
                      ),
                    ),
                    //),
                    SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 150.0,
                          height: 40.0,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              backgroundColor: theme.primaryColor,
                            ),
                            child: Text(
                              "Cancel",
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16.0),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 150.0,
                          height: 40.0,
                          child: ElevatedButton(
                            onPressed: () {
                              //
                              validate();
                            },
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              backgroundColor: theme.primaryColor,
                            ),
                            child: Text(
                              "Search",
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16.0),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ),
        // )),
      ),
    );
  }

  validate() {
    if (formkey.currentState!.validate()) {
      Navigator.pop(context);
      setState(() {
        OutWarddata.clear();
        filterData.clear();
        callSearchApi();
      });
    }
  }
}
