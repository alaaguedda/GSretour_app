import 'package:flutter/material.dart';

class CustomNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double? height;
  final double? width;
  final BoxFit fit;

  const CustomNetworkImage({
    Key? key,
    required this.imageUrl,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Uri? uri = Uri.tryParse(imageUrl);
    final bool isValidUrl = uri != null && (uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https'));

    if (!isValidUrl) {
      return Container(
        height: height,
        width: width,
        color: Colors.grey[300],
        child: Center(
          child: Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
        ),
      );
    }

    return Image.network(
  imageUrl,
  height: height,
  width: width,
  fit: fit,
  errorBuilder: (context, error, stackTrace) {
    print('Image load error: $error');
    return Container(
      height: height,
      width: width,
      color: Colors.grey[300],
      child: Center(
        child: Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
      ),
    );
  },
);

  }
}
