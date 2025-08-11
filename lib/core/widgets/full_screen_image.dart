library full_screen_image_null_safe;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'dart:math';

class FullScreenWidget extends StatelessWidget {
  FullScreenWidget({
    required this.child,
    this.backgroundColor = Colors.black,
    this.backgroundIsTransparent = true,
    this.disposeLevel,
    this.imageUrl,
    this.heroTag,
    this.imageUrls,
    this.initialIndex = 0,
  });

  final Widget child;
  final Color backgroundColor;
  final bool backgroundIsTransparent;
  final DisposeLevel? disposeLevel;
  final String? imageUrl;
  final String? heroTag;
  final List<String>? imageUrls;
  final int initialIndex;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
        
        Navigator.push(
          context,
          PageRouteBuilder(
            opaque: false,
            barrierColor: backgroundIsTransparent
                ? Colors.white.withOpacity(0)
                : backgroundColor,
            pageBuilder: (BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
              return FadeTransition(
                opacity: animation,
                child: imageUrls != null && imageUrls!.isNotEmpty
                    ? FullScreenGalleryPage(
                        imageUrls: imageUrls!,
                        initialIndex: initialIndex,
                        backgroundColor: backgroundColor,
                        backgroundIsTransparent: backgroundIsTransparent,
                        disposeLevel: disposeLevel,
                        heroTag: heroTag != null ? '$heroTag-$initialIndex' : null,
                      )
                    : FullScreenPage(
                        child: child,
                        backgroundColor: backgroundColor,
                        backgroundIsTransparent: backgroundIsTransparent,
                        disposeLevel: disposeLevel,
                        imageUrl: imageUrl,
                        heroTag: heroTag,
                      ),
              );
            },
            transitionDuration: Duration(milliseconds: 400),
            reverseTransitionDuration: Duration(milliseconds: 300),
          ),
        ).then((_) {
          SystemChrome.setPreferredOrientations([
            DeviceOrientation.portraitUp,
            DeviceOrientation.portraitDown,
            DeviceOrientation.landscapeLeft,
            DeviceOrientation.landscapeRight,
          ]);
        });
      },
      child: heroTag != null 
          ? Hero(
              tag: imageUrls != null ? '$heroTag-$initialIndex' : heroTag!,
              child: child,
            )
          : child,
    );
  }
}

enum DisposeLevel { High, Medium, Low }

class FullScreenPage extends StatefulWidget {
  FullScreenPage({
    required this.child,
    this.backgroundColor = Colors.black,
    this.backgroundIsTransparent = true,
    this.disposeLevel = DisposeLevel.Medium,
    this.imageUrl,
    this.heroTag,
  });

  final Widget child;
  final Color backgroundColor;
  final bool backgroundIsTransparent;
  final DisposeLevel? disposeLevel;
  final String? imageUrl;
  final String? heroTag;

  @override
  _FullScreenPageState createState() => _FullScreenPageState();
}

class _FullScreenPageState extends State<FullScreenPage> with SingleTickerProviderStateMixin {
  double? initialPositionY = 0;
  double? currentPositionY = 0;
  double positionYDelta = 0;
  double opacity = 1;
  double disposeLimit = 150;
  late Duration animationDuration;
  bool isZooming = false;
  
  late AnimationController _animationController;
  late Animation<double> _uiAnimation;
  bool _uiVisible = true;
  
  bool _showBlueAnimation = false;
  double _blueAnimationOpacity = 0.0;
  
  double _currentZoomLevel = 1.0;
  double _maxZoomLevel = 4.0;
  double _minZoomLevel = 0.3;
  bool _isMaxZoom = false;
  bool _isMinZoom = false;
  
  bool _showEdgeFireAnimation = false;
  double _edgeAnimationIntensity = 0.0;
  
  // تصحيح Controller - استخدام قيم رقمية
  late PhotoViewController _photoViewController;

  @override
  void initState() {
    super.initState();
    setDisposeLevel();
    animationDuration = Duration.zero;
    
    // ✅ الحل الصحيح: استخدام قيمة رقمية للـ initialScale
    _photoViewController = PhotoViewController(initialScale: 1.0);
    _photoViewController.addIgnorableListener(_handleControllerScaleChange);
    
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 200),
    );
    
    _uiAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
    
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        hideUI();
      }
    });
  }

  @override
  void dispose() {
    _photoViewController.dispose();
    _animationController.dispose();
    super.dispose();
  }
  
  void _handleControllerScaleChange() {
    if (!mounted) return;
    
    final scale = _photoViewController.scale ?? 1.0;
    
    setState(() {
      _currentZoomLevel = scale;
      isZooming = scale > 1.02 || scale < 0.98;
      
      _isMaxZoom = scale >= _maxZoomLevel * 0.95;
      _isMinZoom = scale <= _minZoomLevel * 1.05;
      
      _updateEffectsBasedOnZoom(scale);
    });
  }
  
  void _updateEffectsBasedOnZoom(double scale) {
    if (_isMaxZoom) {
      _showEdgeFireAnimation = true;
      _edgeAnimationIntensity = 0.8;
      
      Future.delayed(Duration(milliseconds: 150), () {
        if (mounted && _isMaxZoom) {
          setState(() {
            _edgeAnimationIntensity = 0.6;
          });
          
          Future.delayed(Duration(milliseconds: 150), () {
            if (mounted && _isMaxZoom) {
              setState(() {
                _edgeAnimationIntensity = 0.8;
              });
            }
          });
        }
      });
    } else {
      if (_showEdgeFireAnimation) {
        setState(() {
          _edgeAnimationIntensity = 0.0;
        });
        Future.delayed(Duration(milliseconds: 300), () {
          if (mounted && !_isMaxZoom) {
            setState(() {
              _showEdgeFireAnimation = false;
            });
          }
        });
      }
    }
    
    if (scale != 1.0) {
      _showBlueAnimation = true;
      _blueAnimationOpacity = 0.3;
      Future.delayed(Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            _blueAnimationOpacity = 0.0;
          });
        }
      });
    }
  }

  void toggleUI() {
    setState(() {
      _uiVisible = !_uiVisible;
      if (_uiVisible) {
        _animationController.reverse();
        Future.delayed(Duration(seconds: 3), () {
          if (mounted && _uiVisible) {
            hideUI();
          }
        });
      } else {
        _animationController.forward();
      }
    });
  }

  void hideUI() {
    if (_uiVisible) {
      setState(() {
        _uiVisible = false;
        _animationController.forward();
      });
    }
  }

  void showUI() {
    if (!_uiVisible) {
      setState(() {
        _uiVisible = true;
        _animationController.reverse();
      });
    }
  }

  setDisposeLevel() {
    setState(() {
      if (widget.disposeLevel == DisposeLevel.High)
        disposeLimit = 300;
      else if (widget.disposeLevel == DisposeLevel.Medium)
        disposeLimit = 200;
      else
        disposeLimit = 100;
    });
  }

  void _startVerticalDrag(details) {
    if (!isZooming) {
      setState(() {
        initialPositionY = details.globalPosition.dy;
      });
    }
  }

  void _whileVerticalDrag(details) {
    if (!isZooming) {
      setState(() {
        currentPositionY = details.globalPosition.dy;
        positionYDelta = currentPositionY! - initialPositionY!;
        setOpacity();
      });
      showUI();
    }
  }

  setOpacity() {
    double tmp = positionYDelta < 0
        ? 1 - ((positionYDelta / 1000) * -1)
        : 1 - (positionYDelta / 1000);

    if (tmp > 1)
      opacity = 1;
    else if (tmp < 0)
      opacity = 0;
    else
      opacity = tmp;

    if (positionYDelta > disposeLimit || positionYDelta < -disposeLimit) {
      opacity = 0.5;
    }
  }

  _endVerticalDrag(DragEndDetails details) {
    if (!isZooming) {
      if (positionYDelta > disposeLimit || positionYDelta < -disposeLimit) {
        Navigator.of(context).pop();
      } else {
        setState(() {
          animationDuration = Duration(milliseconds: 300);
          opacity = 1;
          positionYDelta = 0;
        });

        Future.delayed(animationDuration).then((_) {
          setState(() {
            animationDuration = Duration.zero;
          });
        });
      }
    }
  }

  void _handleImageTap() {
    showUI();
    
    if (_currentZoomLevel <= 1.1) {
      final currentScale = _photoViewController.scale ?? 1.0;
      final newScale = (currentScale * 1.8).clamp(_minZoomLevel, _maxZoomLevel);
      _photoViewController.scale = newScale;
      
      setState(() {
        _showBlueAnimation = true;
        _blueAnimationOpacity = 0.4;
      });
      
      Future.delayed(Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            _blueAnimationOpacity = 0.0;
          });
        }
      });
    } else {
      _photoViewController.scale = 1.0;
      
      setState(() {
        _showBlueAnimation = true;
        _blueAnimationOpacity = 0.3;
      });
      
      Future.delayed(Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            _blueAnimationOpacity = 0.0;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.backgroundIsTransparent
          ? Colors.transparent
          : widget.backgroundColor,
      body: GestureDetector(
        onVerticalDragStart: (details) => _startVerticalDrag(details),
        onVerticalDragUpdate: (details) => _whileVerticalDrag(details),
        onVerticalDragEnd: (details) => _endVerticalDrag(details),
        onTap: _handleImageTap,
        child: Container(
          color: widget.backgroundColor.withOpacity(opacity),
          constraints: BoxConstraints.expand(
            height: MediaQuery.of(context).size.height,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              if (widget.imageUrl != null)
                Positioned.fill(
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 25.0, sigmaY: 25.0),
                    child: Opacity(
                      opacity: 0.6,
                      child: Image.network(
                        widget.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: widget.backgroundColor,
                        ),
                      ),
                    ),
                  ),
                ),
              
              AnimatedPositioned(
                duration: animationDuration,
                curve: Curves.easeOutCubic,
                top: 0 + positionYDelta,
                bottom: 0 - positionYDelta,
                left: 0,
                right: 0,
                child: _buildPhotoView(),
              ),
              
              AnimatedOpacity(
                opacity: _blueAnimationOpacity,
                duration: Duration(milliseconds: 300),
                child: _showBlueAnimation 
                    ? Container(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            colors: [
                              Colors.blue.withOpacity(0.3),
                              Colors.lightBlue.withOpacity(0.1),
                              Colors.transparent,
                            ],
                            center: Alignment.center,
                            radius: 1.0,
                          ),
                        ),
                      )
                    : Container(),
              ),
              
              AnimatedOpacity(
                opacity: _edgeAnimationIntensity,
                duration: Duration(milliseconds: 200),
                child: _showEdgeFireAnimation 
                    ? Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 20,
                            color: Colors.transparent,
                          ),
                          borderRadius: BorderRadius.circular(0),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.orange.withOpacity(0.7),
                              Colors.red.withOpacity(0.5),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(0.5),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: CustomPaint(
                          painter: FireEdgePainter(intensity: _edgeAnimationIntensity),
                        ),
                      )
                    : Container(),
              ),
              
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: FadeTransition(
                  opacity: _uiAnimation,
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildProfessionalBackButton(),
                          if (isZooming)
                            _buildZoomLevelIndicator(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfessionalBackButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
          child: Container(
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.0,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.05),
                ],
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(50),
                onTap: () => Navigator.of(context).pop(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(width: 4),
                      Text(
                        "back".tr,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildZoomLevelIndicator() {
    int zoomPercentage = (_currentZoomLevel * 100).round();
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.0,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.05),
                ],
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _isMaxZoom ? Icons.zoom_in_map : 
                  _isMinZoom ? Icons.zoom_out_map :
                  Icons.zoom_in,
                  color: _isMaxZoom ? Colors.orange : 
                        _isMinZoom ? Colors.red : Colors.white,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  "$zoomPercentage%",
                  style: TextStyle(
                    color: _isMaxZoom ? Colors.orange : 
                           _isMinZoom ? Colors.red : Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhotoView() {
    if (widget.imageUrl != null) {
      return PhotoView(
        imageProvider: NetworkImage(widget.imageUrl!),
        // ✅ الاستخدام الصحيح لـ PhotoViewComputedScale
        minScale: PhotoViewComputedScale.contained * 0.3,
        maxScale: PhotoViewComputedScale.covered * 4.0,
        initialScale: PhotoViewComputedScale.contained,
        controller: _photoViewController,
        heroAttributes: widget.heroTag != null 
            ? PhotoViewHeroAttributes(tag: widget.heroTag!) 
            : null,
        backgroundDecoration: BoxDecoration(
          color: Colors.transparent,
        ),
        loadingBuilder: (context, event) => Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (widget.child is Image)
                Opacity(
                  opacity: 0.5,
                  child: widget.child,
                ),
              CircularProgressIndicator(
                value: event == null
                    ? 0
                    : event.cumulativeBytesLoaded / (event.expectedTotalBytes ?? 1),
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
            ],
          ),
        ),
        errorBuilder: (context, error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.broken_image, color: Colors.white70, size: 48),
              SizedBox(height: 16),
              Text(
                "Failed to load image".tr,
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        basePosition: Alignment.center,
        disableGestures: false,
        tightMode: true,
        customSize: MediaQuery.of(context).size,
        gaplessPlayback: true,
        enableRotation: false,
      );
    } else {
      return GestureDetector(
        onTap: _handleImageTap,
        child: widget.heroTag != null
            ? Hero(tag: widget.heroTag!, child: widget.child)
            : widget.child,
      );
    }
  }
}

class FireEdgePainter extends CustomPainter {
  final double intensity;
  final Random random = Random();
  
  FireEdgePainter({required this.intensity});
  
  @override
  void paint(Canvas canvas, Size size) {
    _drawEdgeFlames(canvas, size, Alignment.topCenter);
    _drawEdgeFlames(canvas, size, Alignment.bottomCenter);
    _drawEdgeFlames(canvas, size, Alignment.centerLeft);
    _drawEdgeFlames(canvas, size, Alignment.centerRight);
  }
  
  void _drawEdgeFlames(Canvas canvas, Size size, Alignment alignment) {
    final width = size.width;
    final height = size.height;
    
    final flameHeight = 20.0 * intensity;
    final flameCount = (alignment == Alignment.topCenter || alignment == Alignment.bottomCenter) 
        ? (width / 30).round() 
        : (height / 30).round();
    
    for (int i = 0; i < flameCount; i++) {
      final paint = Paint()
        ..style = PaintingStyle.fill
        ..shader = RadialGradient(
          colors: [
            Colors.orange.withOpacity(0.9 * intensity),
            Colors.red.withOpacity(0.7 * intensity),
            Colors.transparent,
          ],
          stops: [0.1, 0.5, 1.0],
        ).createShader(Rect.fromLTWH(0, 0, flameHeight * 2, flameHeight * 2));
      
      double x, y;
      if (alignment == Alignment.topCenter) {
        x = i * (width / flameCount) + random.nextDouble() * 20 - 10;
        y = 0;
      } else if (alignment == Alignment.bottomCenter) {
        x = i * (width / flameCount) + random.nextDouble() * 20 - 10;
        y = height;
      } else if (alignment == Alignment.centerLeft) {
        x = 0;
        y = i * (height / flameCount) + random.nextDouble() * 20 - 10;
      } else {
        x = width;
        y = i * (height / flameCount) + random.nextDouble() * 20 - 10;
      }
      
      final path = Path();
      path.moveTo(x, y);
      
      if (alignment == Alignment.topCenter) {
        path.cubicTo(
          x - flameHeight * 0.7, y + flameHeight * 0.6,
          x + flameHeight * 0.7, y + flameHeight * 0.8,
          x, y + flameHeight * (1.0 + random.nextDouble() * 0.5),
        );
      } else if (alignment == Alignment.bottomCenter) {
        path.cubicTo(
          x - flameHeight * 0.7, y - flameHeight * 0.6,
          x + flameHeight * 0.7, y - flameHeight * 0.8,
          x, y - flameHeight * (1.0 + random.nextDouble() * 0.5),
        );
      } else if (alignment == Alignment.centerLeft) {
        path.cubicTo(
          x + flameHeight * 0.6, y - flameHeight * 0.7,
          x + flameHeight * 0.8, y + flameHeight * 0.7,
          x + flameHeight * (1.0 + random.nextDouble() * 0.5), y,
        );
      } else {
        path.cubicTo(
          x - flameHeight * 0.6, y - flameHeight * 0.7,
          x - flameHeight * 0.8, y + flameHeight * 0.7,
          x - flameHeight * (1.0 + random.nextDouble() * 0.5), y,
        );
      }
      
      canvas.drawPath(path, paint);
    }
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// **Gallery Class - مُحسن لإصلاح تغيير الصور**
class FullScreenGalleryPage extends StatefulWidget {
  final List<String> imageUrls;
  final int initialIndex;
  final Color backgroundColor;
  final bool backgroundIsTransparent;
  final DisposeLevel? disposeLevel;
  final String? heroTag;

  const FullScreenGalleryPage({
    Key? key,
    required this.imageUrls,
    this.initialIndex = 0,
    this.backgroundColor = Colors.black,
    this.backgroundIsTransparent = true,
    this.disposeLevel,
    this.heroTag,
  }) : super(key: key);

  @override
  _FullScreenGalleryPageState createState() => _FullScreenGalleryPageState();
}

class _FullScreenGalleryPageState extends State<FullScreenGalleryPage> with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late int _currentIndex;
  bool _isZooming = false;
  double _opacity = 1.0;
  double _disposeLimit = 150;
  
  late AnimationController _animationController;
  late Animation<double> _uiAnimation;
  bool _uiVisible = true;
  
  bool _showBlueAnimation = false;
  double _blueAnimationOpacity = 0.0;
  
  double _currentZoomLevel = 1.0;
  double _maxZoomLevel = 4.0;
  double _minZoomLevel = 0.3;
  bool _isMaxZoom = false;
  bool _isMinZoom = false;
  
  bool _showEdgeFireAnimation = false;
  double _edgeAnimationIntensity = 0.0;
  
  // ✅ إصلاح Controllers للصور المتعددة
  List<PhotoViewController> _controllers = [];
  bool _allowSwipe = true;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
    
    if (widget.disposeLevel == DisposeLevel.High)
      _disposeLimit = 300;
    else if (widget.disposeLevel == DisposeLevel.Medium)
      _disposeLimit = 200;
    else
      _disposeLimit = 100;
    
    // ✅ إنشاء Controllers صحيح لكل صورة
    _controllers = List.generate(
      widget.imageUrls.length,
      (_) => PhotoViewController(initialScale: 1.0), // استخدام double بدلاً من PhotoViewComputedScale
    );
    
    // ربط المستمع للصورة الأولى
    if (_controllers.isNotEmpty) {
      _controllers[_currentIndex].addIgnorableListener(_handleControllerScaleChange);
    }
    
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 200),
    );
    
    _uiAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
    
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        hideUI();
      }
    });
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }
  
  void _handleControllerScaleChange() {
    if (!mounted || _controllers.isEmpty) return;
    
    final scale = _controllers[_currentIndex].scale ?? 1.0;
    
    setState(() {
      _currentZoomLevel = scale;
      _isZooming = scale > 1.05 || scale < 0.95;
      
      // تحديد متى يتم إيقاف السحب
      _allowSwipe = scale <= 1.3;
      
      _isMaxZoom = scale >= _maxZoomLevel * 0.95;
      _isMinZoom = scale <= _minZoomLevel * 1.05;
      
      _updateEffectsBasedOnZoom(scale);
    });
  }
  
  void _updateEffectsBasedOnZoom(double scale) {
    if (_isMaxZoom) {
      _showEdgeFireAnimation = true;
      _edgeAnimationIntensity = 0.8;
      
      Future.delayed(Duration(milliseconds: 150), () {
        if (mounted && _isMaxZoom) {
          setState(() {
            _edgeAnimationIntensity = 0.6;
          });
          
          Future.delayed(Duration(milliseconds: 150), () {
            if (mounted && _isMaxZoom) {
              setState(() {
                _edgeAnimationIntensity = 0.8;
              });
            }
          });
        }
      });
    } else {
      if (_showEdgeFireAnimation) {
        setState(() {
          _edgeAnimationIntensity = 0.0;
        });
        Future.delayed(Duration(milliseconds: 300), () {
          if (mounted && !_isMaxZoom) {
            setState(() {
              _showEdgeFireAnimation = false;
            });
          }
        });
      }
    }
    
    if (scale != 1.0) {
      _showBlueAnimation = true;
      _blueAnimationOpacity = 0.3;
      Future.delayed(Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            _blueAnimationOpacity = 0.0;
          });
        }
      });
    }
  }

  void toggleUI() {
    setState(() {
      _uiVisible = !_uiVisible;
      if (_uiVisible) {
        _animationController.reverse();
        Future.delayed(Duration(seconds: 3), () {
          if (mounted && _uiVisible) {
            hideUI();
          }
        });
      } else {
        _animationController.forward();
      }
    });
  }

  void hideUI() {
    if (_uiVisible) {
      setState(() {
        _uiVisible = false;
        _animationController.forward();
      });
    }
  }

  void showUI() {
    if (!_uiVisible) {
      setState(() {
        _uiVisible = true;
        _animationController.reverse();
      });
    }
  }

  void _handleImageTap() {
    showUI();
    
    if (_controllers.isEmpty) return;
    
    if (_currentZoomLevel <= 1.1) {
      final currentScale = _controllers[_currentIndex].scale ?? 1.0;
      final newScale = (currentScale * 1.8).clamp(_minZoomLevel, _maxZoomLevel);
      _controllers[_currentIndex].scale = newScale;
      
      setState(() {
        _showBlueAnimation = true;
        _blueAnimationOpacity = 0.4;
      });
      
      Future.delayed(Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            _blueAnimationOpacity = 0.0;
          });
        }
      });
    } else {
      _controllers[_currentIndex].scale = 1.0;
      
      setState(() {
        _showBlueAnimation = true;
        _blueAnimationOpacity = 0.3;
        _allowSwipe = true;
      });
      
      Future.delayed(Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            _blueAnimationOpacity = 0.0;
          });
        }
      });
    }
  }

  // ✅ إصلاح الدالة الأساسية لتغيير الصور
  void _handlePageChanged(int index) {
    if (_controllers.isEmpty || index >= _controllers.length) return;
    
    // إزالة المستمع من الصورة الحالية
    if (_currentIndex < _controllers.length) {
      _controllers[_currentIndex].removeIgnorableListener(_handleControllerScaleChange);
    }
    
    setState(() {
      _currentIndex = index;
      
      // ✅ إعادة تعيين كاملة لجميع المتغيرات
      _showBlueAnimation = false;
      _blueAnimationOpacity = 0.0;
      _showEdgeFireAnimation = false;
      _edgeAnimationIntensity = 0.0;
      _isZooming = false;
      _allowSwipe = true; // السماح بالسحب دائماً عند تغيير الصورة
      
      // تحديث معلومات الزوم للصورة الجديدة
      final newScale = _controllers[index].scale ?? 1.0;
      _currentZoomLevel = newScale;
      _isZooming = newScale > 1.05 || newScale < 0.95;
      _isMaxZoom = newScale >= _maxZoomLevel * 0.95;
      _isMinZoom = newScale <= _minZoomLevel * 1.05;
    });
    
    // ربط المستمع للصورة الجديدة
    _controllers[index].addIgnorableListener(_handleControllerScaleChange);
    
    // تأثير بصري للانتقال
    Future.delayed(Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          _showBlueAnimation = true;
          _blueAnimationOpacity = 0.2;
        });
        
        Future.delayed(Duration(milliseconds: 400), () {
          if (mounted) {
            setState(() {
              _blueAnimationOpacity = 0.0;
            });
          }
        });
      }
    });
    
    showUI();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: GestureDetector(
        onTap: _handleImageTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 25.0, sigmaY: 25.0),
                child: Opacity(
                  opacity: 0.6,
                  child: Image.network(
                    widget.imageUrls.isNotEmpty 
                        ? widget.imageUrls[_currentIndex] 
                        : '',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: widget.backgroundColor,
                    ),
                  ),
                ),
              ),
            ),
            
            // ✅ PhotoViewGallery محسن
            PhotoViewGallery.builder(
              scrollPhysics: _allowSwipe 
                  ? BouncingScrollPhysics() 
                  : NeverScrollableScrollPhysics(),
              builder: (BuildContext context, int index) {
                final String heroTag = widget.heroTag != null 
                    ? '${widget.heroTag}-$index' 
                    : 'gallery-image-$index';
                
                return PhotoViewGalleryPageOptions(
                  imageProvider: NetworkImage(widget.imageUrls[index]),
                  // ✅ الاستخدام الصحيح لـ PhotoViewComputedScale
                  minScale: PhotoViewComputedScale.contained * _minZoomLevel,
                  maxScale: PhotoViewComputedScale.covered * _maxZoomLevel,
                  initialScale: PhotoViewComputedScale.contained,
                  controller: index < _controllers.length ? _controllers[index] : null,
                  heroAttributes: PhotoViewHeroAttributes(tag: heroTag),
                  disableGestures: false,
                  errorBuilder: (context, error, stackTrace) => Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.broken_image, color: Colors.white70, size: 48),
                        SizedBox(height: 16),
                        Text(
                          "Failed to load image",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                );
              },
              itemCount: widget.imageUrls.length,
              loadingBuilder: (context, event) => Center(
                child: CircularProgressIndicator(
                  value: event == null
                      ? 0
                      : event.cumulativeBytesLoaded / (event.expectedTotalBytes ?? 1),
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                ),
              ),
              backgroundDecoration: BoxDecoration(
                color: Colors.transparent,
              ),
              pageController: _pageController,
              onPageChanged: _handlePageChanged,
              enableRotation: false,
            ),
            
            // باقي العناصر البصرية
            AnimatedOpacity(
              opacity: _blueAnimationOpacity,
              duration: Duration(milliseconds: 300),
              child: _showBlueAnimation 
                  ? Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [
                            Colors.blue.withOpacity(0.3),
                            Colors.lightBlue.withOpacity(0.1),
                            Colors.transparent,
                          ],
                          center: Alignment.center,
                          radius: 1.0,
                        ),
                      ),
                    )
                  : Container(),
            ),
            
            AnimatedOpacity(
              opacity: _edgeAnimationIntensity,
              duration: Duration(milliseconds: 200),
              child: _showEdgeFireAnimation 
                  ? Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 20,
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(0),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.orange.withOpacity(0.7),
                            Colors.red.withOpacity(0.5),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: CustomPaint(
                        painter: FireEdgePainter(intensity: _edgeAnimationIntensity),
                      ),
                    )
                  : Container(),
            ),
            
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _uiAnimation,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildProfessionalBackButton(),
                        
                        Row(
                          children: [
                            _buildImageCounter(),
                            
                            if (_isZooming)
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: _buildZoomLevelIndicator(),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            
            PositionedDirectional(
              bottom: 20,
              start: 0,
              end: 0,
              child: FadeTransition(
                opacity: _uiAnimation,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    widget.imageUrls.length,
                    (index) => _buildDotIndicator(index),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfessionalBackButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
          child: Container(
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.0,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.05),
                ],
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(50),
                onTap: () => Navigator.of(context).pop(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(width: 4),
                      Text(
                        "back".tr,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageCounter() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.0,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.05),
                ],
              ),
            ),
            child: Text(
              "${_currentIndex + 1} / ${widget.imageUrls.length}",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildZoomLevelIndicator() {
    int zoomPercentage = (_currentZoomLevel * 100).round();
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.0,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.05),
                ],
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _isMaxZoom ? Icons.zoom_in_map : 
                  _isMinZoom ? Icons.zoom_out_map :
                  Icons.zoom_in,
                  color: _isMaxZoom ? Colors.orange : 
                        _isMinZoom ? Colors.red : Colors.white,
                  size: 18,
                ),
                SizedBox(width: 8),
                Text(
                  "$zoomPercentage%",
                  style: TextStyle(
                    color: _isMaxZoom ? Colors.orange : 
                           _isMinZoom ? Colors.red : Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDotIndicator(int index) {
    bool isActive = index == _currentIndex;
    
    return GestureDetector(
      onTap: () {
        _pageController.animateToPage(
          index,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        margin: EdgeInsets.symmetric(horizontal: 4),
        height: isActive ? 10 : 8,
        width: isActive ? 24 : 8,
        decoration: BoxDecoration(
          color: isActive ? Colors.blue : Colors.white.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
          boxShadow: isActive 
              ? [BoxShadow(
                  color: Colors.blue.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: Offset(0, 1),
                )]
              : null,
        ),
      ),
    );
  }
}
