import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat();

    _animation = Tween<double>(
      begin: 0,
      end: -4 * 3.14159, // 2 повних оберти проти годинникової
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        context.go('/'); // Перехід на MovieListScreen
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.rotate(
              angle: _animation.value,
              child: Container(
                padding: EdgeInsets.all(20),
                child: SvgPicture.asset(
                  'assets/svg/loading.svg',
                  width: 200,
                  height: 200,
                  // colorFilter: ColorFilter.mode(
                  //   Colors.blue,
                  //   BlendMode.srcIn,
                  // ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
