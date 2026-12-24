import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pocket_pay/pages/bottom_navigation_pages/finance_tracker_page.dart';
import 'package:pocket_pay/pages/bottom_navigation_pages/home_page.dart';
import 'package:pocket_pay/pages/bottom_navigation_pages/payments_page.dart';
import 'package:pocket_pay/pages/bottom_navigation_pages/settings_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  List<Widget> bottomNavigationPages = [
    const HomePage(),
    const FinanceTrackerPage(),
    const PaymentsPage(),
    const SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFFFEFEFE),
        selectedItemColor: Color(0xFF2A61EE),
        unselectedItemColor: Color(0xFF454545),
        selectedLabelStyle: TextStyle(
          fontFamily: "Noto Sans SemiBold",
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: "Noto Sans SemiBold",
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        type: .fixed,
        items: const [
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/icons/home.png"),
              size: 26,
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/icons/tracker.png"),
              size: 26,
            ),
            label: "Finance",
          ),
          BottomNavigationBarItem(
            icon: SizedBox(
              height: 26,
              width: 26,
            ),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/icons/statement.png"),
              size: 26,
            ),
            label: "Payments",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage("assets/icons/settings.png"),
              size: 26,
            ),
            label: "Settings",
          ),
        ],
        currentIndex: _selectedIndex >= 2 ? _selectedIndex + 1 : _selectedIndex,
        onTap: (index) {
          if (index == 2) return;
          setState(() {
            _selectedIndex = index > 2 ? index - 1 : index;
          });
        },
      ),
      floatingActionButton: SizedBox(
        width: 70,
        height: 70,
        child: FloatingActionButton(
          onPressed: () {},
          elevation: 4,
          shape: const CircleBorder(),
          backgroundColor: const Color(0xFF2A61EE),
          child: Image.asset(
            "assets/icons/qr.png",
            width: 38,
            height: 38,
            color: Colors.white,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: bottomNavigationPages[_selectedIndex],
    );
  }
}
