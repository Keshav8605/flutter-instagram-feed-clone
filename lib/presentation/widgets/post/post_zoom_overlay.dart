import 'package:flutter/material.dart';

/// Instagram-style pinch-to-zoom overlay for post images.
class PostZoomOverlay extends StatefulWidget {
  /// The widget to make zoomable (typically an image).
  final Widget child;

  /// Minimum scale (cannot zoom out below this). Default: 1.0
  final double minScale;

  /// Maximum scale. Default: 3.0
  final double maxScale;

  const PostZoomOverlay({
    super.key,
    required this.child,
    this.minScale = 1.0,
    this.maxScale = 4.0, // A bit more zoom than 3.0
  });

  @override
  State<PostZoomOverlay> createState() => _PostZoomOverlayState();
}

class _PostZoomOverlayState extends State<PostZoomOverlay>
    with SingleTickerProviderStateMixin {
  final TransformationController _transformationController =
      TransformationController();
  late final AnimationController _animationController;
  Animation<Matrix4>? _animation;

  OverlayEntry? _overlayEntry;
  final GlobalKey _childKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    )..addListener(() {
        if (_animation != null) {
          _transformationController.value = _animation!.value;
        }
      });

    _transformationController.addListener(_onTransformationChanged);
  }

  @override
  void dispose() {
    _transformationController.removeListener(_onTransformationChanged);
    _transformationController.dispose();
    _animationController.dispose();
    _removeOverlay();
    super.dispose();
  }

  void _onTransformationChanged() {
    final bool isIdentity = _transformationController.value.isIdentity();

    if (isIdentity && _overlayEntry != null) {
      _removeOverlay();
    } else if (!isIdentity) {
      _showOrUpdateOverlay();
    }
  }

  void _showOrUpdateOverlay() {
    if (_overlayEntry == null) {
      _overlayEntry = OverlayEntry(
        builder: (context) {
          final RenderBox? renderBox =
              _childKey.currentContext?.findRenderObject() as RenderBox?;
          if (renderBox == null) return const SizedBox.shrink();

          final Offset position = renderBox.localToGlobal(Offset.zero);
          final Size size = renderBox.size;

          // Calculate current scale to adjust background opacity
          final double scale = _transformationController.value.getMaxScaleOnAxis();
          final double bgOpacity = ((scale - 1.0) / (widget.maxScale - 1.0)).clamp(0.0, 0.6);

          return Material(
            color: Colors.transparent,
            child: Stack(
              children: [
                // Dark translucent background
                Positioned.fill(
                  child: ColoredBox(
                    color: Colors.black.withValues(alpha: bgOpacity),
                  ),
                ),

                // Floating scaled image
                Positioned(
                  left: position.dx,
                  top: position.dy,
                  width: size.width,
                  height: size.height,
                  child: Transform(
                    transform: _transformationController.value,
                    alignment: Alignment.topLeft,
                    child: widget.child,
                  ),
                ),
              ],
            ),
          );
        },
      );
      Overlay.of(context).insert(_overlayEntry!);
      
      // Trigger visually hiding the inline child
      if (mounted) setState(() {});
    } else {
      _overlayEntry?.markNeedsBuild();
    }
  }

  void _removeOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry?.remove();
      _overlayEntry = null;
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isZooming = !_transformationController.value.isIdentity();

    return InteractiveViewer(
      transformationController: _transformationController,
      panEnabled: false, // Allows 1-finger horizontal scroll for PageView
      clipBehavior: Clip.none,
      minScale: widget.minScale,
      maxScale: widget.maxScale,
      onInteractionEnd: (details) {
        // Animate back to original scale and position
        _animation = Matrix4Tween(
          begin: _transformationController.value,
          end: Matrix4.identity(),
        ).animate(CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeOutCubic,
        ));
        _animationController.forward(from: 0);
      },
      child: Container(
        key: _childKey,
        // Hide the original inline child while the overlay is active
        child: Opacity(
          opacity: isZooming ? 0.0 : 1.0,
          child: widget.child,
        ),
      ),
    );
  }
}
