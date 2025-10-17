import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:overlay_support/overlay_support.dart';
import 'e_library_page.dart';
import 'cafeteria_page.dart';



class WalletScreen extends StatefulWidget {
  final String userName;

  const WalletScreen({super.key, required this.userName});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  int _selectedIndex = 0;
  late final List<Widget> _pages;

  String _filterType = "All"; // فلتر المعاملات
  final TextEditingController _searchController = TextEditingController();

  double _balance = 5420.75;

  List<Map<String, dynamic>> allTransactions = [
    {"title": "Add Money", "date": "2025-10-15", "amount": 200.0, "type": "credit"},
    {"title": "Cafeteria Purchase", "date": "2025-10-16", "amount": 15.5, "type": "debit"},
    {"title": "Subscription Payment", "date": "2025-10-17", "amount": 50.0, "type": "debit"},
    {"title": "Add Money", "date": "2025-10-18", "amount": 100.0, "type": "credit"},
    {"title": "Library Fine", "date": "2025-10-19", "amount": 10.0, "type": "debit"},
  ];

  @override
  void initState() {
    super.initState();
    _pages = [
      _walletPage(widget.userName),
      const CafeteriaPage(),
      //const SubscriptionPage(),
      const ELibraryPage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Map<String, dynamic>> get filteredTransactions {
    String query = _searchController.text.toLowerCase();
    return allTransactions.where((tx) {
      bool matchesType = _filterType == "All" || tx["type"] == _filterType.toLowerCase();
      bool matchesSearch = tx["title"].toLowerCase().contains(query);
      return matchesType && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey[500],
        backgroundColor: Colors.white,
        elevation: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.black87),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_cafe_outlined, color: Colors.orangeAccent),
            label: 'Cafeteria',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.subscriptions_outlined, color: Colors.teal),
            label: 'Subscription',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined, color: Colors.blueAccent),
            label: 'E-Library',
          ),
        ],
      ),
    );
  }

  Widget _walletPage(String userName) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFEDE7F6), Color(0xFFD1C4E9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 25),
              _buildVisaCard(userName)
                  .animate()
                  .fadeIn(duration: 700.ms)
                  .slide(begin: const Offset(0, 0.2), end: Offset.zero, duration: 700.ms)
                  .shake(hz: 2, duration: 500.ms),

              const SizedBox(height: 30),
              const Text(
                "Quick Actions",
                style: TextStyle(color: Colors.deepPurple, fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
              ).animate().fadeIn(duration: 500.ms).slide(begin: const Offset(-0.3, 0), end: Offset.zero, duration: 500.ms),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _actionButton(Icons.add, "Add Money", [Colors.blue, Colors.purple]),
                  _actionButton(Icons.send_outlined, "Send", [Colors.blue, Colors.teal]),
                  _actionButton(Icons.history, "History", [Colors.purpleAccent, Colors.blue]),
                ].map((w) => w.animate().fadeIn(duration: 400.ms).slide(begin: const Offset(0, 0.3), end: Offset.zero, duration: 400.ms)).toList(),
              ),

              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: "Search transactions",
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (_) {
                        setState(() {});
                      },
                    ).animate().fadeIn(duration: 400.ms).slide(begin: const Offset(0.3, 0), end: Offset.zero, duration: 400.ms),
                  ),
                  const SizedBox(width: 10),
                  DropdownButton<String>(
                    value: _filterType,
                    items: ["All", "Credit", "Debit"].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                    onChanged: (value) {
                      setState(() {
                        _filterType = value!;
                      });
                    },
                  ).animate().fadeIn(duration: 400.ms).slide(begin: const Offset(0.3, 0), end: Offset.zero, duration: 400.ms),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                "Recent Transactions",
                style: TextStyle(color: Colors.deepPurple, fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
              ).animate().fadeIn(duration: 500.ms).slide(begin: const Offset(-0.3, 0), end: Offset.zero, duration: 500.ms),

              const SizedBox(height: 15),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredTransactions.length,
                itemBuilder: (context, index) {
                  final tx = filteredTransactions[index];
                  bool isCredit = tx["type"] == "credit";
                  final delay = 100 * index;

                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TransactionDetailPage(transaction: tx),
                          ),
                        );
                      },
                      leading: CircleAvatar(
                        backgroundColor: isCredit ? Colors.green.shade100 : Colors.red.shade100,
                        child: Icon(
                          isCredit ? Icons.arrow_downward : Icons.arrow_upward,
                          color: isCredit ? Colors.green : Colors.red,
                        ),
                      ),
                      title: Text(tx["title"], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Poppins')),
                      subtitle: Text(tx["date"], style: const TextStyle(color: Colors.grey, fontSize: 14, fontFamily: 'Poppins')),
                      trailing: Text(
                        (isCredit ? "+" : "-") + "\$${tx["amount"].toStringAsFixed(2)}",
                        style: TextStyle(color: isCredit ? Colors.green : Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ).animate().fadeIn(duration: 400.ms, delay: delay.ms).slide(begin: const Offset(0.3, 0), end: Offset.zero, duration: 400.ms, delay: delay.ms),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon, String label, List<Color> colors) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            if (label == "Add Money") {
              _showAddMoneyDialog();
            }
          },
          borderRadius: BorderRadius.circular(50),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: colors),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
        ),
        const SizedBox(height: 8),
        Text(label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.deepPurple,
              fontFamily: 'Poppins',
            )),
      ],
    );
  }

  void _showAddMoneyDialog() {
    final TextEditingController _amountController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Money"),
          content: TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: "Enter amount"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                double? amount = double.tryParse(_amountController.text);
                if (amount != null && amount > 0) {
                  setState(() {
                    _balance += amount;
                    allTransactions.insert(0, {
                      "title": "Add Money",
                      "date": DateTime.now().toString().split(" ")[0],
                      "amount": amount,
                      "type": "credit",
                    });
                  });

                  showSimpleNotification(
                    Text("Successfully Added \$${amount.toStringAsFixed(2)}"),
                    background: Colors.green,
                  );

                  Navigator.pop(context);
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildVisaCard(String userName) {
    return Container(
      width: double.infinity,
      height: 210,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(colors: [Color(0xFF8E24AA),Color(0xD10937FF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        boxShadow: [BoxShadow(color: Colors.deepPurple.withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Container(
                width: 50,
                height: 40,
                decoration: BoxDecoration(color: Colors.orange[300], borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.credit_card, color: Colors.white, size: 25),
              ),
              const Text("VISA", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: 2)),
            ]),
            const Spacer(),
            const Text("**** **** **** 9283", style: TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 3, fontWeight: FontWeight.w500)),
            const SizedBox(height: 15),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text("Card Holder", style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 5),
                Text(userName, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ]),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                const Text("Balance", style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 5),
                Text("\$${_balance.toStringAsFixed(2)}", style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ]),
            ]),
          ],
        ),
      ),
    );
  }
}

// ---------------- Transaction Detail Page ----------------
class TransactionDetailPage extends StatelessWidget {
  final Map<String, dynamic> transaction;

  const TransactionDetailPage({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    bool isCredit = transaction["type"] == "credit";

    return Scaffold(
      appBar: AppBar(title: const Text("Transaction Details"), backgroundColor: Colors.deepPurple),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(transaction["title"], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.deepPurple, fontFamily: 'Poppins')),
          const SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("Type:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, fontFamily: 'Poppins')),
            Text(transaction["type"].toString().toUpperCase(), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isCredit ? Colors.green : Colors.red)),
          ]),
          const SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("Date:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, fontFamily: 'Poppins')),
            Text(transaction["date"], style: const TextStyle(fontSize: 18)),
          ]),
          const SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("Amount:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, fontFamily: 'Poppins')),
            Text("\$${transaction["amount"].toStringAsFixed(2)}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isCredit ? Colors.green : Colors.red)),
          ]),
        ]),
      ),
    );
  }
}

// // ---------------- الصفحات الأخرى ----------------
// class CafeteriaPage extends StatelessWidget {
//   const CafeteriaPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return _buildSimplePage("Cafeteria", Icons.local_cafe_outlined);
//   }
// }
//
// class SubscriptionPage extends StatelessWidget {
//   const SubscriptionPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return _buildSimplePage("Subscription", Icons.subscriptions);
//   }
// }

// ---------------- ويدجت موحدة لتصميم الصفحات ----------------
Widget _buildSimplePage(String title, IconData icon) {
  return Scaffold(
    backgroundColor: Colors.grey[50],
    appBar: AppBar(
      backgroundColor: Colors.deepPurple,
      title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
      centerTitle: true,
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 90, color: Colors.deepPurple).animate().fadeIn(duration: 600.ms).scaleXY(begin: 0.8, end: 1.0, duration: 600.ms),
          const SizedBox(height: 20),
          Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.deepPurple, fontFamily: 'Poppins'))
              .animate()
              .fadeIn(duration: 600.ms)
              .slide(begin: const Offset(0, 0.2), end: Offset.zero, duration: 600.ms),
        ],
      ),
    ),
  );
}
