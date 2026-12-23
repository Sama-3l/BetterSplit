import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class SlidePage<T> extends Page<T> {
  const SlidePage({
    required this.child,
    super.key,
    super.name,
    super.arguments,
  });

  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) => _SlideRoute<T>(this);
}

class _SlideRoute<T> extends PageRoute<T> {
  _SlideRoute(SlidePage<T> page) : super(settings: page);

  SlidePage<T> get _page => settings as SlidePage<T>;

  static final _slideIn = Tween(
    begin: const Offset(1, 0),
    end: Offset.zero,
  ).chain(CurveTween(curve: Curves.easeInOutCubic));
  static final _scaleBack = Tween(
    begin: 1.0,
    end: 0.92,
  ).chain(CurveTween(curve: Curves.easeInOutCubic));

  @override
  Duration get transitionDuration => const Duration(milliseconds: 350);
  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 300);
  @override
  bool get maintainState => true;
  @override
  Color? get barrierColor => null;
  @override
  String? get barrierLabel => null;

  @override
  TickerFuture didPush() {
    final future = super.didPush();
    // Hold at 0 until the new screen has built and laid out.
    controller!.stop(canceled: false);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      // Skip if it was popped or removed in the meantime.
      if (isActive && controller!.status == AnimationStatus.forward) {
        controller!.forward();
      }
    });
    return future;
  }

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => _page.child;

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SlideTransition(
      position: animation.drive(_slideIn),
      child: ColoredBox(
        color: Colors.black, // revealed around the shrinking screen
        child: ScaleTransition(
          scale: secondaryAnimation.drive(_scaleBack),
          child: child,
        ),
      ),
    );
  }
}
