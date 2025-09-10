import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dotted_pattern_painter.dart';

class BeautifulTextField extends StatelessWidget {
  final TextEditingController controller;
  final bool isDarkMode;

  const BeautifulTextField({
    super.key,
    required this.controller,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDarkMode
              ? [
                  Colors.blueAccent.withOpacity(0.1),
                  Colors.purpleAccent.withOpacity(0.1),
                ]
              : [
                  Colors.blue.withOpacity(0.08),
                  Colors.lightBlue.withOpacity(0.08),
                ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          width: 1.5,
          color: isDarkMode
              ? Colors.blueAccent.withOpacity(0.3)
              : Colors.blue.withOpacity(0.3),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25.r),
          color: isDarkMode
              ? Colors.white.withOpacity(0.02)
              : Colors.black.withOpacity(0.02),
        ),
        child: CustomPaint(
          painter: DottedPatternPainter(isDarkMode: isDarkMode),
          child: TextField(
            controller: controller,
            style: TextStyle(
              color: isDarkMode ? Colors.white : Colors.black87,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 3,
            decoration: InputDecoration(
              hintText:
                  '✨ Describe your brilliant idea...\nExample: "A futuristic city with flying cars and neon lights under a purple sky"',
              hintStyle: TextStyle(
                color: isDarkMode ? Colors.white60 : Colors.black54,
                fontSize: 12.sp,
                fontStyle: FontStyle.italic,
              ),
              filled: true,
              fillColor: Colors.transparent,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25.r),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25.r),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 18.h,
              ),
              prefixIcon: Icon(
                Icons.edit,
                size: 20.sp,
                color: isDarkMode ? Colors.blueAccent : Colors.blue,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
