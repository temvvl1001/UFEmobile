import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class IONetworkImage extends CachedNetworkImage {
  IONetworkImage({
    required String url,
    BoxFit fit = BoxFit.contain,
  }) : super(
          imageUrl: url,
          fit: fit,
          placeholder: (context, url) {
            return Image.asset('assets/images/img_placeholder.png');
          },
          errorWidget: (context, url, error) {
            return Image.asset('assets/images/img_placeholder.png');
          },
        );
}
