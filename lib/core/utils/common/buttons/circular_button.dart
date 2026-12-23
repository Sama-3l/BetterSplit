import 'package:bettersplitapp/core/utils/constants/theme.dart';
import 'package:flutter/material.dart';

class CircularButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color color;
  final Color? backgroundColor;
  final double size;

  const CircularButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.color = Colors.white,
    this.backgroundColor,
    this.size = 40.0,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        customBorder:
            const CircleBorder(), // keeps splash and highlight circular
        highlightColor: ColorsConstants.accentGreen.withValues(alpha: 0.3),
        splashColor: ColorsConstants.accentGreen.withValues(alpha: 0.4),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: backgroundColor ?? ColorsConstants.backgroundBlack,
              border: Border.all(color: color, width: 1),
            ),
            child: Icon(icon, color: color, size: 12 * (size / 40)),
          ),
        ),
      ),
    );
  }
}
