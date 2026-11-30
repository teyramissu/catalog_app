import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_image.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
    appBar: AppBar(
      title: Text(product.name,
        style: GoogleFonts.quicksand(fontWeight: FontWeight.w700)),
),      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(aspectRatio: 4 / 3, child: ProductImage(product: product)),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                    Text(product.name,
                        style: GoogleFonts.quicksand(
                            textStyle: text.headlineMedium, fontWeight: FontWeight.w700)),                      const SizedBox(height: 8),
                      Chip(
                      avatar: Icon(Icons.category, size: 18),
                      label: Text(product.category, style: GoogleFonts.quicksand()),
                        ),
                      const SizedBox(height: 8),
                      Text('₱${product.price.toStringAsFixed(2)}',
                        style: GoogleFonts.quicksand(
                          textStyle: text.titleLarge,
                            color: scheme.primary,
                             fontWeight: FontWeight.w700)),
                      Text(product.description, style: GoogleFonts.quicksand()),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
