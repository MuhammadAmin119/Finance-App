import 'package:animate_do/animate_do.dart';
import 'package:finance_app/color/app_colors.dart';
import 'package:finance_app/screens/home_screen.dart';
import 'package:finance_app/screens/reset_password_screen.dart';
import 'package:finance_app/services/storage_service.dart';
import 'package:finance_app/widgets/app_button.dart';
import 'package:finance_app/widgets/custom_snackbar.dart';
import 'package:finance_app/widgets/otp_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  List<TextEditingController> textControllers = List.generate(
    6,
    (i) => TextEditingController(),
  );

  List<FocusNode> focusNodelar = List.generate(6, (i) => FocusNode());

  String password = "";

  @override
  void initState() {
    super.initState();
    print(StorageService.malumotOqish('parol'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.green,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SizedBox(height: 68),
            Center(
              child: FadeIn(
                duration: Duration(seconds: 1),
                child: Text(
                  'Security pin',
                  style: GoogleFonts.poppins(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            Spacer(),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50),
                ),
              ),
              width: double.infinity,
              height: MediaQuery.sizeOf(context).height * 0.7,
              child: Column(
                children: [
                  SizedBox(height: 91),
                  FadeIn(
                    delay: Duration(milliseconds: 500),
                    child: Text(
                      StorageService.malumotOqish('parol') != null
                          ? 'Enter your password'
                          : 'Create new password',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 68),
                  OtpWidget(
                    focusNodelar: focusNodelar,
                    textControllers: textControllers,
                  ),
                  SizedBox(height: 88),

                  SlideInLeft(
                    child: AppButton(
                      appText: 'Accept',
                      onButtonTap: () {
                        password = '';
                        for (var i = 0; i < textControllers.length; i++) {
                          password += textControllers[i].text;
                        }
                        print('Password $password');
                        if (StorageService.malumotOqish('parol') != null) {
                          if (StorageService.malumotOqish('parol') ==
                              password) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Parol togri')),
                            );
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeScreen(),
                              ),
                              (_) => false,
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              CustomSnackbar.notificationError('Parol xato !'),
                            );
                            for (var i = 0; i < textControllers.length; i++) {
                              textControllers[i].clear();
                            }
                          }
                        } else {
                          StorageService.malumotYozish('parol', password);
                          ScaffoldMessenger.of(context).showSnackBar(
                            CustomSnackbar.notification('Parol saqlandi'),
                          );
                        }
                      },
                      height: 40,
                    ),
                  ),
                  SizedBox(height: 19),
                  SlideInRight(
                    child: AppButton(
                      appText: 'Forget password',
                      onButtonTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ResetPasswordScreen(),
                          ),
                        );
                      },
                      height: 40,
                      width: 270,
                      backGroundColor: AppColors.lighGreen,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
