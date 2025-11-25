import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType keyboardType;
  final Color fillColor;
  final Color borderColor;
  final Color textColor;
  final Color labelColor;

  const CustomInputField({
    Key? key,
    required this.label,
    required this.controller,
    this.obscureText = false,
    this.suffixIcon,
    this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.fillColor = AppColors.inputFillColor,
    this.borderColor = AppColors.primaryBorder,
    this.textColor = AppColors.primaryText,
    this.labelColor = AppColors.primaryText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.nunito(
            color: labelColor,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        8.verticalSpace,
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.r),
            border: Border.all(color: borderColor, width: 2.w),
          ),
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            style: GoogleFonts.nunito(
              color: textColor,
              fontSize: 14.sp,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: fillColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30.r),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              suffixIcon: suffixIcon,
              prefixIcon: prefixIcon,
              hintStyle: GoogleFonts.nunito(
                color: AppColors.hintText,
                fontSize: 14.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
