import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'canvas_pattern_painter.dart';

class CanvasDisplayArea extends StatelessWidget {
  final bool isDarkMode;
  final bool isLoading;
  final Uint8List? imageData;
  final String errorMessage;

  const CanvasDisplayArea({
    super.key,
    required this.isDarkMode,
    required this.isLoading,
    required this.imageData,
    required this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 260.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 25,
            spreadRadius: 3,
            offset: const Offset(0, 6),
          ),
        ],
        color: isDarkMode ? Colors.grey[900] : Colors.grey[200],
        border: Border.all(
          color: isDarkMode
              ? Colors.blueAccent.withOpacity(0.4)
              : Colors.blue.withOpacity(0.4),
          width: 2,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDarkMode
                      ? [Colors.grey[850]!, Colors.grey[900]!]
                      : [Colors.grey[100]!, Colors.grey[200]!],
                ),
              ),
              child: CustomPaint(
                painter: CanvasPatternPainter(isDarkMode: isDarkMode),
              ),
            ),

            if (isLoading) _buildLoadingState(),
            if (imageData != null) _buildImageState(),
            if (errorMessage.isNotEmpty) _buildErrorState(),
            if (!isLoading && imageData == null && errorMessage.isEmpty)
              _buildEmptyState(),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: isDarkMode ? Colors.blueAccent : Colors.blue,
            strokeWidth: 3.w,
          ),
          SizedBox(height: 16.h),
          Text(
            'Weaving your idea...',
            style: TextStyle(
              fontSize: 14.sp,
              color: isDarkMode ? Colors.white70 : Colors.blue[700],
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            '✨ The magic is happening',
            style: TextStyle(
              fontSize: 12.sp,
              color: isDarkMode ? Colors.white60 : Colors.blue[600]!,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageState() {
    return Image.memory(imageData!, fit: BoxFit.contain);
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 40.sp, color: Colors.orange),
            SizedBox(height: 8.h),
            Text(
              'Oops!',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              errorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.sp, color: Colors.orange),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.palette,
            size: 60.sp,
            color: (isDarkMode ? Colors.blueAccent : Colors.blue).withOpacity(
              0.6,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Your Canvas Awaits',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white70 : Colors.blue[700]!,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Describe your vision and\nwatch it come to life',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              color: (isDarkMode ? Colors.white60 : Colors.blue[600]!)
                  .withOpacity(0.8),
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
