import 'package:elite_shop/common/Container/primary_header_container.dart';
import 'package:elite_shop/common/custom_shape/container/search_container.dart';
import 'package:elite_shop/common/product_card.dart';
import 'package:elite_shop/common/product_category/vertical_image_text.dart';
import 'package:elite_shop/common/text/section_heading.dart';
import 'package:elite_shop/features/homescreen/screens/widget/home_appBar.dart';
import 'package:elite_shop/features/homescreen/screens/widget/promo_slider.dart';
import 'package:elite_shop/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:elite_shop/features/homescreen/service/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  List<dynamic> products = [];
  List<dynamic> displayedProducts = [];
  bool isLoading = true;
  bool isLoadingMore = false;
  String? errorMessage;
  int itemsPerPage = 10;
  int currentPage = 1;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  @override
  void dispose() {
    products.clear();
    displayedProducts.clear();
    super.dispose();
  }

  void _fetchProducts() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });
      final data = await ApiService.fetchProducts();
      setState(() {
        products = data;
        currentPage = 1;
        displayedProducts = products.take(itemsPerPage).toList();
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString().replaceAll('Exception: ', '');
        isLoading = false;
      });
    }
  }

  void _loadMoreProducts() {
    if (isLoadingMore) return;
    if (displayedProducts.length >= products.length) return;

    setState(() => isLoadingMore = true);

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        final nextItems = products
            .skip(displayedProducts.length)
            .take(itemsPerPage)
            .toList();
        setState(() {
          displayedProducts.addAll(nextItems);
          isLoadingMore = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: EPrimaryHeaderContainer(
              height: 360,
              child: Column(
                children: [
                  const EHomeAppBar(),

                  const SizedBox(height: 32),

                  const ESearchContainer(text: "Search for products"),

                  const SizedBox(height: 24),

                  Padding(
                    padding: const EdgeInsets.only(left: ESizes.defaultSpace),
                    child: Column(
                      children: [
                        const ESectionHeading(
                          title: "Popular Categories",
                          showActionButton: false,
                          textColor: Colors.white,
                          onPressed: null,
                        ),

                        const SizedBox(height: 10),

                        SizedBox(
                          height: 80,
                          child: Builder(
                            builder: (context) {
                              final List<Map<String, String>> categories = [];
                              final seen = <String>{};

                              if (products.isNotEmpty) {
                                for (final p in products) {
                                  final cat = (p['category'] ?? 'Category')
                                      .toString();
                                  if (seen.contains(cat)) continue;
                                  seen.add(cat);

                                  categories.add({'title': cat});
                                }
                              }

                              int index = 1;

                              return ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: categories.length,
                                padding: const EdgeInsets.only(left: ESizes.sm),
                                itemBuilder: (_, idx) {
                                  final item = categories[idx];
                                  final img =
                                      "https://hadi.olivosoft.com/images/product_${index++}.jpg";
                                  final title = item['title'] ?? 'Category';
                                  return EVerticalImageText(
                                    image: img,
                                    title: title,
                                    textColor: Colors.white,
                                    onTap: () {},
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: EPromoSlider(
                banners: const [
                  "assets/banner_3.webp",
                  "assets/banner_4.jpg",
                  "assets/banner_5.jpg",
                  "assets/banner_6.jpg",
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ESectionHeading(
                title: "Popular Products",
                onPressed: () {},
                showActionButton: true,
              ),
            ),
          ),

          if (isLoading)
            const SliverFillRemaining(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: CircularProgressIndicator(),
                ),
              ),
            )
          else if (errorMessage != null)
            SliverFillRemaining(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: Colors.red,
                        size: 48,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        errorMessage!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _fetchProducts,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else if (displayedProducts.isEmpty)
            const SliverFillRemaining(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text("No products found"),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.61,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final product = displayedProducts[index];

                  String productName =
                      product['name'] ?? 'Product ${index + 1}';
                  String price = product['price']?.toString() ?? '0.00';
                  String? discount = product['discount_percent']?.toString();
                  String? brand = product['category'];

                  String? imageUrl = product['image'];

                  if (imageUrl == null || imageUrl.isEmpty) {
                    const baseImageUrl = "https://hadi.olivosoft.com/images";
                    final int? id = product['id'];
                    imageUrl = (id != null)
                        ? "$baseImageUrl/product_$id.png"
                        : null;
                  }

                  return EProductCardVertical(
                    productName: productName,
                    productPrice: price,
                    imageUrl: imageUrl,
                    discount: discount,
                    brand: brand,
                  );
                }, childCount: displayedProducts.length),
              ),
            ),

          if (displayedProducts.isNotEmpty &&
              displayedProducts.length < products.length)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(ESizes.spaceBtwSections),
                child: isLoadingMore
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(),
                        ),
                      )
                    : ElevatedButton(
                        onPressed: _loadMoreProducts,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 45),
                        ),
                        child: const Text('Load More Products'),
                      ),
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}
