// models/transaction.dart
class Transaction {
  final String id;
  final String tokenCode;
  final String product;
  final double liters;
  final double cost;
  final String attendant;
  final DateTime timestamp;

  Transaction({
    required this.id,
    required this.tokenCode,
    required this.product,
    required this.liters,
    required this.cost,
    required this.attendant,
    required this.timestamp,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      tokenCode: json['tokenCode'],
      product: json['product'],
      liters: json['liters'].toDouble(),
      cost: json['cost'].toDouble(),
      attendant: json['attendant'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tokenCode': tokenCode,
      'product': product,
      'liters': liters,
      'cost': cost,
      'attendant': attendant,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}