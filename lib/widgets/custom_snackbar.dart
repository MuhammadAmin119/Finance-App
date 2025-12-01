import 'package:finance_app/color/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomSnackbar {
  static notification(String message) => SnackBar(
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    backgroundColor: AppColors.lighGreen,
    content: Text(
      message,
      style: GoogleFonts.poppins(fontSize: 20, color: Colors.black),
    ),
  );

  static notificationError(String message) => SnackBar(
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    backgroundColor: Colors.redAccent.shade400,
    content: Row(
      children: [
        Icon(Icons.error, color: Colors.white),
        SizedBox(width: 10),
        Text(
          message,
          style: GoogleFonts.poppins(fontSize: 16, color: Colors.white),
        ),
      ],
    ),
  );
}
