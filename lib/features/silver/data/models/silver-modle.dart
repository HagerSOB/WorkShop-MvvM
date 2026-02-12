class SilverModel {
  final String name;
  final num price;
  final String symbol;
  final String updatedAt;

  SilverModel({
    required this.name,
    required this.price,
    required this.symbol,
    required this.updatedAt,
  });

  factory SilverModel.fromJson(Map<String, dynamic> json) {
    return SilverModel(
      name: json['name'],
      price: json['price'].toDouble(),
      symbol: json['symbol'],
      updatedAt: json['updatedAt'],
    );
  }
}