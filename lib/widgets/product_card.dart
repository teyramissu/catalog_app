import 'package:flutter/material.dart';
import '../models/product.dart';
import '../pages/product_detail_page.dart';
import 'product_image.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(aspectRatio: 1, child: ProductImage(product: product)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name,
    style: GoogleFonts.quicksand(
        textStyle: text.titleMedium, fontWeight: FontWeight.w700),
    maxLines: 2,
    overflow: TextOverflow.ellipsis),
                    Text('₱${product.price.toStringAsFixed(2)}',
    style: GoogleFonts.quicksand(textStyle: text.bodyMedium),
    maxLines: 1,
    overflow: TextOverflow.ellipsis),
     ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
