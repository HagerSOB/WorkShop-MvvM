class GoldModel {
  final String name;
  final num price;
  final String symbol;
  final String updatedAt;

  GoldModel({
    required this.name,
    required this.price,
    required this.symbol,
    required this.updatedAt,
  });

  factory GoldModel.fromJson(Map<String, dynamic> json) {
    return GoldModel(
      name: json['name'],
      price: json['price'].toDouble(),
      symbol: json['symbol'],
      updatedAt: json['updatedAt'],
    );
  }
}