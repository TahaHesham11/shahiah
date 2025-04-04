import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../core/consts/strings.dart';
import 'loader/app_loader.dart';

class CachedImage extends StatelessWidget {
  const CachedImage({
    this.imageUrl,
    this.height,
    this.width,
    this.fit,
    this.borderRadius,
    super.key,
  });

  final String? imageUrl;
  final double? height, width;
  final BoxFit? fit;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl!,
      height: height,
      width: width,
      imageBuilder: (c, i) => Container(
        decoration: BoxDecoration(
          borderRadius: borderRadius ?? BorderRadius.circular(8),
          image: DecorationImage(image: i, fit: fit),
        ),
      ),
      errorWidget: (context, _, error) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: borderRadius ?? BorderRadius.circular(8),
          image: DecorationImage(
            image: const NetworkImage(AppStrings.placeHolderImg),
            fit: fit,
          ),
        ),
      ),
      placeholder: (context, _) => const AppLoader(),
    );
  }
}
