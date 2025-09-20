import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;
  final double? aspectRatio;
  final double iconHolderSize;

  const ShimmerImage(
    this.url, {super.key, 
    required this.fit,
    this.width,
    this.height,
    this.aspectRatio,
    this.iconHolderSize = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Shimmer.fromColors(
          baseColor: Colors.grey[200]!,
          highlightColor: Colors.grey[100]!,
          child: aspectRatio != null
              ? AspectRatio(
                  aspectRatio: aspectRatio!,
                  child: Container(
                    child: _buildIcon(),
                  ),
                )
              : SizedBox(
                  width: width,
                  height: height,
                  child: _buildIcon(),
                ),
        ),
        aspectRatio != null
            ? AspectRatio(
                aspectRatio: aspectRatio!,
                child: Image.network(
                  url,
                  fit: fit,
                ),
              )
            : Image.network(
                url,
                width: width,
                height: height,
                fit: fit,
              ),
      ],
    );
  }

  Center _buildIcon() {
    return Center(
      child: Icon(
        Icons.crop_original,
        color: Colors.red,
        size: iconHolderSize,
      ),
    );
  }
}
