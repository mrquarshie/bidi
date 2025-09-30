// models/token.dart
class Token {
  final String code;
  final double amount;
  final String buyerPhone;
  final String product;
  final String station;
  final DateTime expiry;

  Token({
    required this.code,
    required this.amount,
    required this.buyerPhone,
    required this.product,
    required this.station,
    required this.expiry,
  });

  factory Token.fromJson(Map<String, dynamic> json) {
    return Token(
      code: json['code'],
      amount: json['amount'].toDouble(),
      buyerPhone: json['buyerPhone'],
      product: json['product'],
      station: json['station'],
      expiry: DateTime.parse(json['expiry']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'amount': amount,
      'buyerPhone': buyerPhone,
      'product': product,
      'station': station,
      'expiry': expiry.toIso8601String(),
    };
  }
}