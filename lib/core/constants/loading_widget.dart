import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class WaveLoadingPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  WaveLoadingPainter({
    required this.animation,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    final waveHeight = size.height * 0.2;
    final waveLength = size.width;
    final phase = animation.value * 2 * math.pi;

    path.moveTo(0, size.height * 0.5);

    for (double x = 0; x <= size.width; x++) {
      final y = size.height * 0.5 + 
          waveHeight * math.sin((x / waveLength) * 2 * math.pi + phase);
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

enum LoadingType {
  circular,
  pulse,
  wave,
  dots,
  shimmer,
  breathing,
  bouncing,
}

class ModernLoadingWidget extends StatefulWidget {
  final LoadingType type;
  final String? message;
  final Color? primaryColor;
  final Color? secondaryColor;
  final double size;
  final bool showMessage;

  const ModernLoadingWidget({
    super.key,
    this.type = LoadingType.pulse,
    this.message,
    this.primaryColor,
    this.secondaryColor,
    this.size = 60.0,
    this.showMessage = true,
  });

  @override
  State<ModernLoadingWidget> createState() => _ModernLoadingWidgetState();
}

class _ModernLoadingWidgetState extends State<ModernLoadingWidget>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _secondaryController;
  late Animation<double> _animation;
  late Animation<double> _secondaryAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _secondaryController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    switch (widget.type) {
      case LoadingType.pulse:
        _animation = Tween<double>(begin: 0.5, end: 1.0).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        );
        _controller.repeat(reverse: true);
        break;

      case LoadingType.wave:
        _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        );
        _controller.repeat();
        break;

      case LoadingType.breathing:
        _animation = Tween<double>(begin: 0.8, end: 1.2).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        );
        _controller.repeat(reverse: true);
        break;

      default:
        _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
        _controller.repeat();
    }

    _secondaryAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _secondaryController, curve: Curves.easeInOut),
    );
    _secondaryController.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    _secondaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildLoadingAnimation(),
          if (widget.showMessage) ...[
            const SizedBox(height: 24),
            _buildLoadingText(),
          ],
        ],
      ),
    );
  }

  Widget _buildLoadingAnimation() {
    switch (widget.type) {
      case LoadingType.circular:
        return _buildCircularLoading();
      case LoadingType.pulse:
        return _buildPulseLoading();
      case LoadingType.wave:
        return _buildWaveLoading();
      case LoadingType.dots:
        return _buildDotsLoading();
      case LoadingType.shimmer:
        return _buildShimmerLoading();
      case LoadingType.breathing:
        return _buildBreathingLoading();
      case LoadingType.bouncing:
        return _buildBouncingLoading();
      default:
        return _buildPulseLoading();
    }
  }

  Widget _buildCircularLoading() {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: CircularProgressIndicator(
        strokeWidth: 4,
        backgroundColor: (widget.secondaryColor ?? AppColors.greyTextColor).withOpacity(0.2),
        valueColor: AlwaysStoppedAnimation<Color>(
          widget.primaryColor ?? AppColors.goldColor,
        ),
      ),
    );
  }

  Widget _buildPulseLoading() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: _animation.value,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  (widget.primaryColor ?? AppColors.goldColor).withOpacity(0.8),
                  (widget.primaryColor ?? AppColors.goldColor).withOpacity(0.2),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: (widget.primaryColor ?? AppColors.goldColor).withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Icon(
              Icons.hourglass_empty,
              size: widget.size * 0.4,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }

  Widget _buildWaveLoading() {
    return SizedBox(
      width: widget.size * 1.5,
      height: widget.size,
      child: CustomPaint(
        painter: WaveLoadingPainter(
          animation: _animation,
          color: widget.primaryColor ?? AppColors.goldColor,
        ),
      ),
    );
  }

  Widget _buildDotsLoading() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final delay = index * 0.2;
            final animationValue = (_controller.value - delay).clamp(0.0, 1.0);
            final scale = Curves.elasticOut.transform(animationValue);
            
            return Transform.scale(
              scale: scale,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.primaryColor ?? AppColors.goldColor,
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildShimmerLoading() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                (widget.primaryColor ?? AppColors.goldColor).withOpacity(0.1),
                (widget.primaryColor ?? AppColors.goldColor).withOpacity(0.8),
                (widget.primaryColor ?? AppColors.goldColor).withOpacity(0.1),
              ],
              stops: [
                0.0,
                _controller.value,
                1.0,
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBreathingLoading() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: _animation.value,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: (widget.primaryColor ?? AppColors.goldColor).withOpacity(0.2),
              border: Border.all(
                color: widget.primaryColor ?? AppColors.goldColor,
                width: 3,
              ),
            ),
            child: Center(
              child: Container(
                width: widget.size * 0.5,
                height: widget.size * 0.5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.primaryColor ?? AppColors.goldColor,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBouncingLoading() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final delay = index * 0.3;
            final animationValue = ((_controller.value - delay) % 1.0);
            final bounce = Curves.bounceOut.transform(animationValue.clamp(0.0, 1.0));
            
            return Transform.translate(
              offset: Offset(0, -20 * bounce),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      widget.primaryColor ?? AppColors.goldColor,
                      (widget.primaryColor ?? AppColors.goldColor).withOpacity(0.6),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildLoadingText() {
    return AnimatedBuilder(
      animation: _secondaryController,
      builder: (context, child) {
        return Opacity(
          opacity: 0.7 + (0.3 * _secondaryAnimation.value),
          child: Text(
            widget.message ?? 'loading'.tr,
            style: AppTextStyle.styleSize14Weight400.copyWith(
              color: AppColors.greyTextColor,
              letterSpacing: 1.2,
            ),
          ),
        );
      },
    );
  }
}
