import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class AppTextStyles {
  // --- Onboarding Title ---
  static TextStyle bold24Black = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w800, // ExtraBold
    fontSize: 24.sp,
    height: 1.0, // line-height: 100%
    color: Colors.black,
  );

  // --- Onboarding Subtitle ---
  static TextStyle semiBold14Grey = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w600, // SemiBold
    fontSize: 14.sp,
    height: 1.71, // 24px / 14px = 1.71
    letterSpacing: 14 * 0.02, // 2% letter-spacing
    color: Color(0xFFA8A8A9),
  );

  // --- Skip Button ---
  static TextStyle semiBold18Black = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w600,
    fontSize: 18.sp,
    height: 1.0,
    color: Colors.black,
  );

  // --- Next Button ---
  static TextStyle semiBold18Red = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w600,
    fontSize: 18.sp,
    height: 1.0,
    color: Color(0xFFF83758),
  );

  // --- Prev Button ---
  static TextStyle semiBold18Grey = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w600,
    fontSize: 18.sp,
    height: 1.0,
    color: Color(0xFFC4C4C4),
  );
}
