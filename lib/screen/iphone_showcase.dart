import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iphone_store/model/iphone_models.dart';
import 'package:iphone_store/widget/iphone_selector.dart';

class IPhoneShowcase extends StatefulWidget {
  const IPhoneShowcase({super.key});

  @override
  State<IPhoneShowcase> createState() => _IPhoneShowcaseState();
}

class _IPhoneShowcaseState extends State<IPhoneShowcase> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final current = iPhoneModels[selectedIndex];

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: List<Color>.from(current["gradient"]),
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Title
              Text(
                current["title"],
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: current["titleColor"],
                  letterSpacing: 1,
                  shadows: [
                    Shadow(
                      offset: const Offset(1, 1),
                      blurRadius: 6,
                      color: Colors.black.withOpacity(0.4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // Gradient subtitle (BASE / AIR / PRO)
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: List<Color>.from(current["textGradient"]),
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ).createShader(bounds),
                child: Text(
                  current["subtitle"],
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 110,
                    fontWeight: FontWeight.w900,
                    height: 1,
                    letterSpacing: -2,
                    color: Colors.white, // replaced by gradient shader
                    shadows: [
                      Shadow(
                        offset: const Offset(2, 2),
                        blurRadius: 8,
                        color: Colors.black.withOpacity(0.5),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Image
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 600),
                  transitionBuilder: (child, animation) => ScaleTransition(
                    scale: CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeInOut,
                    ),
                    child: child,
                  ),
                  child: Image.asset(
                    current["image"],
                    key: ValueKey(current["image"]),
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // Selector
              Padding(
                padding: const EdgeInsets.only(bottom: 30, top: 20),
                child: IPhoneSelector(
                  models: iPhoneModels,
                  selectedIndex: selectedIndex,
                  onSelect: (index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
