import 'package:material_ui/material_ui.dart';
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
  int _currentPage = 0;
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

  Widget _buildPictureCard(String imagePath, int index) {
    return BouncyButton(
      width: null,
      height: null,
      showShine: false,
      onTap: () => _openDrawingScreen(imagePath, index + 1),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: const Color(0xFFFFD166),
          width: 3.5,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isLandscape = size.width >= size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7),
      body: SafeArea(
        child: Stack(
          children: [
            isLandscape
                ? Column(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 20, bottom: 8),
                          child: PageView.builder(
                            controller: _pageController,
                            padEnds: false,
                            onPageChanged: (index) {
                              setState(() {
                                _currentPage = index;
                              });
                            },
                            itemCount: _imagePaths.length,
                            itemBuilder: (context, index) {
                              return Center(
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  child: _buildPictureCard(_imagePaths[index], index),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_imagePaths.length, (index) {
                            final isActive = index == _currentPage;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: isActive ? 18 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: isActive
                                    ? const Color(0xFFFFB703)
                                    : const Color(0xFFFFD166).withAlpha(110),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 84, 16, 20),
                    physics: const BouncingScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 240,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.9,
                    ),
                    itemCount: _imagePaths.length,
                    itemBuilder: (context, index) {
                      return _buildPictureCard(_imagePaths[index], index);
                    },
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
