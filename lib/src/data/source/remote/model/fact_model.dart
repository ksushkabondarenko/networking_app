import 'dart:ffi';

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
      : this._assetId = json["assetId"] ?? '',
        this._name = json["name"] ?? '',
        this._typeIsCrypto = json["type_is_crypto"] ?? 0,
        this._priceUsd = json["price_usd"] ?? 0.0;
}
