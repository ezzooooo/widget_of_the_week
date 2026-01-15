import 'package:flutter/material.dart';

class MySizedBoxWidget extends StatefulWidget {
  const MySizedBoxWidget({super.key});

  @override
  State<MySizedBoxWidget> createState() => _MySizedBoxWidgetState();
}

class _MySizedBoxWidgetState extends State<MySizedBoxWidget> {
  @override
  Widget build(BuildContext context) {
    final size = const Size(100, 50);

    bool isExpanded = true;

    return Scaffold(
      appBar: AppBar(title: const Text('My Sized Box Widget')),
      body: SafeArea(
        child: Column(
          children: [
            isExpanded
                ? Container(width: 100, height: 100, color: Colors.red)
                : const SizedBox.shrink(),

            SizedBox.fromSize(
              size: size,
              child: Container(width: 100, height: 100, color: Colors.red),
            ),
            AppSpacing.h8,
            Container(width: 100, height: 100, color: Colors.blue),
            AppSpacing.h8,
            Row(
              children: [
                Container(width: 100, height: 100, color: Colors.green),
                AppSpacing.w8,
                Container(width: 100, height: 100, color: Colors.yellow),
                AppSpacing.w8,
                const SizedBox(width: 10),
                const SizedBox(width: 16),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

abstract final class AppSpacing {
  static const w8 = SizedBox(width: 8);
  static const h8 = SizedBox(height: 8);
}

Widget productImage(String? imageUrl) {
  if (imageUrl == null || imageUrl.isEmpty) {
    return Image.asset('assets/images/test.png');
  }

  return Image.asset(imageUrl);
}

class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return Image.asset('assets/images/test.png');
    }

    return Image.asset(imageUrl!);
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  double price = 0;
  String priceText = '';

  @override
  Widget build(BuildContext context) {
    if (price == 0) {
      priceText = '무료나눔';
    } else {
      priceText = formatPrice(price);
    }

    return Text(priceText);
  }

  String formatPrice(double price) {
    return price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }
}
