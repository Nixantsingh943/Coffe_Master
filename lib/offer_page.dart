import 'dart:async';
import 'package:flutter/material.dart';

class OfferPage extends StatefulWidget {
  const OfferPage({super.key});

  @override
  State<OfferPage> createState() => _OfferPageState();
}

class _OfferPageState extends State<OfferPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fade;
  late Timer _timer;

  Duration remaining = const Duration(hours: 1);

  /// ✅ OFFERS (NO EMOJI, HOMEPAGE COLORS)
  final List<Map<String, dynamic>> offers = [
    {
      'title': 'Early Coffee',
      'desc': '10% off from 6 AM to 9 AM',
      'colors': <Color>[Colors.brown, Colors.orange],
    },
    {
      'title': 'Welcome Offer',
      'desc': '25% off on your first order',
      'colors': <Color>[Colors.brown, Colors.deepOrange],
    },
    {
      'title': 'Evening Deal',
      'desc': 'Buy 1 Get 1 Free',
      'colors': <Color>[Colors.brown, Colors.orangeAccent],
    },
  ];

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fade = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );

    _fadeController.forward();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remaining.inSeconds > 0) {
        setState(() {
          remaining -= const Duration(seconds: 1);
        });
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _timer.cancel();
    super.dispose();
  }

  String _formatTime(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text('Exclusive Offers'),
      ),
      body: FadeTransition(
        opacity: _fade,
        child: Column(
          children: [
            /// ⏳ COUNTDOWN HEADER (HOMEPAGE STYLE)
            Container(
  width: double.infinity,
  padding: const EdgeInsets.all(18),
  decoration: const BoxDecoration(
    gradient: LinearGradient(
      colors: [Colors.brown, Colors.orange],
    ),
  ),
  child: Column(
    children: [
      const Text(
        'Offers Expire In',
        style: TextStyle(
          color: Colors.white70,
          fontSize: 14,
        ),
      ),
      const SizedBox(height: 6),
      Text(
        _formatTime(remaining),
        style: const TextStyle(
          fontSize: 22,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
),


            /// 🎟 OFFER CARDS (MATCH HOME CARDS)
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: offers.length,
                itemBuilder: (context, index) {
                  final offer = offers[index];
                  final List<Color> colors =
                      offer['colors'] as List<Color>;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    margin: const EdgeInsets.only(bottom: 18),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: colors),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          // ignore: deprecated_member_use
                          color: Colors.brown.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offer['title'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          offer['desc'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
