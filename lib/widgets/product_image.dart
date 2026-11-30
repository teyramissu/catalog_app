import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.product, this.fit = BoxFit.cover});
  final Product product;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Image.asset(
      product.imagePath,
      fit: fit,
      semanticLabel: product.name,
      errorBuilder: (_, __, ___) => Container(
        color: scheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: Icon(Icons.image_not_supported, color: scheme.onSurfaceVariant),
      ),
    );
  }
}
