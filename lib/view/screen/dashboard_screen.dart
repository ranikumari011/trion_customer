import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trion_customer/view/screen/profile_screen.dart';
import 'package:trion_customer/view/screen/web_view_screen.dart';
import 'complaints_screen.dart';
import 'demo.dart';
import 'digilocker_screen.dart';
import 'home_screens.dart';

class DashboardScreen extends StatefulWidget {

  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
          // const HomeScreen1(),
      HomeScreen1(onStartNowPressed: () {
        Get.to(() => const WebViewScreen(url: "https://trionglobal.com/"));
      }),
      const ComplaintScreen(),
      const DigilockerScreen(initialTabIndex: 1),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF5AC26D),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: _buildColoredImage("assets/image/Book.png", _currentIndex == 1),
            label: "Complaint",
          ),
          BottomNavigationBarItem(
            icon: _buildColoredImage("assets/image/Work.png", _currentIndex == 2),
            label: "DigiLocker",
          ),
          BottomNavigationBarItem(
            icon: _buildColoredImage("assets/image/user.png", _currentIndex == 3),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  // helper function to tint bottom icons
  Widget _buildColoredImage(String assetPath, bool isSelected) {
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        isSelected ? const Color(0xFF5AC26D) : Colors.grey,
        BlendMode.srcIn,
      ),
      child: Image.asset(
        assetPath,
        height: 24,
        width: 24,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(Icons.broken_image, size: 24, color: Colors.grey);
        },
      ),
    );
  }
}
