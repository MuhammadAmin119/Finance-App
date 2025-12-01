import 'package:animate_do/animate_do.dart';
import 'package:finance_app/color/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen>
    with SingleTickerProviderStateMixin {
  PageController pageController = PageController();

  List<Map> info = [
    {
      "image": "assets/images/hand_open.png",
      "text": "Welcome to Expense Manager",
    },
    {
      "image": "assets/images/hand_phone.png",
      "text": "Are you ready to take control of your finaces?",
    },
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.green,
      body: SafeArea(
        bottom: false,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 91),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.1,
                child: SlideInRight(
                  child: Text(
                    info[currentIndex.toInt()]['text'],
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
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
                child: Column(
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: PageView(
                        onPageChanged: (yangiIndex) {
                          currentIndex = yangiIndex;
                          setState(() {});
                        },
                        children: List.generate(
                          info.length,
                          (i) => Column(
                            children: [
                              SizedBox(height: 95),
                              Stack(
                                children: [
                                  SizedBox(height: 287, width: 287),
                                  Positioned(
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 40),
                                      child: ElasticInLeft(
                                        delay: Duration(milliseconds: 500),
                                        child: CircleAvatar(
                                          radius: 287 / 2,
                                          backgroundColor: AppColors.lighGreen,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    bottom: 40,
                                    left: 0,
                                    child: BounceIn(
                                      delay: Duration(milliseconds: 500),
                                      child: Image.asset(info[i]['image']),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 40),
                              Text(
                                'Next',
                                style: GoogleFonts.poppins(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        info.length,
                        (index) => Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: CircleAvatar(
                            backgroundColor: index == currentIndex
                                ? AppColors.green
                                : Colors.grey,
                            radius: index == currentIndex ? 8 : 6,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
