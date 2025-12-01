import 'package:finance_app/color/app_colors.dart';
import 'package:finance_app/screens/home_screen.dart';
import 'package:finance_app/screens/lock_screen.dart';
import 'package:finance_app/screens/sign_up_screen.dart';
import 'package:finance_app/widgets/app_button.dart';
import 'package:finance_app/widgets/auth_input_widget.dart';
import 'package:finance_app/widgets/custom_snackbar.dart';
import 'package:finance_app/widgets/otp_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final DraggableScrollableController _draggableScrollableController =
      DraggableScrollableController();
  bool isWelcomVisible = true;

  @override
  void initState() {
    super.initState();
    _draggableScrollableController.addListener(() {
      print(_draggableScrollableController.size);
      if (_draggableScrollableController.size > 0.9) {
        isWelcomVisible = false;
        setState(() {});
      } else if (_draggableScrollableController.size < 1.0) {
        isWelcomVisible = true;
        setState(() {});
      }
    });
  }

  final GlobalKey<FormState> _formKey = GlobalKey();
  // ! formState type key -> validatorni listen

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.green,
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Center(
              child: AnimatedContainer(
                margin: EdgeInsets.only(top: isWelcomVisible ? 90 : 0),
                duration: Duration(milliseconds: 500),
                height: isWelcomVisible ? 60 : 0.0,
                child: AnimatedOpacity(
                  duration: Duration(milliseconds: 500),
                  opacity: isWelcomVisible ? 1.0 : 0.0,
                  child: Text(
                    'Welcome',
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: DraggableScrollableSheet(
                snap: true,
                expand: false,
                initialChildSize: 0.9,
                minChildSize: 0.9,
                controller: _draggableScrollableController,
                maxChildSize: 1.0,
                builder: (context, scrollController) => AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  height: 400,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0XFFFFFFFF),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(
                        isWelcomVisible == false ? 10 : 80,
                      ),
                      topRight: Radius.circular(
                        isWelcomVisible == false ? 10 : 80,
                      ),
                    ),
                  ),
                  padding: EdgeInsets.all(24),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 17),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 40),
                          AnimatedContainer(
                            height: isWelcomVisible == true ? 0 : 60,
                            duration: Duration(milliseconds: 300),
                            child: Text(
                              'Good to see you',
                              style: GoogleFonts.poppins(
                                fontSize: 30,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Text(
                            "Username Or Email",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 10),
                          AuthInputWidget(
                            hintText: 'example@example.com',
                            validator: (email) {
                              if (email!.isEmpty) {
                                return 'please enter your email adress';
                              } else if (RegExp(
                                    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                                  ).hasMatch(email) ==
                                  false) {
                                return 'invalid email please enter @gmail.com';
                              }
                            },
                          ),
                          SizedBox(height: 20),
                          Text(
                            "Password",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 10),
                          AuthInputWidget(
                            validator: (password) {
                              if (password!.isEmpty) {
                                return 'please enter your password';
                              } else if (password.length != 6) {
                                return 'invalid password must contain at least 6 letters';
                              }
                            },
                            hintText: "enter password",
                            isPassword: true,
                          ),
                          Column(
                            children: [
                              SizedBox(height: 100),
                              AppButton(
                                appText: 'Log in',
                                onButtonTap: () {
                                  if (_formKey.currentState!.validate() ==
                                      true) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      CustomSnackbar.notification(
                                        'Siz tizimga kirdingiz :)',
                                      ),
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
                                      CustomSnackbar.notificationError(
                                        'Malumot xato',
                                      ),
                                    );
                                  }
                                },
                              ),
                              const SizedBox(height: 12),

                              Text(
                                "Forgot Password?",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              const SizedBox(height: 20),

                              AppButton(
                                appText: 'Sign up',
                                backGroundColor: AppColors.lighGreen,
                                onButtonTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SignUpScreen(),
                                    ),
                                  );
                                },
                              ),

                              SizedBox(height: 20),
                              RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: "Use ",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "Fingerprint",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(text: " To Access"),
                                  ],
                                ),
                              ),

                              SizedBox(height: 20),

                              Text("or sign up with"),
                              SizedBox(height: 12),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundColor: Color(0XFFFFFFFF),
                                    child: SvgPicture.asset(
                                      'assets/icons/Vector.svg',
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  CircleAvatar(
                                    backgroundColor: Color(0XFFFFFFFF),

                                    radius: 20,
                                    child: SvgPicture.asset(
                                      'assets/icons/Google.svg',
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 20),

                              RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                  ),
                                  children: [
                                    TextSpan(text: "Don’t have an account? "),
                                    TextSpan(
                                      text: "Sign Up",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
