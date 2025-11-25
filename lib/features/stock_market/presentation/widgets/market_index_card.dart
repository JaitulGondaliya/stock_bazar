import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MarketIndexCard extends StatelessWidget {
  const MarketIndexCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Hardcoded NIFTY 50 data for demo
    final isProfit = true;
    final profitColor = Colors.greenAccent; // Using a brighter green for dark mode contrast

    return Card(
      margin: const EdgeInsets.all(16),
      color: const Color(0xFF1E293B), // Dark card background
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'NIFTY 50',
              style: theme.textTheme.titleSmall?.copyWith(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '17,858.45',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '+158.20 (0.89%)',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: profitColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 60,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 17700),
                        FlSpot(1, 17750),
                        FlSpot(2, 17720),
                        FlSpot(3, 17780),
                        FlSpot(4, 17760),
                        FlSpot(5, 17800),
                        FlSpot(6, 17790),
                        FlSpot(7, 17858),
                      ],
                      isCurved: true,
                      color: profitColor,
                      barWidth: 2,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
