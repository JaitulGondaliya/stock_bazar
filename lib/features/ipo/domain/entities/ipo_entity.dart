import 'package:equatable/equatable.dart';

class IpoEntity extends Equatable {
  final String companyName;
  final String logoUrl; // Using a placeholder or local asset name
  final String priceRange;
  final String dateRange;
  final String status; // Open, Closed, Upcoming

  const IpoEntity({
    required this.companyName,
    required this.logoUrl,
    required this.priceRange,
    required this.dateRange,
    required this.status,
  });

  @override
  List<Object?> get props => [companyName, logoUrl, priceRange, dateRange, status];
}
