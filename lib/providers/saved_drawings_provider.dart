import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/saved_drawing.dart';

final savedDrawingsBoxProvider = Provider<Box>((ref) {
  return Hive.box('saved_drawings');
});

class SavedDrawingsNotifier extends Notifier<List<SavedDrawing>> {
  @override
  List<SavedDrawing> build() {
    final box = ref.watch(savedDrawingsBoxProvider);
    final items = <SavedDrawing>[];
    for (final key in box.keys) {
      final val = box.get(key);
      if (val is Map) {
        items.add(SavedDrawing.fromMap(val));
      }
    }
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  Future<void> saveDrawing(Uint8List bytes) async {
    final box = ref.read(savedDrawingsBoxProvider);
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final drawing = SavedDrawing(
      id: id,
      bytes: bytes,
      createdAt: DateTime.now(),
    );
    await box.put(id, drawing.toMap());
    state = [drawing, ...state];
  }

  Future<void> deleteDrawing(String id) async {
    final box = ref.read(savedDrawingsBoxProvider);
    await box.delete(id);
    state = state.where((element) => element.id != id).toList();
  }
}

final savedDrawingsProvider =
    NotifierProvider<SavedDrawingsNotifier, List<SavedDrawing>>(
  SavedDrawingsNotifier.new,
);
