// models/station.dart
class Station {
  final String id;
  final String name;
  final String code;
  final String managerName;
  final String contact;

  Station({
    required this.id,
    required this.name,
    required this.code,
    required this.managerName,
    required this.contact,
  });

  factory Station.fromJson(Map<String, dynamic> json) {
    return Station(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      managerName: json['managerName'],
      contact: json['contact'],
    );
  }
}