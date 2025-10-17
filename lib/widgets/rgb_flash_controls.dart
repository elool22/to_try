// Fix: reusable RGB flash button components with icon/extended FAB variants.

import 'package:flutter/material.dart';

const _kFlashColors = [Colors.red, Colors.green, Colors.blue];

mixin _RgbFlashControllerMixin<T extends StatefulWidget> on State<T>, SingleTickerProviderStateMixin<T> {
  late final AnimationController flashController;
  late final Animation<Color?> flashAnimation;
  bool isFlashing = false;

  @override
  void initState() {
    super.initState();
    flashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 480),
    );
    flashAnimation = TweenSequence<Color?>([
      TweenSequenceItem(
        tween: ColorTween(begin: _kFlashColors[0], end: _kFlashColors[1]),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: _kFlashColors[1], end: _kFlashColors[2]),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: _kFlashColors[2], end: _kFlashColors[0]),
        weight: 1,
      ),
    ]).animate(CurvedAnimation(
      parent: flashController,
      curve: Curves.easeInOut,
    ));
    flashController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        stopFlash();
      }
    });
  }

  @override
  void dispose() {
    flashController.dispose();
    super.dispose();
  }

  void triggerFlash() {
    if (!mounted) return;
    setState(() {
      isFlashing = true;
    });
    flashController.forward(from: 0);
  }

  void stopFlash() {
    if (!mounted) return;
    setState(() {
      isFlashing = false;
    });
    flashController.reset();
  }
}

class RgbFlashButton extends StatefulWidget {
  const RgbFlashButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.icon,
  });

  const RgbFlashButton._({
    super.key,
    required this.onPressed,
    required this.child,
    this.icon,
  });

  const RgbFlashButton.icon({
    Key? key,
    required Widget icon,
    required Widget label,
    required VoidCallback? onPressed,
  }) : this._(
          key: key,
          icon: icon,
          child: label,
          onPressed: onPressed,
        );

  final VoidCallback? onPressed;
  final Widget child;
  final Widget? icon;

  @override
  State<RgbFlashButton> createState() => _RgbFlashButtonState();
}

class _RgbFlashButtonState extends State<RgbFlashButton>
    with SingleTickerProviderStateMixin, _RgbFlashControllerMixin<RgbFlashButton> {
  void _handlePressed() {
    triggerFlash();
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final defaultBackground = theme.colorScheme.primary;
    final defaultForeground = theme.colorScheme.onPrimary;

    return AnimatedBuilder(
      animation: flashController,
      builder: (context, child) {
        final animatedColor = isFlashing ? flashAnimation.value : null;
        return FilledButton(
          onPressed: widget.onPressed == null ? null : _handlePressed,
          style: FilledButton.styleFrom(
            backgroundColor: animatedColor ?? defaultBackground,
            foregroundColor: defaultForeground,
          ),
          child: child,
        );
      },
      child: widget.icon == null
          ? widget.child
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                widget.icon!,
                const SizedBox(width: 8),
                widget.child,
              ],
            ),
    );
  }
}

enum _RgbFabMode { regular, extended }

class RgbFlashFloatingActionButton extends StatefulWidget {
  const RgbFlashFloatingActionButton({
    Key? key,
    required VoidCallback? onPressed,
    required Widget icon,
    required Widget label,
    String? tooltip,
  }) : this._internal(
          key: key,
          onPressed: onPressed,
          icon: icon,
          label: label,
          tooltip: tooltip,
          mode: _RgbFabMode.extended,
        );

  const RgbFlashFloatingActionButton.icon({
    Key? key,
    required VoidCallback? onPressed,
    required Widget icon,
    String? tooltip,
  }) : this._internal(
          key: key,
          onPressed: onPressed,
          icon: icon,
          label: const SizedBox.shrink(),
          tooltip: tooltip,
          mode: _RgbFabMode.regular,
        );

  const RgbFlashFloatingActionButton._internal({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
    required this.tooltip,
    required _RgbFabMode mode,
  }) : _mode = mode;

  final VoidCallback? onPressed;
  final Widget icon;
  final Widget label;
  final String? tooltip;
  final _RgbFabMode _mode;

  @override
  State<RgbFlashFloatingActionButton> createState() =>
      _RgbFlashFloatingActionButtonState();
}

class _RgbFlashFloatingActionButtonState
    extends State<RgbFlashFloatingActionButton>
    with
        SingleTickerProviderStateMixin,
        _RgbFlashControllerMixin<RgbFlashFloatingActionButton> {
  void _handlePressed() {
    triggerFlash();
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final defaultBackground = theme.colorScheme.primary;
    final defaultForeground = theme.colorScheme.onPrimary;

    return AnimatedBuilder(
      animation: flashController,
      builder: (context, child) {
        final animatedColor = isFlashing ? flashAnimation.value : null;
        final backgroundColor = animatedColor ?? defaultBackground;

        if (widget._mode == _RgbFabMode.extended) {
          return FloatingActionButton.extended(
            onPressed: widget.onPressed == null ? null : _handlePressed,
            backgroundColor: backgroundColor,
            foregroundColor: defaultForeground,
            icon: widget.icon,
            label: widget.label,
            tooltip: widget.tooltip,
          );
        }

        return FloatingActionButton(
          onPressed: widget.onPressed == null ? null : _handlePressed,
          backgroundColor: backgroundColor,
          foregroundColor: defaultForeground,
          tooltip: widget.tooltip,
          child: widget.icon,
        );
      },
    );
  }
}
