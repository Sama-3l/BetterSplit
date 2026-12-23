import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vector_graphics/vector_graphics_compat.dart'
    show RenderingStrategy;

class RenderSvg extends StatelessWidget {
  const RenderSvg({
    super.key,
    required this.icon,
    required this.color,
    this.height,
    this.width,
    this.fit = BoxFit.contain,
  });

  final String icon;
  final double? height;
  final double? width;
  final Color color;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      icon,
      height: height,
      width: width,
      renderingStrategy: RenderingStrategy.raster,
      fit: fit,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
