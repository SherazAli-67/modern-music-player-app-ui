import 'package:material_ui/material_ui.dart';

class AppAnimations {
  static const Duration enter = Duration(milliseconds: 450);
  static const Duration micro = Duration(milliseconds: 180);
  static const Duration page = Duration(milliseconds: 350);
  static const Duration ambient = Duration(milliseconds: 6000);

  static const Curve enterCurve = Curves.easeOutCubic;
  static const Curve pageCurve = Curves.easeInOut;
  static const Curve ctaCurve = Curves.easeOutBack;
}

/// Fades in and slides up after an optional [delay].
class FadeSlideIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset beginOffset;
  final Curve curve;

  const FadeSlideIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = AppAnimations.enter,
    this.beginOffset = const Offset(0, 0.06),
    this.curve = AppAnimations.enterCurve,
  });

  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final curved = CurvedAnimation(parent: _controller, curve: widget.curve);
    _opacity = curved;
    _offset = Tween<Offset>(
      begin: widget.beginOffset,
      end: Offset.zero,
    ).animate(curved);

    Future<void>.delayed(widget.delay, () {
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
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _offset, child: widget.child),
    );
  }
}

/// Scales down slightly while pressed, then invokes [onTap].
class PressScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double pressedScale;
  final Duration duration;

  const PressScale({
    super.key,
    required this.child,
    this.onTap,
    this.pressedScale = 0.96,
    this.duration = AppAnimations.micro,
  });

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _scale = Tween<double>(begin: 1, end: widget.pressedScale).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) => _controller.forward();

  void _onTapCancel() => _controller.reverse();

  void _onTapUp(TapUpDetails _) {
    _controller.reverse();
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: widget.onTap == null ? null : _onTapDown,
      onTapUp: widget.onTap == null ? null : _onTapUp,
      onTapCancel: widget.onTap == null ? null : _onTapCancel,
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}

/// Soft opacity pulse and slight drift for glow / atmosphere layers.
class AmbientGlow extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double drift;
  final double minOpacity;
  final bool reverse;

  const AmbientGlow({
    super.key,
    required this.child,
    this.duration = AppAnimations.ambient,
    this.drift = 12,
    this.minOpacity = 0.72,
    this.reverse = false,
  });

  @override
  State<AmbientGlow> createState() => _AmbientGlowState();
}

class _AmbientGlowState extends State<AmbientGlow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
    if (widget.reverse) {
      _controller.value = 0.5;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        final dx = widget.reverse ? -widget.drift * t : widget.drift * t;
        final dy = widget.reverse ? widget.drift * 0.6 * t : -widget.drift * 0.6 * t;
        final opacity =
            widget.minOpacity + (1 - widget.minOpacity) * (0.5 + 0.5 * (1 - (t - 0.5).abs() * 2));

        return Opacity(
          opacity: opacity.clamp(0.0, 1.0),
          child: Transform.translate(offset: Offset(dx, dy), child: child),
        );
      },
      child: widget.child,
    );
  }
}
