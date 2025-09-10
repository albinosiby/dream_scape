import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class AnimatedBrainstormElement extends StatefulWidget {
  final IconData icon;
  final double size;
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final int delay;

  const AnimatedBrainstormElement({
    super.key,
    required this.icon,
    required this.size,
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.delay,
  });

  @override
  _AnimatedBrainstormElementState createState() =>
      _AnimatedBrainstormElementState();
}

class _AnimatedBrainstormElementState extends State<AnimatedBrainstormElement>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(
      begin: -5,
      end: 5,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          top: widget.top != null ? widget.top! + _animation.value : null,
          bottom: widget.bottom != null
              ? widget.bottom! + _animation.value
              : null,
          left: widget.left != null ? widget.left! + _animation.value : null,
          right: widget.right != null ? widget.right! + _animation.value : null,
          child: Transform.rotate(
            angle: _animation.value * 0.1,
            child: Container(
              width: widget.size * 2,
              height: widget.size * 2,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDarkMode
                    ? Colors.blueAccent.withOpacity(0.1)
                    : Colors.blue.withOpacity(0.1),
                border: Border.all(
                  color: isDarkMode
                      ? Colors.blueAccent.withOpacity(0.3)
                      : Colors.blue.withOpacity(0.3),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (isDarkMode ? Colors.blueAccent : Colors.blue)
                        .withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Icon(
                widget.icon,
                size: widget.size,
                color: isDarkMode ? Colors.blueAccent : Colors.blue,
              ),
            ),
          ),
        );
      },
    );
  }
}
