import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:security_hrms/gen/assets.gen.dart';

class CustomNetworkImage extends StatelessWidget {
  final String imageUrl;
  final Widget? placeholder;
  final Widget? errorWidget;
  final BoxFit? fit;
  final double? height;
  final double? width;
  final Duration? memCacheWidth;

  const CustomNetworkImage({
    Key? key,
    required this.imageUrl,
    this.placeholder,
    this.errorWidget,
    this.fit,
    this.height,
    this.width,
    this.memCacheWidth,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Default shimmer placeholder
    Widget defaultShimmerPlaceholder = Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(height: height, width: width, color: Colors.grey[300]),
    );

    return CachedNetworkImage(
      imageUrl: imageUrl,
      placeholder: (context, url) => placeholder ?? defaultShimmerPlaceholder,
      errorWidget: (context, url, error) =>
          errorWidget ?? Assets.images.hrmsLogo.image(),
      fit: fit,
      height: height,
      width: width,
    );
  }
}
