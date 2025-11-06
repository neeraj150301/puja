import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/pooja.dart';

class PoojaRepository {
  Future<List<Pooja>> loadAll() async {
    final raw = await rootBundle.loadString('lib/data/pooja.json');
    final List<dynamic> decoded = json.decode(raw) as List<dynamic>;
    return decoded
        .map((e) => Pooja.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
