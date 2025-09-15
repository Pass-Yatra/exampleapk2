import 'package:flutter/material.dart';

class CColors {
  static const Color primaryColor = Color(0xFF5c85d9);
  static const Color primaryColorLight = Color(0xFFacc0eb);
  static const Color primaryColorDark = Color(0xFF764BA2);
  static const Color secondaryColor = Color(0xFFE91E63);
  static const accentColor = Color(0xFFFF6363);
  static const Color scaffoldBackgroundColor = Color(0xFFF5F5F5);
  static const Color white = Color(0xFFFFFFFF);
  static const Color containerBackgroundColor = Color(0xFFebf0fc);
  static const Color yellowColor = Color(0xFFfeffa8);
  static const Color greyColor = Color(0xFFb0b6bb);
  static const Color textColor = Color(0xFF212121);
  static const Color transparent = Color(0x00000000);
}

class AnimatedNavBar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;
  final AnimationController? navBarController;
  final Animation<Offset>? slideAnimation;
  final Animation<double>? scaleAnimation;

  const AnimatedNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    this.navBarController,
    this.slideAnimation,
    this.scaleAnimation,
  });

  @override
  _AnimatedNavBarState createState() => _AnimatedNavBarState();
}

class _AnimatedNavBarState extends State<AnimatedNavBar>
    with TickerProviderStateMixin {
  late AnimationController _internalScaleController;
  late Animation<double> _internalScaleAnimation;

  @override
  void initState() {
    super.initState();

    // Create internal animations if not provided
    _internalScaleController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );

    _internalScaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _internalScaleController,
        curve: Curves.easeOutBack,
      ),
    );

    _internalScaleController.forward();
  }

  @override
  void dispose() {
    _internalScaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final notchRadius = 40.0;

    Widget navBar = AnimatedContainer(
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: 80,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background with notch
          ClipPath(
            clipper: _NavBarClipper(),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [CColors.primaryColor, CColors.primaryColorDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
            ),
          ),

          // Floating AI Chat Button
          Positioned(
            top: -notchRadius + 3,
            left: size.width / 2 - notchRadius + 4,
            child: ScaleTransition(
              scale: widget.scaleAnimation ?? _internalScaleAnimation,
              child: GestureDetector(
                onTap: () => widget.onItemTapped(2),
                child: Container(
                  width: (notchRadius - 4) * 2,
                  height: (notchRadius - 4) * 2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [CColors.primaryColor, CColors.primaryColorDark],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: CColors.secondaryColor.withOpacity(0.3),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.smart_toy_rounded,
                    color: CColors.white,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),

          // Navigation Items
          Positioned.fill(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_rounded, 'Home', 0),
                _buildNavItem(Icons.menu_book_rounded, 'Syllabus', 1),
                SizedBox(width: 2 * notchRadius),
                _buildNavItem(Icons.quiz_rounded, 'Tests', 3),
                _buildNavItem(Icons.person_rounded, 'Profile', 4),
              ],
            ),
          ),
        ],
      ),
    );

    // Wrap with SlideTransition if slideAnimation is provided
    if (widget.slideAnimation != null) {
      return SlideTransition(position: widget.slideAnimation!, child: navBar);
    }

    return navBar;
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = widget.selectedIndex == index;
    return GestureDetector(
      onTap: () => widget.onItemTapped(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.white.withOpacity(0.2)
                  : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isSelected ? CColors.white : Colors.white.withOpacity(0.7),
              size: 24,
            ),
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? CColors.white : Colors.white.withOpacity(0.7),
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final double notchRadius = 40.0;
    final double centerX = size.width / 2;

    path.lineTo(0, size.height);
    path.lineTo(0, 0);

    final double notchStartX = centerX - notchRadius - 10;
    path.lineTo(notchStartX, 0);

    path.quadraticBezierTo(notchStartX + 10, 0, centerX - notchRadius, 0);

    path.arcTo(
      Rect.fromCircle(center: Offset(centerX, 0), radius: notchRadius),
      3.14,
      -3.14,
      false,
    );

    final double notchEndX = centerX + notchRadius + 10;
    path.quadraticBezierTo(centerX + notchRadius, 0, notchEndX, 0);

    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// Standalone widget for simple usage without animations
class SimpleNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const SimpleNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedNavBar(
      selectedIndex: selectedIndex,
      onItemTapped: onItemTapped,
    );
  }
}
