import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/saved_drawing.dart';
import '../providers/saved_drawings_provider.dart';
import '../widgets/bouncy_button.dart';
import '../widgets/kid_confirm_dialog.dart';

class SavedDrawingsScreen extends ConsumerWidget {
  const SavedDrawingsScreen({super.key});

  Future<void> _deleteDrawing(BuildContext context, WidgetRef ref, String id) async {
    final confirmed = await showKidConfirmDialog(
      context,
      icon: Icons.delete_rounded,
      iconColor: const Color(0xFFEF233C),
    );
    if (confirmed && context.mounted) {
      ref.read(savedDrawingsProvider.notifier).deleteDrawing(id);
      Navigator.of(context).pop();
    }
  }

  void _showFullscreen(BuildContext context, WidgetRef ref, SavedDrawing drawing) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          insetPadding: const EdgeInsets.all(20),
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Image.memory(
                    drawing.bytes,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: BouncyButton(
                  width: 48,
                  height: 48,
                  onTap: () => _deleteDrawing(context, ref, drawing.id),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFEF233C),
                  ),
                  child: const Icon(Icons.delete_rounded, color: Colors.white, size: 26),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: BouncyButton(
                  width: 48,
                  height: 48,
                  onTap: () => Navigator.of(context).pop(),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFFFB703),
                  ),
                  child: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(savedDrawingsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  BouncyButton(
                    key: const Key('saved_drawings_back_button'),
                    width: 56,
                    height: 56,
                    onTap: () => Navigator.of(context).pop(),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFFFEE55), Color(0xFFFFB703)],
                      ),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x33000000),
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF9D4EDD),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x337B2CBF),
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.photo_library_rounded, color: Colors.white, size: 22),
                        SizedBox(width: 8),
                        Text(
                          'My Saved Drawings',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: items.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 84,
                            height: 84,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF3CD),
                              shape: BoxShape.circle,
                              border: Border.all(color: const Color(0xFFFFD166), width: 3),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.palette_rounded,
                                color: Color(0xFFE09F3E),
                                size: 44,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'No drawings yet! 🎨',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2B2D42),
                            ),
                          ),
                          const SizedBox(height: 16),
                          BouncyButton(
                            width: 160,
                            height: 52,
                            onTap: () => Navigator.of(context).pop(),
                            decoration: BoxDecoration(
                              color: const Color(0xFF28A745),
                              borderRadius: BorderRadius.circular(26),
                              border: Border.all(color: Colors.white, width: 3),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x3328A745),
                                  blurRadius: 8,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.brush_rounded, color: Colors.white, size: 26),
                                SizedBox(width: 8),
                                Text(
                                  'Color!',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      physics: const BouncingScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 260,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.1,
                      ),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final drawing = items[index];

                        return BouncyButton(
                          width: null,
                          height: null,
                          showShine: false,
                          onTap: () => _showFullscreen(context, ref, drawing),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: const Color(0xFFFFD166),
                              width: 2.5,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x1F000000),
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Image.memory(
                              drawing.bytes,
                              fit: BoxFit.contain,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
