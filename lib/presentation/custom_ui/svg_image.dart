import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MySvgImage extends StatelessWidget {
  final String path;
  final double width;
  final double height;
  final Color color;
  final bool applyColorFilter;

  const MySvgImage({super.key, 
    required this.path,
    required this.width,
    required this.height,
    this.color = Colors.white,
    this.applyColorFilter = true,
  });

  const MySvgImage.toolbarIcon(
    this.path, {super.key, 
    this.width = 20,
    this.height = 20,
    this.applyColorFilter = true,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return applyColorFilter
        ? SvgPicture.asset(
            path,
            width: width,
            height: height,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          )
        : SvgPicture.asset(
            path,
            width: width,
            height: height,
          );
  }
}
