import 'dart:convert';

import 'package:fixmate_ai/features/recent/model/recent_item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

class RecentService {
  final Box<String> box;
  RecentService({required this.box});

  static const _key = 'items';

  List<RecentItem> getItems() {
    final data = box.get(_key);
    if (data == null || data.isEmpty) return [];
    final decoded = jsonDecode(data) as List;
    return decoded
        .map(
          (item) => RecentItem.fromMap(Map<String, dynamic>.from(item as Map)),
        )
        .toList();
  }

  Future<void> saveItem(RecentItem item) async {
    final items = getItems();
    items.removeWhere((existing) => existing.id == item.id);
    items.insert(0, item);
    await box.put(_key, jsonEncode(items.map((item) => item.toMap()).toList()));
  }

  Future<void> deleteItem(String id) async {
    final items = getItems()..removeWhere((item) => item.id == id);
    await box.put(_key, jsonEncode(items.map((item) => item.toMap()).toList()));
  }

  Future<void> clear() async {
    await box.delete(_key);
  }
}

final recentServiceProvider = Provider<RecentService>((ref) {
  return RecentService(box: Hive.box<String>('recent_items'));
});
