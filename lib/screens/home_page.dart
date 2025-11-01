import 'package:fairtech/core/constants/color/color_const.dart';
import 'package:fairtech/core/extension/size_extension.dart';
import 'package:fairtech/screens/Test/test_page.dart';
import 'package:fairtech/screens/widgets/home_main_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.password});
  final String? password;
  @override
  State<HomePage> createState() => _HomePageState();
}

final ScrollController scrollController = ScrollController();

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  bool checkDir = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: context.height * 40,
        backgroundColor: ColorsConst.l246256,
        title: Row(
          children: [
            Expanded(
                flex: 4,
                child: Container(
                  padding: EdgeInsets.all(5),
                  margin: EdgeInsets.all(25),
                  color: ColorsConst.l246256,
                  // child: 
                  // Image.asset(
                  //   "assets/images/logo.png",
                  //   color: Colors.white,
                  // ),
                )),
            const Spacer(
              flex: 1,
            ),
            Expanded(
                flex: 28,
                child: Container(
                  color: ColorsConst.l246256,
                  child: Row(
                    children: [
                      const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FittedBox(
                                child: Text(
                              "Name Surname ",
                              style: TextStyle(fontSize: 15),
                            )),
                            Text(
                              "ID 123231486",
                              style: TextStyle(fontSize: 15),
                            )
                          ]),
                      const Spacer(),
                      SvgPicture.asset(
                        "assets/icons/Notification.svg",
                        color: ColorsConst.white,
                      )
                    ],
                  ),
                )),
          ],
        ),
      ),
      body: Column(
        children: [
         
          SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            margin: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: ColorsConst.l246256,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(15),
                topLeft: Radius.circular(15),
                bottomLeft: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
            ),
            height: 100,
            child: const Column(
              children: [
                Spacer(),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 4,
                        child: Text(
                          "Murojatlar",
                          style: TextStyle(
                              color: ColorsConst.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      // Spacer(),
                      Expanded(
                          flex: 4,
                          child: Text(
                            "Jarayonda",
                            style: TextStyle(
                                color: ColorsConst.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15),
                            textAlign: TextAlign.center,
                          )),
                      // Spacer(),
                      Expanded(
                          flex: 4,
                          child: Text(
                            "Ijobiy",
                            style: TextStyle(
                                color: ColorsConst.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15),
                            textAlign: TextAlign.center,
                          ))
                    ]),
                Spacer(),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 4,
                        child: Text(
                          "0",
                          style: TextStyle(
                              color: ColorsConst.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      // Spacer(),
                      Expanded(
                          flex: 4,
                          child: Text(
                            "0",
                            style: TextStyle(
                                color: ColorsConst.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15),
                            textAlign: TextAlign.center,
                          )),
                      // Spacer(),
                      Expanded(
                          flex: 4,
                          child: Text(
                            "0",
                            style: TextStyle(
                                color: ColorsConst.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15),
                            textAlign: TextAlign.center,
                          ))
                    ]),
                Spacer()
              ],
            ),
          ),
                  Container(
                    // height: 500,
                    margin: const EdgeInsets.all(15),
                    color: Colors.white,
                    child:  Column(children: [
                      Row(
                        children: [
                          InkWell(
                           onTap: () {
                             Navigator.push(context, MaterialPageRoute(builder: (context)=>TestPage()));
                           },
                            child:const HomeMainItem(
                                icon: "assets/icons/appeal_create.svg",
                                //  IconConst.appealCreateSvg,
                                title: "Test",
                                subTitle:
                                    "O'ntalik test yechish"),
                          ),
                        //  const Spacer(),
                        //   const HomeMainItem(
                        //     icon: IconConst.appealMonitoringSvg,
                        //     title: 'Online kuzatuv',
                        //     subTitle: 'Murojaat holatini kuzatish',
                        //   )
                        ],
                      ),
                    // const  Row(
                    //     children: [
                    //       HomeMainItem(
                    //           icon: IconConst.pharmInfoSvg,
                    //           title: 'Product Info',
                    //           subTitle: 'Tovar tog\'risidagi ma\'lumot'),
                    //       Spacer(),
                    //       HomeMainItem(
                    //         icon: IconConst.fairPriceSvg,
                    //         title: 'Fair Price',
                    //         subTitle: 'Tovarlarning narxi',
                    //       )
                    //     ],
                    //   ),
                      // const Row(
                      //   children: [
                      //     HomeMainItem(
                      //         icon: IconConst.pharmInfoSvg,
                      //         title: 'Taklif',
                      //         subTitle: 'Taklif info'),
                      //     Spacer(),
                      //     HomeMainItem(
                      //       icon: IconConst.fairPriceSvg,
                      //       title: 'Integratsiyalar',
                      //       subTitle: 'Integratsion Platforma',
                      //     )
                      //   ],
                      // ),
                    
                    ]),
                  ),
                ],
              ),
            ),
          
        ],
      ),
    );
  }
}
