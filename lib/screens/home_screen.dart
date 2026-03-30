import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/shopify_service.dart';
import '../widgets/product_card.dart';
import '../widgets/hero_banner.dart';
import '../widgets/collection_carousel.dart';

const _categories = ['SHOES', 'HANDBAGS', 'ACCESSORIES', 'WEDDING', 'TRENDING'];
const _collections = ['THE VACATION SHOP', 'RAFFIA', 'BALLET', 'GOLDEN HOUR EDIT'];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ShopifyService _service = ShopifyService();
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = _service.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildHeader(),
            _buildCategoryNav(),
            const SliverToBoxAdapter(child: SizedBox(height: 12)),
            SliverToBoxAdapter(
              child: Image.asset(
                'assets/discount-hero.webp',
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 8)),
            const SliverToBoxAdapter(child: HeroBanner()),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
            const SliverToBoxAdapter(child: CollectionCarousel()),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
            _buildSectionTitle(),
            _buildProductGrid(),
            _buildCollectionChips(),
            _buildFooterBanners(),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              'assets/dolce_vita_logo.png',
              height: 28,
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.favorite_border, size: 22),
                  onPressed: () {},
                  color: const Color(0xFF1A1A1A),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                ),
                IconButton(
                  icon: const Icon(Icons.search, size: 22),
                  onPressed: () {},
                  color: const Color(0xFF1A1A1A),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                ),
                IconButton(
                  icon: const Icon(Icons.shopping_bag_outlined, size: 22),
                  onPressed: () {},
                  color: const Color(0xFF1A1A1A),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryNav() {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 44,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _categories.length,
          separatorBuilder: (_, _) => const SizedBox(width: 24),
          itemBuilder: (context, index) => Center(
            child: Text(
              _categories[index],
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A1A),
                letterSpacing: 0.8,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle() {
    return const SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Center(
          child: Text(
            'SELLING FAST',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1A1A1A),
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductGrid() {
    return SliverToBoxAdapter(
      child: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SizedBox(
              height: 300,
              child: Center(child: CircularProgressIndicator(strokeWidth: 1.5)),
            );
          }
          if (snapshot.hasError) {
            return SizedBox(
              height: 300,
              child: Center(
                child: Text(
                  'Error: ${snapshot.error}',
                  style: const TextStyle(color: Colors.red, fontSize: 13),
                ),
              ),
            );
          }
          final products = snapshot.data ?? [];
          if (products.isEmpty) {
            return const SizedBox(
              height: 300,
              child: Center(
                child: Text(
                  'No hay productos disponibles',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.68,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) => ProductCard(product: products[index]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCollectionChips() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _collections.map((label) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF1A1A1A), width: 1),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildFooterBanners() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
        child: Column(
          children: [
            _FooterBanner(
              label: 'JOIN [THE LIST] FOR\nVIP MEMBER PERKS',
              onTap: () {},
            ),
            const SizedBox(height: 8),
            _FooterBanner(
              label: 'DOWNLOAD THE APP\nFOR EARLY ACCESS',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterBanner extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _FooterBanner({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        color: const Color(0xFF1A1A1A),
        padding: const EdgeInsets.symmetric(vertical: 28),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 1,
            height: 1.6,
          ),
        ),
      ),
    );
  }
}
