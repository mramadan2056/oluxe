import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class ModernShimmerWidget extends StatefulWidget {
  final Widget child;
  final bool enabled;
  /// Base color for the shimmer effect.
  /// 
  final Color? baseColor;
  final Color? highlightColor;
  final Duration period;

  const ModernShimmerWidget({
    super.key,
    required this.child,
    this.enabled = true,
    this.baseColor,
    this.highlightColor,
    this.period = const Duration(milliseconds: 1500),
  });

  @override
  State<ModernShimmerWidget> createState() => _ModernShimmerWidgetState();
}

class _ModernShimmerWidgetState extends State<ModernShimmerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.period,
      vsync: this,
    );
    _animation = Tween<double>(
      begin: -2.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOutCubic,
    ));
    
    if (widget.enabled) {
      _animationController.repeat();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return widget.child;
    }

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                widget.baseColor ?? AppColors.greyTextColor.withOpacity(0.1),
                widget.highlightColor ?? AppColors.goldColor.withOpacity(0.2),
                widget.baseColor ?? AppColors.greyTextColor.withOpacity(0.1),
              ],
              stops: [
                0.0,
                _animation.value,
                1.0,
              ],
              transform: GradientRotation(_animation.value * 0.5),
            ).createShader(bounds);
          },
          child: widget.child,
        );
      },
    );
  }
}
