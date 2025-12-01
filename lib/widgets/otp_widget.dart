import 'package:animate_do/animate_do.dart';
import 'package:finance_app/color/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OtpWidget extends StatelessWidget {
  const OtpWidget({
    super.key,
    required this.focusNodelar,
    required this.textControllers,
  });

  final List<TextEditingController> textControllers;
  final List<FocusNode> focusNodelar;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        6,
        (i) => Padding(
          padding: const EdgeInsets.only(right: 15),
          child: BounceIn(
            delay: Duration(milliseconds: 200 * i),
            child: SizedBox(
              height: 45,
              width: 45,
              child: TextField(
                keyboardType: TextInputType.number,
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                focusNode: focusNodelar[i],
                controller: textControllers[i],
                onChanged: (input) {
                  print('Yangi malutot $input');
                  if (input.isNotEmpty && input.length == 1 && i != 5) {
                    focusNodelar[i].nextFocus();
                  } else if (input.isEmpty && i != 0) {
                    focusNodelar[i].previousFocus();
                  }
                },
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(bottom: 5),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40),
                    borderSide: BorderSide(color: AppColors.green, width: 5),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(40),
                    borderSide: BorderSide(color: AppColors.green, width: 20),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
