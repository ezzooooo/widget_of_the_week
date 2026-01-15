import 'package:flutter/material.dart';

/// 디자인 토큰
class _DesignTokens {
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color backgroundColor = Colors.white;
  static const Color borderColor = Color(0xFFE5E7EB);
  static const Color secondaryColor = Color(0xFF2ECC71); // 인증마크 색상
  static const Color likedColor = Color(0xFFEF4444); // 좋아요 빨간색

  static const TextStyle productName = TextStyle(
    fontFamily: 'Pretendard',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: textPrimary,
  );

  static const TextStyle productPrice = TextStyle(
    fontFamily: 'Pretendard',
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: textPrimary,
  );
}

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _DesignTokens.backgroundColor,
      appBar: const _CustomAppBar(),
      body: const _ProductGrid(),
      floatingActionButton: const _FloatingAddButton(),
    );
  }
}

/// 상단 앱바 (TechCheck 로고 + 좋아요/장바구니 아이콘)
class _CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _CustomAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(48);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: _DesignTokens.backgroundColor,
        border: Border(
          bottom: BorderSide(color: _DesignTokens.borderColor, width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // TechCheck 로고
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Pretendard',
                  ),
                  children: [
                    TextSpan(
                      text: 'Tech',
                      style: TextStyle(color: _DesignTokens.secondaryColor),
                    ),
                    TextSpan(
                      text: 'C',
                      style: TextStyle(color: _DesignTokens.secondaryColor),
                    ),
                    TextSpan(
                      text: 'heck',
                      style: TextStyle(color: _DesignTokens.textPrimary),
                    ),
                  ],
                ),
              ),
              // 아이콘 영역 (좋아요, 장바구니)
              Row(
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(
                      Icons.favorite_outline,
                      color: _DesignTokens.textPrimary,
                      size: 24,
                    ),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: _DesignTokens.textPrimary,
                      size: 24,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 상품 그리드
class _ProductGrid extends StatelessWidget {
  const _ProductGrid();

  @override
  Widget build(BuildContext context) {
    final products = [
      _Product(
        name: '맥북',
        price: 800000,
        imageUrl: 'https://picsum.photos/seed/macbook/166/157',
        isVerified: true,
        isLiked: false,
      ),
      _Product(
        name: '그래픽카드',
        price: 1600000,
        imageUrl: 'https://picsum.photos/seed/gpu/166/157',
        isVerified: false,
        isLiked: false,
      ),
      _Product(
        name: '게이밍 컴퓨터',
        price: 1350000,
        imageUrl: 'https://picsum.photos/seed/gaming/166/157',
        isVerified: false,
        isLiked: false,
      ),
      _Product(
        name: '경복궁',
        price: 10000,
        imageUrl: 'https://picsum.photos/seed/palace/166/157',
        isVerified: false,
        isLiked: true, // 좋아요됨
      ),
      _Product(
        name: '갤럭시폴드',
        price: 400000,
        imageUrl: 'https://picsum.photos/seed/fold/166/157',
        isVerified: false,
        isLiked: false,
      ),
      _Product(
        name: '램',
        price: 300000,
        imageUrl: 'https://picsum.photos/seed/ram/166/157',
        isVerified: false,
        isLiked: false,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // 화면 너비에 따라 열 개수 조정
        final crossAxisCount = _calculateCrossAxisCount(constraints.maxWidth);

        // 카드 비율 계산: 이미지(165.5x157) + 상품명(19) + 가격(19) + 간격(2+2)
        // 총 높이 ≈ 199, 너비 165.5 → 비율 ≈ 0.83
        const childAspectRatio = 165.5 / 199;

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12,
            mainAxisSpacing: 16,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return _ProductCard(product: products[index]);
          },
        );
      },
    );
  }

  int _calculateCrossAxisCount(double width) {
    if (width >= 900) return 4;
    if (width >= 600) return 3;
    return 2;
  }
}

/// 상품 데이터 모델
class _Product {
  final String name;
  final int price;
  final String imageUrl;
  final bool isLiked;
  final bool isVerified;

  const _Product({
    required this.name,
    required this.price,
    required this.imageUrl,
    this.isLiked = false,
    this.isVerified = false,
  });
}

/// 상품 카드 위젯
class _ProductCard extends StatelessWidget {
  final _Product product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 상품 이미지 (165.5 x 157 비율 ≈ 1.054)
        Expanded(
          child: AspectRatio(
            aspectRatio: 165.5 / 157,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                image: DecorationImage(
                  image: NetworkImage(product.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 12,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      // 좋아요 기능
                    },
                    child: Icon(
                      product.isLiked ? Icons.favorite : Icons.favorite_outline,
                      color: product.isLiked
                          ? _DesignTokens.likedColor
                          : Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        // 상품명 + 인증마크
        Row(
          children: [
            Flexible(
              child: Text(
                product.name,
                style: _DesignTokens.productName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (product.isVerified) ...[
              const SizedBox(width: 4),
              const Icon(
                Icons.check_circle,
                color: _DesignTokens.secondaryColor,
                size: 14,
              ),
            ],
          ],
        ),
        const SizedBox(height: 2),
        // 가격
        Text(_formatPrice(product.price), style: _DesignTokens.productPrice),
      ],
    );
  }

  String _formatPrice(int price) {
    final formatted = price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
    return '$formatted원';
  }
}

/// 플로팅 액션 버튼 (72x72, Plus circle solid)
class _FloatingAddButton extends StatelessWidget {
  const _FloatingAddButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      height: 72,
      child: FloatingActionButton(
        onPressed: () {
          // 상품 등록 기능
        },
        backgroundColor: _DesignTokens.secondaryColor,
        shape: const OvalBorder(),
        elevation: 4,
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
    );
  }
}

/// 앱에서 사용할 수 있는 홈 페이지
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProductListPage();
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<String> itemList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: itemList.isEmpty ? EmptyView() : TodoView(),
    );
  }
}

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class TodoView extends StatelessWidget {
  const TodoView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
