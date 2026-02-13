class GoldModel {
  final num price;
  final String name;
  final String symbol;
  final String updatedAt;
  final String updatedAtReadable;

  GoldModel({
    required this.price,
    required this.name,
    required this.symbol,
    required this.updatedAt,
    required this.updatedAtReadable,
  });

  factory GoldModel.fromJson(Map<String, dynamic> json) {
    return GoldModel(
      updatedAt: json['updatedAt'],
      price: json['price'],
      name: json['name'],
      symbol: json['symbol'],
      updatedAtReadable: json['updatedAtReadable'],
    );
  }
}
