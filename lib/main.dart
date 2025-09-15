import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:iconsax/iconsax.dart';

import 'nav_bar.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '3 Days...',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      home: MyhomePage(),
    );
  }
}

class MyhomePage extends StatefulWidget {
  const MyhomePage({super.key});

  @override
  State<MyhomePage> createState() => _MyhomePageState();
}

class _MyhomePageState extends State<MyhomePage> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late CarouselSliderController _carouselController;
  var _currentindex = 0.0;

  // Scroll controller for bottom nav animation
  late ScrollController _scrollController;
  late AnimationController _navAnimationController;
  bool _isScrollingDown = false;

  @override
  void initState() {
    super.initState();
    _carouselController = CarouselSliderController();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    // Initialize scroll controller and navigation animation
    _scrollController = ScrollController();
    _navAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    // Add scroll listener
    _scrollController.addListener(_scrollListener);

    _animationController.forward();
  }

  void _scrollListener() {
    if (_scrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      if (!_isScrollingDown) {
        _isScrollingDown = true;
        _navAnimationController.forward();
      }
    } else if (_scrollController.position.userScrollDirection ==
        ScrollDirection.forward) {
      if (_isScrollingDown) {
        _isScrollingDown = false;
        _navAnimationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scrollController.dispose();
    _navAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F8),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),

            FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: _buildSearchBar(),
              ),
            ),
            const SizedBox(height: 25),
            FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: _buildServiceCards(),
              ),
            ),
            const SizedBox(height: 35),
            FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: _buildEmergencyGuide(),
              ),
            ),
            const SizedBox(height: 30),
            _buildStudyMaterials(),
            const SizedBox(height: 100), // Add bottom padding for nav bar
          ],
        ),
      ),
      bottomNavigationBar: AnimatedNavBar(
        navBarController: _navAnimationController,
        selectedIndex: 0,
        onItemTapped: (index) {
          // Handle navigation item tap
        },
      ),
    );
  }

  Widget _buildHeader() {
    return ClipPath(
      clipper: HeaderClipper(),
      child: Container(
        height: 280,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6B73FF), Color(0xFF8B5FF5), Color(0xFFA855F7)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 40,
              left: 120,
              child: SizedBox(
                height: 50,
                width: 50,
                child: Image.asset('assets/21.png'),
              ),
            ),
            Positioned(
              left: 39,
              top: 50,
              child: Container(
                width: 150,
                height: 190,

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset('assets/10.png', fit: BoxFit.cover),
                ),
              ),
            ),
            // Decorative circles
            Positioned(
              top: 60,
              right: -20,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: 30,
              left: -30,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            // Main content
            Padding(
              padding: const EdgeInsets.all(25).copyWith(top: 55),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Iconsax.menu),
                        ),
                      ),
                      CircleAvatar(
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(Iconsax.user),
                        ),
                      ),
                    ],
                  ),

                  // Image positioned on the right
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search your subject...',
            hintStyle: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            prefixIcon: Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6B73FF), Color(0xFF8B5FF5)],
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF6B73FF).withOpacity(0.3),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.search, color: Colors.white, size: 24),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 18,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildServiceCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25).copyWith(top: 0),
      child: Column(
        children: [
          CarouselSlider(
            carouselController: _carouselController,
            options: CarouselOptions(
              height: 140,
              enlargeCenterPage: true,
              enableInfiniteScroll: true,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 2),
              viewportFraction: 0.8,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentindex = index.toDouble();
                });
              },
            ),
            items: [
              _buildServiceCard(
                [Color(0xFF6B73FF), Color(0xFF8B5FF5)],
                "Pills & Tablets",
                Icons.medication,
              ),
              _buildServiceCard(
                [Color(0xFF8B5FF5), Color(0xFFA855F7)],
                "Emergency 24",
                Icons.emergency,
              ),
              _buildServiceCard(
                [Color(0xFFA855F7), Color(0xFF6B73FF)],
                "Consultations",
                Icons.medical_services,
              ),
            ],
          ),
          SizedBox(height: 15),
          // Carousel indicator dots
          DotsIndicator(
            dotsCount: 3,
            position: _currentindex,
            decorator: DotsDecorator(
              activeColor: Color(0xFF6B73FF),
              color: Colors.grey.shade300,
              size: const Size(8, 8),
              activeSize: const Size(20, 8),
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              spacing: EdgeInsets.symmetric(horizontal: 4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(
    List<Color> gradientColors,
    String title,
    IconData icon,
  ) {
    return GestureDetector(
      onTap: () {
        // Add haptic feedback
        HapticFeedback.lightImpact();
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        height: 130,
        width: double.infinity,
        margin: EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.white, Colors.white]),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Center(child: Text('features')),
      ),
    );
  }

  Widget _buildEmergencyGuide() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0).copyWith(left: 25, top: 0),
          child: Text(
            'Features',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              letterSpacing: 0.5,
            ),
          ),
        ),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _containercard('Yearly solution'),
            _containercard('Chapter solution'),
            _containercard('Regular Only'),
            _containercard('Back solution'),
          ],
        ),
      ],
    );
  }

  Widget _buildStudyMaterials() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'STUDY MATERIALS',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _containercard('Notes'),
                const SizedBox(width: 16),
                _containercard('Videos'),
                const SizedBox(width: 16),
                _containercard('Books'),
                const SizedBox(width: 16),
                _containercard('Practice'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _containercard(String title) {
  return Container(
    width: 150,
    height: 200,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(25),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6B73FF), Color(0xFF8B5FF5)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(Icons.school, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 15),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    ),
  );
}

// Custom clipper for smooth header curve
class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // Start from top left
    path.lineTo(0, 0);

    // Top edge
    path.lineTo(size.width, 0);

    // Right edge down to curve start
    path.lineTo(size.width, size.height - 60);

    // Create smooth bottom curve using quadratic bezier curves
    path.quadraticBezierTo(
      size.width * 0.75, // Control point X
      size.height - 20, // Control point Y
      size.width * 0.5, // End point X
      size.height - 40, // End point Y
    );

    path.quadraticBezierTo(
      size.width * 0.25, // Control point X
      size.height - 60, // Control point Y
      0, // End point X
      size.height - 40, // End point Y
    );

    // Left edge back to start
    path.lineTo(0, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
