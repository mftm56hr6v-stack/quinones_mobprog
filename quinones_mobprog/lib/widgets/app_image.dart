import 'package:flutter/material.dart';

import '../constants.dart';

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.source,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackIcon = Icons.image,
  });

  final String? source;
  final double? width;
  final double? height;
  final BoxFit fit;
  final IconData fallbackIcon;

  bool get _isNetworkSource {
    final uri = Uri.tryParse(source?.trim() ?? '');
    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
  }

  Widget _fallback() {
    return Container(
      width: width,
      height: height,
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: Icon(fallbackIcon, color: AppColors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageSource = source?.trim() ?? '';
    if (imageSource.isEmpty) return _fallback();

    final image = _isNetworkSource
        ? Image.network(
            imageSource,
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (context, error, stackTrace) => _fallback(),
          )
        : Image.asset(
            imageSource,
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (context, error, stackTrace) => _fallback(),
          );
    return image;
  }
}