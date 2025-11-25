import 'package:flutter/material.dart';

class NewsList extends StatelessWidget {
  const NewsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Related News',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _buildNewsItem(
          'Business Today • 2 hours ago',
          'Reliance Industries shares rise after block deal, brokerages remain bullish.',
        ),
        const SizedBox(height: 12),
        _buildNewsItem(
          'Reuters • 8 hours ago',
          'India\'s Reliance and Disney merge media businesses to create \$8.5 bln entity.',
        ),
        const SizedBox(height: 12),
        _buildNewsItem(
          'The Economic Times • 1 day ago',
          'RIL arm to get 30% stake in new resort in Oberoi Hotels\' managed asset in London.',
        ),
      ],
    );
  }

  Widget _buildNewsItem(String source, String headline) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(source, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 8),
          Text(
            headline,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
