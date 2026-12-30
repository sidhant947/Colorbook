import 'package:material_ui/material_ui.dart';
import 'bouncy_button.dart';

Future<bool> showKidConfirmDialog(
  BuildContext context, {
  required IconData icon,
  required Color iconColor,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: const Color(0xFFFFFDF7),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: const BorderSide(color: Color(0xFFFFE5B4), width: 3.5),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: iconColor.withAlpha(30),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 42),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                BouncyButton(
                  width: 68,
                  height: 68,
                  onTap: () => Navigator.of(context).pop(false),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFEF233C),
                    border: Border.all(color: Colors.white, width: 3.5),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x33EF233C),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.close_rounded, color: Colors.white, size: 38),
                ),
                const SizedBox(width: 28),
                BouncyButton(
                  width: 68,
                  height: 68,
                  onTap: () => Navigator.of(context).pop(true),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF28A745),
                    border: Border.all(color: Colors.white, width: 3.5),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x3328A745),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.check_rounded, color: Colors.white, size: 38),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  return result ?? false;
}
