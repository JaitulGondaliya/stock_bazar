import 'package:injectable/injectable.dart';
import '../models/stock_model.dart';

abstract class StockLocalDataSource {
  Future<List<StockModel>> getWatchlist();
  Future<List<StockModel>> searchStocks(String query);
  Future<StockModel> getStockDetails(String symbol);
}

@LazySingleton(as: StockLocalDataSource)
class StockLocalDataSourceImpl implements StockLocalDataSource {
  @override
  Future<List<StockModel>> getWatchlist() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    return const [
      StockModel(
        symbol: 'RELIANCE',
        companyName: 'Reliance Industries Ltd',
        price: 2450.75,
        change: -12.80,
        changePercentage: -0.52,
      ),
      StockModel(
        symbol: 'HDFCBANK',
        companyName: 'HDFC Bank Ltd',
        price: 1580.20,
        change: 20.10,
        changePercentage: 1.29,
      ),
      StockModel(
        symbol: 'INFY',
        companyName: 'Infosys Ltd',
        price: 1495.55,
        change: 7.45,
        changePercentage: 0.50,
      ),
      StockModel(
        symbol: 'TCS',
        companyName: 'Tata Consultancy Services Ltd',
        price: 3218.40,
        change: -22.60,
        changePercentage: -0.70,
      ),
      StockModel(
        symbol: 'ICICIBANK',
        companyName: 'ICICI Bank Ltd',
        price: 856.90,
        change: 5.15,
        changePercentage: 0.61,
      ),
      StockModel(
        symbol: 'AAPL',
        companyName: 'Apple Inc.',
        price: 195.89,
        change: 1.50,
        changePercentage: 0.77,
      ),
      StockModel(
        symbol: 'TSLA',
        companyName: 'Tesla, Inc.',
        price: 182.01,
        change: -2.98,
        changePercentage: -1.61,
      ),
      StockModel(
        symbol: 'GOOGL',
        companyName: 'Alphabet Inc.',
        price: 177.93,
        change: 1.98,
        changePercentage: 1.12,
      ),
      StockModel(
        symbol: 'AMZN',
        companyName: 'Amazon.com, Inc.',
        price: 183.63,
        change: -1.22,
        changePercentage: -0.66,
      ),
    ];
  }

  @override
  Future<List<StockModel>> searchStocks(String query) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final allStocks = await getWatchlist();
    if (query.isEmpty) return allStocks;
    return allStocks
        .where(
          (stock) =>
              stock.symbol.toLowerCase().contains(query.toLowerCase()) ||
              stock.companyName.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  @override
  Future<StockModel> getStockDetails(String symbol) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final allStocks = await getWatchlist();
    return allStocks.firstWhere(
      (stock) => stock.symbol == symbol,
      orElse: () => throw Exception('Stock not found'),
    );
  }
}
