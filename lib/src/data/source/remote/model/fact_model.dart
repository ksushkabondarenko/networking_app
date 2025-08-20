class Post {
  final String? _assetId;
  final String? _name;
  final int? _typeIsCrypto;
  final double? _priceUsd;


  String? get assetId => _assetId;
  String? get name => _name;
  int? get typeIsCrypto => _typeIsCrypto;
  double? get priceUsd => _priceUsd;

  Post.fromJson(Map<String, dynamic> json)
      : _assetId = json["assetId"] ?? '',
        _name = json["name"] ?? '',
        _typeIsCrypto = json["type_is_crypto"] ?? 0,
        _priceUsd = json["price_usd"] ?? 0.0;
}
