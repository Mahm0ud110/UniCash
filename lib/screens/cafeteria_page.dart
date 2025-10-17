import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CafeteriaPage extends StatefulWidget {
  const CafeteriaPage({super.key});

  @override
  State<CafeteriaPage> createState() => _CafeteriaPageState();
}

class _CafeteriaPageState extends State<CafeteriaPage> {
  String _selectedCategory = "All";
  List<Map<String, dynamic>> _cart = [];
  final TextEditingController _searchController = TextEditingController(); // 👈 للتحكم في البحث

  final List<Map<String, dynamic>> _categories = [
    {"name": "All", "icon": Icons.all_inclusive},
    {"name": "Drinks", "icon": Icons.local_drink},
    {"name": "Meals", "icon": Icons.fastfood},
    {"name": "Desserts", "icon": Icons.cake},
  ];

  final List<Map<String, dynamic>> _products = [
    {"name": "Coke", "category": "Drinks", "price": 10.0, "image": "https://cdn-icons-png.flaticon.com/512/219/219969.png"},
    {"name": "Burger", "category": "Meals", "price": 30.0, "image": "https://cdn-icons-png.flaticon.com/512/1046/1046784.png"},
    {"name": "Pizza", "category": "Meals", "price": 45.0, "image": "https://cdn-icons-png.flaticon.com/512/1046/1046786.png"},
    {"name": "Cake", "category": "Desserts", "price": 20.0, "image": "https://cdn-icons-png.flaticon.com/512/3075/3075977.png"},
    {"name": "Juice", "category": "Drinks", "price": 15.0, "image": "https://cdn-icons-png.flaticon.com/512/135/135620.png"},
  ];

  // 🔍 دالة تصفية المنتجات حسب البحث والفئة
  List<Map<String, dynamic>> get _filteredProducts {
    String query = _searchController.text.toLowerCase();
    return _products.where((p) {
      bool matchesCategory = _selectedCategory == "All" || p["category"] == _selectedCategory;
      bool matchesSearch = p["name"].toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  double get _totalPrice {
    double sum = 0;
    for (var item in _cart) sum += item["price"];
    return sum;
  }

  String get _orderNumber {
    return DateTime.now().millisecondsSinceEpoch.toString().substring(7);
  }

  int get _estimatedTime {
    return 5 * _cart.length;
  }

  void _addToCart(Map<String, dynamic> product) {
    setState(() {
      _cart.add(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${product["name"]} added to cart!")),
    );
  }

  void _clearCart() {
    setState(() {
      _cart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9f9f9),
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
                  colors: [Color(0xFF0865B1), Color(0xff2575fc)],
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
                children: const [
                  Text(
                    "Cafeteria",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Icon(Icons.shopping_cart, color: Colors.white, size: 28),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 🔍 Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Search items...",
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
                onChanged: (_) {
                  setState(() {}); // لتحديث القائمة عند الكتابة
                },
              ),
            ),

            const SizedBox(height: 12),

            // Categories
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
                        color: isSelected ? Colors.blue : Colors.white,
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
                          color: Colors.white,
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
                              child: Image.network(
                                product["image"].trim(), // 👈 لإزالة المسافات الزائدة في الرابط
                                height: 100,
                                width: double.infinity,
                                fit: BoxFit.contain,
                              ).animate()
                                  .fadeIn(duration: 400.ms)
                                  .scaleXY(begin: 0.8, end: 1.0, duration: 400.ms),
                            ),
                            const SizedBox(height: 6),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Text(
                                product["name"],
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                              child: Text(
                                "\$${product["price"]}",
                                style: const TextStyle(fontSize: 12, color: Colors.black54),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () => _addToCart(product),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.lightBlue[300],
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                              ),
                              child: const Text(
                                "Add",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Order Summary Bar
            if (_cart.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, -3))
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Items: ${_cart.length}",
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        Text("Total: \$${_totalPrice.toStringAsFixed(2)}",
                            style: const TextStyle(color: Colors.white)),
                        Text("Order #: $_orderNumber",
                            style: const TextStyle(color: Colors.white)),
                        Text("ETA: $_estimatedTime mins",
                            style: const TextStyle(color: Colors.white)),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: _clearCart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text("Clear Cart", style: TextStyle(color: Colors.blue)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}