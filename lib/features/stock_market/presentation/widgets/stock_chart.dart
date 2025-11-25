import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class StockChart extends StatelessWidget {
  final bool isProfit;

  const StockChart({super.key, required this.isProfit});

  @override
  Widget build(BuildContext context) {
    final color = isProfit ? Colors.greenAccent : Colors.redAccent;
    
    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 2930),
                FlSpot(1, 2945),
                FlSpot(2, 2935),
                FlSpot(3, 2960),
                FlSpot(4, 2950),
                FlSpot(5, 2980),
                FlSpot(6, 2970),
                FlSpot(7, 2950.50),
              ],
              isCurved: true,
              color: color,
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: color.withOpacity(0.1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
