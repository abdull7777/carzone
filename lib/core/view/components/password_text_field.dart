import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../theme/app_colors.dart';

class PasswordTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
   Icon? icon;
  final String? Function(String?)? validator;

   PasswordTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.validator,
    this.icon,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 397.w,
      height: 56.h,
      decoration: BoxDecoration(
        color:  AppColors.backgrondcolor,
        borderRadius: BorderRadius.all(Radius.circular(8.r)),
      ),
      child: TextFormField(
        controller: widget.controller,
        decoration: InputDecoration(
          border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(8.r)),
          hintText: widget.hintText,
          prefixIcon: widget.icon ?? null,
          suffixIcon: IconButton(
            icon: Icon(
              _obscureText ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey[600],
            ),
            onPressed: () {
              setState(() {
                _obscureText = !_obscureText;
              });
            },
          ),
        ),
        obscureText: _obscureText,
        validator: widget.validator,
      ),
    );
  }
}