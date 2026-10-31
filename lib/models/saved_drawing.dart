import 'dart:typed_data';
import 'package:hive_flutter/hive_flutter.dart';

class SavedDrawing {
  final String id;
  final Uint8List bytes;
  final DateTime createdAt;

  SavedDrawing({
    required this.id,
    required this.bytes,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bytes': bytes,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory SavedDrawing.fromMap(Map<dynamic, dynamic> map) {
    final rawBytes = map['bytes'];
    final bytes = rawBytes is Uint8List
        ? rawBytes
        : Uint8List.fromList(List<int>.from(rawBytes as List));
    return SavedDrawing(
      id: map['id'] as String,
      bytes: bytes,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
    );
  }
}

class SavedDrawingsRepository {
  static List<SavedDrawing> get items {
    if (!Hive.isBoxOpen('saved_drawings')) return [];
    final box = Hive.box('saved_drawings');
    final result = <SavedDrawing>[];
    for (final key in box.keys) {
      final val = box.get(key);
      if (val is Map) {
        result.add(SavedDrawing.fromMap(val));
      }
    }
    result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return result;
  }

  static Future<void> add(Uint8List bytes) async {
    if (!Hive.isBoxOpen('saved_drawings')) return;
    final box = Hive.box('saved_drawings');
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final drawing = SavedDrawing(
      id: id,
      bytes: bytes,
      createdAt: DateTime.now(),
    );
    await box.put(id, drawing.toMap());
  }

  static Future<void> remove(String id) async {
    if (!Hive.isBoxOpen('saved_drawings')) return;
    final box = Hive.box('saved_drawings');
    await box.delete(id);
  }
}
