import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  final List<Map<String, dynamic>> availableSubscriptions = [
    {
      'title': 'Gym Membership',
      'icon': Icons.fitness_center,
      'price': 150,
      'duration': '30 days',
      'color': Colors.blueAccent,
    },
    {
      'title': 'Bus Pass',
      'icon': Icons.directions_bus_filled,
      'price': 100,
      'duration': '30 days',
      'color': Colors.lightBlue,
    },
    {
      'title': 'Course Access',
      'icon': Icons.school,
      'price': 200,
      'duration': '45 days',
      'color': Colors.indigoAccent,
    },
  ];

  final List<Map<String, dynamic>> activeSubscriptions = [
    {
      'title': 'Gym Membership',
      'remainingDays': 12,
      'totalDays': 30,
      'color': Colors.blueAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Subscriptions',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFFFFFFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Available Subscriptions',
                style: TextStyle(
                  color: Colors.blueGrey.shade800,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 10),
              ...availableSubscriptions.map((sub) => _buildSubscriptionCard(sub)).toList(),

              const SizedBox(height: 30),
              Text(
                'Your Active Subscriptions',
                style: TextStyle(
                  color: Colors.blueGrey.shade800,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 10),
              ...activeSubscriptions.map((sub) => _buildActiveSubscription(sub)).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubscriptionCard(Map<String, dynamic> sub) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      shadowColor: sub['color'].withOpacity(0.3),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: sub['color'].withOpacity(0.1),
          child: Icon(sub['icon'], color: sub['color']),
        ),
        title: Text(sub['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${sub['duration']} • ${sub['price']} EGP'),
        trailing: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: sub['color'],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Subscribed to ${sub['title']}!')),
            );
          },
          child: const Text('Subscribe'),
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildActiveSubscription(Map<String, dynamic> sub) {
    double progress = sub['remainingDays'] / sub['totalDays'];
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 5,
      shadowColor: sub['color'].withOpacity(0.3),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(sub['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              color: sub['color'],
              backgroundColor: sub['color'].withOpacity(0.2),
              minHeight: 6,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 8),
            Text(
              '${sub['remainingDays']} days remaining',
              style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0);
  }
}
