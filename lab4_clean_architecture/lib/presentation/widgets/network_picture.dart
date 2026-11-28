import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NetworkPicture extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const NetworkPicture(
      this.url, {
        super.key,
        this.width,
        this.height,
        this.fit = BoxFit.cover,
      });

  bool get _isSvg => Uri.tryParse(url)?.path.endsWith('.svg') ?? false;

  Widget _placeholder() => SizedBox(
    width: width,
    height: height,
    child: const Center(
      child: SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    ),
  );

  Widget _error() => SizedBox(
    width: width,
    height: height,
    child: const Center(
      child: Icon(Icons.broken_image_outlined, color: Colors.grey),
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (_isSvg) {
      return SvgPicture.network(
        url,
        width: width,
        height: height,
        fit: fit,
        placeholderBuilder: (_) => _placeholder(),
      );
    }
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (_, child, progress) =>
      progress == null ? child : _placeholder(),
      errorBuilder: (_, __, ___) => _error(),
    );
  }
}