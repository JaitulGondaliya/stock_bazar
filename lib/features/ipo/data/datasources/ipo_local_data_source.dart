import 'package:injectable/injectable.dart';
import '../models/ipo_model.dart';

abstract class IpoLocalDataSource {
  Future<List<IpoModel>> getIpos();
}

@LazySingleton(as: IpoLocalDataSource)
class IpoLocalDataSourceImpl implements IpoLocalDataSource {
  @override
  Future<List<IpoModel>> getIpos() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    return const [
      IpoModel(
        companyName: 'Tata Technologies',
        logoUrl: '', // Use placeholder
        priceRange: '₹475 - ₹500',
        dateRange: 'Opens Nov 22, Closes Nov 24',
        status: 'Open',
      ),
      IpoModel(
        companyName: 'Gandhar Oil Refinery',
        logoUrl: '',
        priceRange: '₹160 - ₹169',
        dateRange: 'Opens Nov 22, Closes Nov 24',
        status: 'Open',
      ),
      IpoModel(
        companyName: 'Fedbank Financial',
        logoUrl: '',
        priceRange: '₹133 - ₹140',
        dateRange: 'Opened Nov 20, Closed Nov 22',
        status: 'Closed',
      ),
      IpoModel(
        companyName: 'Flair Writing',
        logoUrl: '',
        priceRange: '₹288 - ₹304',
        dateRange: 'Opens Nov 28, Closes Nov 30',
        status: 'Upcoming',
      ),
    ];
  }
}
