import 'package:injectable/injectable.dart';
import '../models/holding_model.dart';

abstract class PortfolioLocalDataSource {
  Future<List<HoldingModel>> getHoldings();
}

@LazySingleton(as: PortfolioLocalDataSource)
class PortfolioLocalDataSourceImpl implements PortfolioLocalDataSource {
  @override
  Future<List<HoldingModel>> getHoldings() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    return const [
      HoldingModel(
        symbol: 'RELIANCE',
        quantity: 10,
        averagePrice: 2500.50,
        ltp: 2621.00,
        pnl: 1205.00,
        pnlPercentage: 4.82,
      ),
      HoldingModel(
        symbol: 'TCS',
        quantity: 5,
        averagePrice: 3200.00,
        ltp: 3109.85,
        pnl: -450.75,
        pnlPercentage: -2.82,
      ),
      HoldingModel(
        symbol: 'INFY',
        quantity: 15,
        averagePrice: 1450.20,
        ltp: 1509.54,
        pnl: 890.10,
        pnlPercentage: 4.09,
      ),
      HoldingModel(
        symbol: 'HDFCBANK',
        quantity: 20,
        averagePrice: 1650.00,
        ltp: 1590.00,
        pnl: -1200.00,
        pnlPercentage: -3.64,
      ),
      HoldingModel(
        symbol: 'BAJFINANCE',
        quantity: 4,
        averagePrice: 7200.00,
        ltp: 7600.00,
        pnl: 1600.00,
        pnlPercentage: 5.56,
      ),
    ];
  }
}
