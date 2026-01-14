import 'package:flutter/material.dart';

class LoadingDots extends StatefulWidget {
  const LoadingDots({super.key});

  @override
  State<LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<LoadingDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    // 两个点的动画（延迟 0.6s）
    _animations = [
      Tween<double>(begin: 0.6, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.0, 1.0, curve: Curves.easeInOut),
        ),
      ),
      Tween<double>(begin: 0.6, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
        ),
      ),
    ];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < _animations.length; i++)
          AnimatedBuilder(
            animation: _animations[i],
            builder: (context, child) => Opacity(
              opacity: _animations[i].value * 0.6 + 0.4, // 透明度 0.4~1.0
              child: Container(
                margin: const EdgeInsets.only(left: 5),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(4),
                ),
                transform: Matrix4.identity()..scale(_animations[i].value), // 缩放 0.6~1.0
              ),
            ),
          ),
      ],
    );
  }
}