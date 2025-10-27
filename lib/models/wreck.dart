import 'package:flutter/foundation.dart';

class Wreck {
  final String id;
  final String name;
  final String description;
  final String location;
  final String? imageUrl;
  final DateTime discoveredDate;

  Wreck({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    this.imageUrl,
    required this.discoveredDate,
  });
}
