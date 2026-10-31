import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/bouncy_button.dart';
import 'drawing_screen.dart';
import 'saved_drawings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _pageController;
  List<String> _imagePaths = List.generate(
    19,
    (index) => 'assets/images/${index + 1}.png',
  );

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.42,
    );
    _loadAssets();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadAssets() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      final paths = manifest
          .listAssets()
          .where((p) => p.startsWith('assets/images/') && p.endsWith('.png'))
          .toList();
      if (paths.isNotEmpty) {
        paths.sort((a, b) {
          final aNum = int.tryParse(RegExp(r'\d+').firstMatch(a)?.group(0) ?? '') ?? 0;
          final bNum = int.tryParse(RegExp(r'\d+').firstMatch(b)?.group(0) ?? '') ?? 0;
          return aNum.compareTo(bNum);
        });
        if (mounted) {
          setState(() {
            _imagePaths = paths;
          });
        }
      }
    } catch (_) {}
  }

  void _openDrawingScreen(String path, int index) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => DrawingScreen(
          imagePath: path,
          imageIndex: index,
        ),
      ),
    );
  }

  void _openSavedDrawingsScreen() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const SavedDrawingsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: PageView.builder(
                controller: _pageController,
                padEnds: false,
                itemCount: _imagePaths.length,
                itemBuilder: (context, index) {
                  final imagePath = _imagePaths[index];

                  return Center(
                    child: GestureDetector(
                      onTap: () => _openDrawingScreen(imagePath, index + 1),
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),
                          border: Border.all(
                            color: const Color(0xFFFFD166),
                            width: 3.0,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(20),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Image.asset(
                            imagePath,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Positioned(
              top: 16,
              right: 16,
              child: _buildSavedDrawingsButton(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSavedDrawingsButton() {
    return BouncyButton(
      key: const Key('saved_drawings_button'),
      width: 58,
      height: 58,
      onTap: _openSavedDrawingsScreen,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFB366FF), Color(0xFF7B2CBF)],
        ),
        border: Border.all(color: Colors.white, width: 3.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x337B2CBF),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: const Icon(
        Icons.photo_library_rounded,
        color: Colors.white,
        size: 30,
      ),
    );
  }
}
