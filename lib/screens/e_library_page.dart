import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ELibraryPage extends StatefulWidget {
  const ELibraryPage({super.key});

  @override
  State<ELibraryPage> createState() => _ELibraryPageState();
}

class _ELibraryPageState extends State<ELibraryPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  String _selectedCategory = "All";

  final List<Map<String, dynamic>> _categories = [
    {"name": "All", "icon": Icons.all_inclusive},
    {"name": "Books", "icon": Icons.menu_book},
    {"name": "Stationery", "icon": Icons.edit},
    {"name": "Electronics", "icon": Icons.devices},
    {"name": "Fiction", "icon": Icons.book_online},
  ];

  final List<Map<String, dynamic>> _featured = [
    {
      "image": "https://cdn-icons-png.flaticon.com/512/29/29302.png",
      "title": "Physics Textbook"
    },
    {
      "image": "https://cdn-icons-png.flaticon.com/512/1076/1076073.png",
      "title": "Geometry Set"
    },
    {
      "image": "https://cdn-icons-png.flaticon.com/512/2991/2991115.png",
      "title": "Notebook Pack"
    },
  ];

  final List<Map<String, dynamic>> _products = [
    {
      "name": "Physics Textbook",
      "category": "Books",
      "price": 120.0,
      "rating": 4.5,
      "image": "https://cdn-icons-png.flaticon.com/512/29/29302.png",
    },
    {
      "name": "Geometry Set",
      "category": "Stationery",
      "price": 35.0,
      "rating": 4.0,
      "image": "https://cdn-icons-png.flaticon.com/512/1076/1076073.png",
    },
    {
      "name": "Notebook Pack",
      "category": "Stationery",
      "price": 25.0,
      "rating": 4.2,
      "image": "https://cdn-icons-png.flaticon.com/512/2991/2991115.png",
    },
    {
      "name": "Mechanical Pencil",
      "category": "Stationery",
      "price": 15.0,
      "rating": 3.8,
      "image": "https://cdn-icons-png.flaticon.com/512/2972/2972319.png",
    },
    {
      "name": "Math Textbook",
      "category": "Books",
      "price": 100.0,
      "rating": 4.7,
      "image": "https://cdn-icons-png.flaticon.com/512/29/29302.png",
    },
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    return _products.where((p) {
      final matchesCategory =
          _selectedCategory == "All" || p["category"] == _selectedCategory;
      final matchesSearch = p["name"]
          .toString()
          .toLowerCase()
          .contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      body: SafeArea(
        child: Column(
          children: [
            // AppBar
            Container(
              height: 80,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xff6a11cb), Color(0xff2575fc)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 4))
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "UniStore",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  Row(
                    children: const [
                      Icon(Icons.notifications_none, color: Colors.white, size: 28),
                      SizedBox(width: 16),
                      Icon(Icons.shopping_cart, color: Colors.white, size: 28),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Search Field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Search products...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 12),

            // Categories Scroll
            SizedBox(
              height: 70,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isSelected = cat["name"] == _selectedCategory;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = cat["name"];
                      });
                    },
                    child: AnimatedContainer(
                      duration: 300.ms,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xff6a11cb) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: const Offset(2, 4),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(cat["icon"], color: isSelected ? Colors.white : Colors.black54),
                          const SizedBox(width: 8),
                          Text(cat["name"],
                              style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.black87,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // Featured Carousel
            CarouselSlider(
              options: CarouselOptions(
                height: 150,
                autoPlay: true,
                enlargeCenterPage: true,
              ),
              items: _featured.map((item) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: Colors.blue[600],
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(2, 4))
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(item["image"], height: 100),
                      const SizedBox(width: 12),
                      Text(item["title"],
                          style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 12),

            // Products Grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  itemCount: _filteredProducts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.65,
                  ),
                  itemBuilder: (context, index) {
                    final product = _filteredProducts[index];
                    return GestureDetector(
                      onTap: () {},
                      child: AnimatedContainer(
                        duration: 300.ms,
                        decoration: BoxDecoration(
                          color: Colors.white38,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(2, 4))
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                              child: Image.network(product["image"],
                                  height: 100, width: double.infinity, fit: BoxFit.contain)
                                  .animate()
                                  .fadeIn(duration: 400.ms)
                                  .scaleXY(begin: 0.8, end: 1.0, duration: 400.ms),
                            ),
                            const SizedBox(height: 6),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Text(product["name"],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: Colors.black87)),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(5, (i) {
                                double rating = product["rating"];
                                return Icon(
                                  i < rating.floor()
                                      ? Icons.star
                                      : i < rating ? Icons.star_half : Icons.star_border,
                                  color: Colors.yellow[700],
                                  size: 14,
                                );
                              }),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                              child: Text("\$${product["price"]}",
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.black87)),
                            ),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0865B1),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6)),
                              child: const Text("Add to Cart",
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
