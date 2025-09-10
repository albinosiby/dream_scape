import 'dart:typed_data';
import 'package:dream_scape/widgets/about_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:blur/blur.dart';
import '../widgets/animated_brainstorm_element.dart';
import '../widgets/canvas_display_area.dart';
import '../widgets/beautiful_text_field.dart';
import '../widgets/animated_generate_button.dart';
import '../services/stability_ai_service.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const HomePage({super.key, required this.onToggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _promptController = TextEditingController();
  final StabilityAIService _aiService = StabilityAIService();

  bool _isLoading = false;
  Uint8List? _imageData;
  String _errorMessage = '';
  OverlayEntry? _toastOverlay;

  void _showToast(String message, {bool isError = false, IconData? icon}) {
    _hideToast();

    final overlay = Overlay.of(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    _toastOverlay = OverlayEntry(
      builder: (context) => Positioned(
        top: 50.h,
        left: 20.w,
        right: 20.w,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: isError
                  ? Colors.orange.withOpacity(0.9)
                  : isDarkMode
                  ? Colors.blueAccent.withOpacity(0.9)
                  : Colors.blue.withOpacity(0.9),
              borderRadius: BorderRadius.circular(25.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: isError
                    ? Colors.orangeAccent.withOpacity(0.3)
                    : isDarkMode
                    ? Colors.blueAccent.withOpacity(0.3)
                    : Colors.lightBlue.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon ?? (isError ? Icons.warning : Icons.lightbulb_outline),
                  size: 20.sp,
                  color: Colors.white,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    message,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(_toastOverlay!);
    Future.delayed(const Duration(seconds: 3), _hideToast);
  }

  void _hideToast() {
    _toastOverlay?.remove();
    _toastOverlay = null;
  }

  Future<void> _generateImage() async {
    if (_promptController.text.isEmpty) {
      _showToast(
        '💡 Please enter your brilliant idea!',
        icon: Icons.lightbulb_outline,
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _imageData = null;
      _errorMessage = '';
    });

    try {
      final imageData = await _aiService.generateImage(_promptController.text);
      setState(() {
        _imageData = imageData;
      });
      _showToast('🎨 Your masterpiece is ready!', icon: Icons.auto_awesome);
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
      _showToast(_errorMessage, isError: true, icon: Icons.error_outline);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _shareImage() async {
    if (_imageData == null) {
      _showToast('No image to share!', isError: true, icon: Icons.warning);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await _aiService.shareImage(_imageData!);
    } catch (e) {
      _showToast(e.toString(), isError: true, icon: Icons.error_outline);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _hideToast();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    void _showAboutDialog() {
      showDialog(
        context: context,
        builder: (context) => const CustomAboutDialog(),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            //Icon(Icons.lightbulb_outline, size: 24.sp, color: Colors.amber),
            //SizedBox(width: 8.w),
            Text(
              'Dream Scape 💫',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: widget.onToggleTheme,
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              size: 24.sp,
            ),
          ),
          IconButton(
            onPressed: _showAboutDialog,
            icon: Icon(Icons.info_outline, size: 24.sp),
            tooltip: 'About App',
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child:
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: isDarkMode
                          ? [const Color(0xFF0A0F2D), const Color(0xFF1A1F3E)]
                          : [const Color(0xFFE3F2FD), const Color(0xFFBBDEFB)],
                    ),
                  ),
                ).blurred(
                  blur: 2,
                  colorOpacity: 0.1,
                  overlay: Container(
                    color: isDarkMode
                        ? Colors.black.withOpacity(0.3)
                        : Colors.white.withOpacity(0.2),
                  ),
                ),
          ),

          AnimatedBrainstormElement(
            icon: Icons.lightbulb_outline,
            size: 30.sp,
            top: 50.h,
            left: 20.w,
            delay: 0,
          ),
          AnimatedBrainstormElement(
            icon: Icons.auto_awesome,
            size: 25.sp,
            top: 120.h,
            right: 30.w,
            delay: 300,
          ),
          AnimatedBrainstormElement(
            icon: Icons.psychology,
            size: 28.sp,
            top: 200.h,
            left: 40.w,
            delay: 600,
          ),
          AnimatedBrainstormElement(
            icon: Icons.palette,
            size: 30.sp,
            bottom: 160.h,
            left: 20.w,
            delay: 600,
          ),
          AnimatedBrainstormElement(
            icon: Icons.rocket_launch,
            size: 32.sp,
            bottom: 100.h,
            right: 20.w,
            delay: 900,
          ),

          Padding(
            padding: EdgeInsets.all(16.w),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Transform Your Ideas\nInto Visual Masterpieces',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : Colors.blue[900],
                        height: 1.3,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Describe your vision and watch AI bring it to life',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: isDarkMode ? Colors.white70 : Colors.blue[700],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 26.h),

                    CanvasDisplayArea(
                      isDarkMode: isDarkMode,
                      isLoading: _isLoading,
                      imageData: _imageData,
                      errorMessage: _errorMessage,
                    ),
                    SizedBox(height: 20.h),

                    // Share button below the canvas
                    if (_imageData != null) _buildShareButton(isDarkMode),
                    SizedBox(height: 20.h),

                    BeautifulTextField(
                      controller: _promptController,
                      isDarkMode: isDarkMode,
                    ),
                    SizedBox(height: 20.h),

                    _isLoading
                        ? _buildLoadingIndicator()
                        : AnimatedGenerateButton(onPressed: _generateImage),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShareButton(bool isDarkMode) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        gradient: LinearGradient(
          colors: isDarkMode
              ? [Colors.blue[800]!, Colors.blue[600]!]
              : [Colors.blue, Colors.lightBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: _shareImage,
        icon: Icon(Icons.share, size: 20.sp, color: Colors.white),
        label: Text(
          'Share Image',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 12.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: Column(
        children: [
          CircularProgressIndicator(
            color: Theme.of(context).colorScheme.primary,
            strokeWidth: 3.w,
          ),
          SizedBox(height: 12.h),
          Text(
            'Creating your vision...',
            style: TextStyle(
              fontSize: 12.sp,
              color: Theme.of(
                context,
              ).colorScheme.onBackground.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}
