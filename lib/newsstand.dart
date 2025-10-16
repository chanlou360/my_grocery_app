import 'package:flutter/material.dart';
import 'package:my_grocery_app/app_drawer.dart';

class Newsstand extends StatelessWidget {
  const Newsstand({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> newsList = [
      {
        'title': '🚀 New iPhone 16 Released!',
        'date': 'October 14, 2025',
        'image':
            'https://m.media-amazon.com/images/I/61bK6PMOC3L._AC_SL1500_.jpg',
        'description':
            'Apple just launched the iPhone 16 with a stunning camera system, faster chip, and sleek new design. Pre-order now at Chan’s Gadgets!',
      },
      {
        'title': '💻 MacBook Air M4 Now Available',
        'date': 'October 10, 2025',
        'image':
            'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1000&q=80',
        'description':
            'Experience next-level performance with the new M4 chip. Lightweight, powerful, and perfect for on-the-go creators.',
      },
      {
        'title': '🎧 Sony WH-1000XM6 Review',
        'date': 'October 8, 2025',
        'image':
            'https://m.media-amazon.com/images/I/61+btxzpfDL._AC_SL1500_.jpg',
        'description':
            'Sony’s newest flagship headphones deliver unbeatable noise cancellation and crisp sound. Check our full review here!',
      },
      {
        'title': '🕹️ Nintendo Switch 2 Rumors',
        'date': 'October 5, 2025',
        'image':
            'https://m.media-amazon.com/images/I/61-PblYntsL._AC_SL1500_.jpg',
        'description':
            'Leaks suggest the upcoming Nintendo Switch 2 could feature 4K support and a larger OLED display. Stay tuned for updates!',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Gadget News',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xffffffff),
        elevation: 0,
      ),
      drawer: const AppDrawer(),
      backgroundColor: Colors.grey[100],
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          final news = newsList[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                // Background image (guaranteed visible)
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    news['image']!,
                    width: double.infinity,
                    height: 220,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 220,
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(Icons.broken_image,
                            size: 60, color: Colors.grey),
                      ),
                    ),
                  ),
                ),

                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.75),
                        Colors.transparent
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
                // Text overlay
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        news['title']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        news['date']!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        news['description']!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xc3d8d7db),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Opening: ${news['title']}'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                        child: const Text('Read More'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
