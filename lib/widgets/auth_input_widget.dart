import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AuthInputWidget extends StatelessWidget {
  const AuthInputWidget({
    super.key,
    required this.hintText,
    this.isPassword = false,
    this.onSuffixTap,
    this.isEyeVisible = false,
    this.controller,
    this.validator,
  });

  final String hintText;
  final bool isPassword;
  final bool isEyeVisible;
  final VoidCallback? onSuffixTap; //! null
  final TextEditingController? controller; // ! null -> yoq bo'm bosh
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(color: Colors.red),
        ),
        suffixIcon: isEyeVisible == true
            ? IconButton(
                onPressed: onSuffixTap ?? () {},
                icon: SvgPicture.asset('assets/icons/Eye-Pass.svg'),
              )
            : SizedBox(),
        hintText: hintText,
        filled: true,
        fillColor: Color(0xffdff7e2),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: -10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
