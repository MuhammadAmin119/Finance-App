import 'package:finance_app/color/app_colors.dart';
import 'package:finance_app/services/api_service.dart';
import 'package:finance_app/services/storage_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller.text = '100';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.green,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {});
        },
        child: Icon(Icons.refresh),
      ),
      appBar: AppBar(
        actions: [
          CircleAvatar(
            backgroundColor: AppColors.lighGreen,
            child: Icon(CupertinoIcons.bell, color: Colors.black),
          ),
          SizedBox(width: 10),
        ],
        toolbarHeight: 100,
        backgroundColor: AppColors.green,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, Welcome back\n${StorageService.malumotOqish('name')}',
              style: GoogleFonts.poppins(
                fontSize: 22,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Good Morning',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey.shade900,
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          FutureBuilder(
            future: ApiService.getCurrency(int.parse(controller.text)),
            builder: (context, snap) {
              if (snap.hasError) {
                return Center(child: Text('Xatolik yuz berdi'));
              } else if (snap.hasData) {
                return Column(
                  children: [
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          width: 150,
                          child: TextField(controller: controller),
                        ),
                        Container(width: 2, color: Colors.white, height: 40),
                        SizedBox(
                          width: 150,
                          child: Text(
                            '€${snap.data!['rates']['EUR']}',
                            maxLines: 2,
                            style: GoogleFonts.poppins(
                              fontSize: 40,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              } else if (snap.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: CupertinoActivityIndicator(color: AppColors.green),
                  ),
                );
              } else {
                return SizedBox();
              }
            },
          ),
          Spacer(),
          Container(
            height: MediaQuery.sizeOf(context).height * 0.65,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0XFFFFFFFF),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(50),
                topRight: Radius.circular(50),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 25),
              child: Column(
                children: [
                  Container(
                    height: 247,
                    width: 370,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: AppColors.lighGreen,
                      image: DecorationImage(image: AssetImage("assets/images/diagrama.png"))
                    ), 
                    child: Row( mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("April Expenses"),Spacer(),
                        Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColors.green,
                          ),
                          child: SvgPicture.asset('assets/icons/Vector (3).svg'),
                        ),
                        Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: AppColors.green,
                          ),
                          child: SvgPicture.asset('assets/icons/colendar.svg'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
//  Row(
//                           children: [
//                             Text("April Expenses"),
//                             Container(
//                               height: 30,
//                               width: 30,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(12),
//                                 color: AppColors.green,
//                               ),
//                               child: SvgPicture.asset('assets/icons/search.svg'),
//                             ),
//                             Container(
//                               height: 30,
//                               width: 30,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(12),
//                                 color: AppColors.green,
//                               ),
//                               child: SvgPicture.asset('assets/icons/colendar.svg'),
//                             ),
//                           ],
//                         ),