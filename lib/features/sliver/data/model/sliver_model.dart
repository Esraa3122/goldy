class SliverModel {
  final num price;
  final String name;
  final String symbol;
  final String updatedAt;
  final String updatedAtReadable;

  SliverModel({
    required this.price,
    required this.name,
    required this.symbol,
    required this.updatedAt,
    required this.updatedAtReadable,
  });

  factory SliverModel.fromJson(Map<String, dynamic> json) {
    return SliverModel(
      updatedAt: json['updatedAt'],
      price: json['price'],
      name: json['name'],
      symbol: json['symbol'],
      updatedAtReadable: json['updatedAtReadable'],
    );
  }
}
