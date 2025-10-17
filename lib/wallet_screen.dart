// // lib/screens/wallet_screen.dart
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:overlay_support/overlay_support.dart';
// import '../widgets/simple_page_builder.dart';
// import 'cafeteria_page.dart';
// import 'subscription_page.dart';
// import 'e_library_page.dart';
// import 'transaction_detail_page.dart';
//
// class WalletScreen extends StatefulWidget {
//   final String userName;
//
//   const WalletScreen({super.key, required this.userName});
//
//   @override
//   State<WalletScreen> createState() => _WalletScreenState();
// }
//
// class _WalletScreenState extends State<WalletScreen> {
//   int _selectedIndex = 0;
//   late final List<Widget> _pages;
//
//   String _filterType = "All";
//   final TextEditingController _searchController = TextEditingController();
//   double _balance = 5420.75;
//
//   List<Map<String, dynamic>> allTransactions = [
//     {"title": "Add Money", "date": "2025-10-15", "amount": 200.0, "type": "credit"},
//     {"title": "Cafeteria Purchase", "date": "2025-10-16", "amount": 15.5, "type": "debit"},
//     {"title": "Subscription Payment", "date": "2025-10-17", "amount": 50.0, "type": "debit"},
//     {"title": "Add Money", "date": "2025-10-18", "amount": 100.0, "type": "credit"},
//     {"title": "Library Fine", "date": "2025-10-19", "amount": 10.0, "type": "debit"},
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _pages = [
//       _walletPage(widget.userName),
//       const CafeteriaPage(),
//       const SubscriptionPage(),
//       const ELibraryPage(),
//     ];
//   }
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   List<Map<String, dynamic>> get filteredTransactions {
//     String query = _searchController.text.toLowerCase();
//     return allTransactions.where((tx) {
//       bool matchesType = _filterType == "All" || tx["type"] == _filterType.toLowerCase();
//       bool matchesSearch = tx["title"].toLowerCase().contains(query);
//       return matchesType && matchesSearch;
//     }).toList();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: Colors.deepPurple,
//         unselectedItemColor: Colors.grey[500],
//         backgroundColor: Colors.white,
//         elevation: 12,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.local_cafe_outlined), label: 'Cafeteria'),
//           BottomNavigationBarItem(icon: Icon(Icons.subscriptions_outlined), label: 'Subscription'),
//           BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), label: 'E-Library'),
//         ],
//       ),
//     );
//   }
//
//   Widget _walletPage(String userName) {
//     return Scaffold(
//       backgroundColor: Colors.transparent,
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Color(0xFFEDE7F6), Color(0xFFD1C4E9)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//         ),
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 25),
//               _buildVisaCard(userName)
//                   .animate()
//                   .fadeIn(duration: 700.ms)
//                   .slide(begin: const Offset(0, 0.2), end: Offset.zero, duration: 700.ms)
//                   .shake(hz: 2, duration: 500.ms),
//
//               const SizedBox(height: 30),
//               const Text(
//                 "Quick Actions",
//                 style: TextStyle(
//                   color: Colors.deepPurple,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   fontFamily: 'Poppins',
//                 ),
//               ).animate().fadeIn(duration: 500.ms).slide(
//                 begin: const Offset(-0.3, 0),
//                 end: Offset.zero,
//                 duration: 500.ms,
//               ),
//
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   _actionButton(Icons.add, "Add Money", [Colors.blue, Colors.purple]),
//                   _actionButton(Icons.send_outlined, "Send", [Colors.blue, Colors.teal]),
//                   _actionButton(Icons.history, "History", [Colors.purpleAccent, Colors.blue]),
//                 ]
//                     .map((w) => w
//                     .animate()
//                     .fadeIn(duration: 400.ms)
//                     .slide(begin: const Offset(0, 0.3), end: Offset.zero, duration: 400.ms))
//                     .toList(),
//               ),
//
//               const SizedBox(height: 30),
//               Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       controller: _searchController,
//                       decoration: InputDecoration(
//                         hintText: "Search transactions",
//                         prefixIcon: const Icon(Icons.search),
//                         filled: true,
//                         fillColor: Colors.white,
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(14),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                       onChanged: (_) => setState(() {}),
//                     ).animate().fadeIn(duration: 400.ms).slide(
//                       begin: const Offset(0.3, 0),
//                       end: Offset.zero,
//                       duration: 400.ms,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   DropdownButton<String>(
//                     value: _filterType,
//                     items: ["All", "Credit", "Debit"]
//                         .map((e) => DropdownMenuItem(value: e, child: Text(e)))
//                         .toList(),
//                     onChanged: (value) {
//                       setState(() {
//                         _filterType = value!;
//                       });
//                     },
//                   ).animate().fadeIn(duration: 400.ms).slide(
//                     begin: const Offset(0.3, 0),
//                     end: Offset.zero,
//                     duration: 400.ms,
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               const Text(
//                 "Recent Transactions",
//                 style: TextStyle(
//                   color: Colors.deepPurple,
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   fontFamily: 'Poppins',
//                 ),
//               ).animate().fadeIn(duration: 500.ms).slide(
//                 begin: const Offset(-0.3, 0),
//                 end: Offset.zero,
//                 duration: 500.ms,
//               ),
//
//               const SizedBox(height: 15),
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: filteredTransactions.length,
//                 itemBuilder: (context, index) {
//                   final tx = filteredTransactions[index];
//                   bool isCredit = tx["type"] == "credit";
//                   final delay = 100 * index;
//
//                   return Card(
//                     elevation: 2,
//                     margin: const EdgeInsets.symmetric(vertical: 6),
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//                     child: ListTile(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => TransactionDetailPage(transaction: tx),
//                           ),
//                         );
//                       },
//                       leading: CircleAvatar(
//                         backgroundColor: isCredit ? Colors.green.shade100 : Colors.red.shade100,
//                         child: Icon(
//                           isCredit ? Icons.arrow_downward : Icons.arrow_upward,
//                           color: isCredit ? Colors.green : Colors.red,
//                         ),
//                       ),
//                       title: Text(
//                         tx["title"],
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                           fontFamily: 'Poppins',
//                         ),
//                       ),
//                       subtitle: Text(
//                         tx["date"],
//                         style: const TextStyle(color: Colors.grey, fontSize: 14, fontFamily: 'Poppins'),
//                       ),
//                       trailing: Text(
//                         (isCredit ? "+" : "-") + "\$${tx["amount"].toStringAsFixed(2)}",
//                         style: TextStyle(
//                           color: isCredit ? Colors.green : Colors.red,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ).animate().fadeIn(
//                       duration: 400.ms,
//                       delay: delay.ms,
//                     ).slide(
//                       begin: const Offset(0.3, 0),
//                       end: Offset.zero,
//                       duration: 400.ms,
//                       delay: delay.ms,
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildVisaCard(String userName) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.deepPurple,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 10,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Balance",
//             style: TextStyle(color: Colors.white70, fontSize: 16, fontFamily: 'Poppins'),
//           ),
//           Text(
//             "\$${_balance.toStringAsFixed(2)}",
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 32,
//               fontWeight: FontWeight.bold,
//               fontFamily: 'Poppins',
//             ),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             "Hello, $userName",
//             style: const TextStyle(color: Colors.white, fontSize: 18, fontFamily: 'Poppins'),
//           ),
//           const SizedBox(height: 10),
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                 decoration: BoxDecoration(
//                   color: Colors.purpleAccent.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: const Text(
//                   "••••  ••••  ••••  1234",
//                   style: TextStyle(color: Colors.white, fontFamily: 'Poppins'),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _actionButton(IconData icon, String label, List<Color> colors) {
//     return Column(
//       children: [
//         InkWell(
//           onTap: () {
//             if (label == "Add Money") {
//               _showAddMoneyDialog();
//             }
//           },
//           borderRadius: BorderRadius.circular(50),
//           child: Container(
//             padding: const EdgeInsets.all(18),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(colors: colors),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(icon, color: Colors.white, size: 30),
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: Colors.deepPurple,
//             fontFamily: 'Poppins',
//           ),
//         ),
//       ],
//     );
//   }
//
//   void _showAddMoneyDialog() {
//     final TextEditingController _amountController = TextEditingController();
//
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text("Add Money"),
//           content: TextField(
//             controller: _amountController,
//             keyboardType: TextInputType.number,
//             decoration: const InputDecoration(hintText: "Enter amount"),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("Cancel"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 double? amount = double.tryParse(_amountController.text);
//                 if (amount != null && amount > 0) {
//                   setState(() {
//                     _balance += amount;
//                     allTransactions.insert(0, {
//                       "title": "Add Money",
//                       "date": DateTime.now().toIso8601String().split("T")[0],
//                       "amount": amount,
//                       "type": "credit",
//                     });
//                   });
//
//                   showSimpleNotification(
//                     Text("Successfully Added \$${amount.toStringAsFixed(2)}"),
//                     background: Colors.green,
//                   );
//
//                   Navigator.pop(context);
//                 } else {
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text("Please enter a valid amount")),
//                   );
//                 }
//               },
//               child: const Text("Add"),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }