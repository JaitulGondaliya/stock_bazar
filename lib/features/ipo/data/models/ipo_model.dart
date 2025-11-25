import '../../domain/entities/ipo_entity.dart';

class IpoModel extends IpoEntity {
  const IpoModel({
    required super.companyName,
    required super.logoUrl,
    required super.priceRange,
    required super.dateRange,
    required super.status,
  });

  factory IpoModel.fromJson(Map<String, dynamic> json) {
    return IpoModel(
      companyName: json['companyName'],
      logoUrl: json['logoUrl'],
      priceRange: json['priceRange'],
      dateRange: json['dateRange'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'companyName': companyName,
      'logoUrl': logoUrl,
      'priceRange': priceRange,
      'dateRange': dateRange,
      'status': status,
    };
  }
}
