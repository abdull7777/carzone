import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../theme/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData? icon;
  final String? helperText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final bool obscureText;
  final Function(String)? onChanged;
  final bool readOnly;
  final bool enabled;

  const CustomTextField({
    required this.controller,
    required this.hintText,
    this.icon,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.obscureText = false,
    this.helperText,
    this.onChanged,
    this.readOnly = false,
    this.enabled=true,
  });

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
        enabled:enabled,
        onChanged: onChanged,
        readOnly: readOnly,
        controller: controller,
        decoration: InputDecoration(
          helperText:helperText ,
          border: OutlineInputBorder(
               borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(8.r)),
          hintText: hintText,
          prefixIcon: icon != null ? Icon(icon, color: Colors.grey[600]) : null,
        ),
        keyboardType: keyboardType,
        validator: validator,
        obscureText: obscureText,

      ),
    );
  }
}
  // class AppTextform extends StatelessWidget{
  //   final TextEditingController controller;
  //   final String label;
  //   final IconData? icon;
  //   final TextInputType keyboardType;
  //   final String? Function(String?)? validator;
  //   final bool obscureText;
  // String? label;
  // TextEditingController controller;
  // bool? ispassowerd;
  // String? Function(String?)? validator;
  // TextInputType? keybord;
  // Widget? suffixicon;
  // AppTextform({this.label,this.ispassowerd,this.keybord,this.suffixicon,this.validator,required this.controller});
  // @override
  // Widget build(BuildContext context) {
  // return Container(
  //   width: 397.w,
  //   height: 56.h,
  //
  // child: TextFormField(
  //   controller: controller,
  //   validator: validator,
  // obscureText:ispassowerd??false,
  // keyboardType: keybord,
  //
  // decoration: InputDecoration(
  // suffixIcon:suffixicon,
  // label: Text(label??""),
  // border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
  // ),
  // ),
  // );
  // }
  // }