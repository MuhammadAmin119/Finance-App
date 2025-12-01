// ! ValuelistanableBuilder -> osha widget tingal turadi xolatini
// ! ValueNotifier<bool> ->
import 'package:animate_do/animate_do.dart';
import 'package:finance_app/color/app_colors.dart';
import 'package:finance_app/screens/password_changed.dart';
import 'package:finance_app/services/storage_service.dart';
import 'package:finance_app/widgets/app_button.dart';
import 'package:finance_app/widgets/auth_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// * New password bool
ValueNotifier<bool> isNewPassword = ValueNotifier(true);
// * Confirm password bool
ValueNotifier<bool> isConfirmPassword = ValueNotifier(true);

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    super.dispose();
    // ! page dan chiqib ketish payti ishga tushadi va biz xotiradan controller ochirishimiz kerak
    newPasswordController.dispose();
    confirmPasswordController.dispose();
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
                  'New password',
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
              padding: EdgeInsets.symmetric(horizontal: 36, vertical: 87),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'New password',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  ValueListenableBuilder(
                    valueListenable: isNewPassword, // * qiymat
                    builder: (context, value, _) {
                      print('valuelistan ishga tushdi');
                      return AuthInputWidget(
                        controller: newPasswordController,
                        hintText: 'Enter new password',
                        isPassword: isNewPassword.value,
                        isEyeVisible: true,
                        onSuffixTap: () {
                          print('New password bosildi');
                          isNewPassword.value = !isNewPassword.value;
                          // ! true -> false, false -> true
                        },
                      );
                    },
                  ),
                  SizedBox(height: 42),
                  Text(
                    'Confirm new password',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  ValueListenableBuilder(
                    valueListenable: isConfirmPassword,
                    builder: (context, value, __) {
                      return AuthInputWidget(
                        controller: confirmPasswordController,
                        hintText: 'Enter confirm password',
                        isPassword: isConfirmPassword.value,
                        isEyeVisible: true,
                        onSuffixTap: () {
                          isConfirmPassword.value = !isConfirmPassword.value;
                        },
                      );
                    },
                  ),
                  SizedBox(height: 60),
                  Center(
                    child: AppButton(
                      appText: 'Change password',
                      onButtonTap: () {
                        print('New password ${newPasswordController.text}');
                        print(
                          'Confirm password ${confirmPasswordController.text}',
                        );
                        if (newPasswordController.text ==
                            confirmPasswordController.text) {
                          StorageService.malumotYozish(
                            'parol',
                            newPasswordController.text,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Parol ozgardi'),
                              backgroundColor: AppColors.green,
                            ),
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PasswordChanged(),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Yaxshi ish qimayapsiz !'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      width: 270,
                      height: 50,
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
