import 'package:finance_app/color/app_colors.dart';
import 'package:finance_app/screens/home_screen.dart';
import 'package:finance_app/services/storage_service.dart';
import 'package:finance_app/widgets/app_button.dart';
import 'package:finance_app/widgets/auth_input_widget.dart';
import 'package:finance_app/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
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

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController birthController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    fullNameController.dispose();
    emailController.dispose();
    numberController.dispose();
    birthController.dispose();
    passwordController.dispose();
  }

  // ! Key
  final GlobalKey<FormState> _formKey = GlobalKey(); // ! private key
  // ! key listen -> validators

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
                    'Create Account',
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
                          SizedBox(height: 20),
                          AnimatedContainer(
                            height: isWelcomVisible == true ? 0 : 60,
                            duration: Duration(milliseconds: 300),
                            child: Text(
                              'Welcome back',
                              style: GoogleFonts.poppins(
                                fontSize: 30,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Text(
                            "Full name",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 11),
                          AuthInputWidget(
                            validator: (name) {
                              if (name!.isEmpty) {
                                return 'please enter your fullname';
                              } else if (name.length <= 1) {
                                return 'wrong name 404';
                              }
                            },
                            hintText: 'enter your full name',
                            controller: fullNameController,
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Email",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 11),
                          AuthInputWidget(
                            hintText: 'example@example.com',
                            controller: emailController,
                            validator: (email) {
                              if (email!.isEmpty) {
                                return 'please enter your email';
                              } else if (RegExp(
                                    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                                  ).hasMatch(email) ==
                                  false) {
                                return 'please enter valid email (@gmail.com)';
                              }
                            },
                          ),
                          SizedBox(height: 16),

                          Text(
                            "Mobile numbers",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 11),
                          AuthInputWidget(
                            hintText: '+ 123 456 789',
                            controller: numberController,
                            validator: (phone) {
                              if (phone!.isEmpty) {
                                return 'enter your number';
                              } else if (phone.contains('+') == false) {
                                return 'invalid phone number';
                              } else if (phone.length <= 12) {
                                return 'invalid phone number';
                              }
                            },
                          ),
                          SizedBox(height: 16),

                          Text(
                            "Date of birth",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 11),
                          AuthInputWidget(
                            hintText: 'DD/MM/YYYY',
                            validator: (birthday) {
                              if (birthday!.isEmpty) {
                                return 'please enter your birthday';
                              }
                            },
                            controller: birthController,
                          ),
                          SizedBox(height: 16),

                          Text(
                            "Password",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 11),
                          AuthInputWidget(
                            hintText: 'enter your password',
                            validator: (password) {
                              if (password!.isEmpty || password.length < 6) {
                                return 'invalid password';
                              }
                            },
                            controller: passwordController,
                            isPassword: true,
                          ),
                          SizedBox(height: 16),

                          Text(
                            "Confirm password",
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(height: 11),
                          AuthInputWidget(
                            hintText: 'enter your password',
                            isPassword: true,
                            validator: (confirm) {
                              if (confirm != passwordController.text) {
                                return 'password does not match';
                              }
                            },
                          ),
                          SizedBox(height: 28),
                          Center(
                            child: InkWell(
                              onTap: () {},
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  style: TextStyle(color: Colors.black),
                                  children: [
                                    TextSpan(
                                      text: 'By continue, you agree to\n',
                                    ),
                                    TextSpan(
                                      text: 'Terms of Use',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(text: ' And '),
                                    TextSpan(
                                      text: 'Privacy Policy',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 13),
                          Center(
                            child: AppButton(
                              appText: 'Sign up',
                              onButtonTap: () {
                                if (_formKey.currentState!.validate() == true) {
                                  StorageService.malumotYozish(
                                    'name',
                                    fullNameController.text,
                                  );
                                  StorageService.malumotYozish(
                                    'email',
                                    emailController.text,
                                  );
                                  StorageService.malumotYozish(
                                    'number',
                                    numberController.text,
                                  );
                                  StorageService.malumotYozish(
                                    'parol',
                                    passwordController.text,
                                  );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    CustomSnackbar.notification(
                                      "Siz ro'yxatan o'tingiz :)",
                                    ),
                                  );
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => HomeScreen(),
                                    ),
                                    (_) => false,
                                  );
                                }
                              },
                            ),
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
