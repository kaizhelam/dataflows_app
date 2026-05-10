import 'package:dataflows_app/screen/account_screen.dart';
import 'package:dataflows_app/screen/discover_screen.dart';
import 'package:dataflows_app/screen/home_screen.dart';
import 'package:dataflows_app/screen/inbox_screen.dart';
import 'package:dataflows_app/screen/mall_screen.dart';
import 'package:flutter/material.dart';

const Color primaryColor = Color(0xFF244B3A);

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final screens = const [
    HomeScreen(),
    MallScreen(),
    DiscoverScreen(),
    InboxScreen(),
    AccountScreen(),
  ];

  final navItems = const [
    _NavItem('assets/images/Nav Icon - Home.png',
             'assets/images/Nav Icon - Home Green.png', 'Home'),
    _NavItem('assets/images/Nav Icon - Mall.png',
             'assets/images/Nav Icon - Mall Green.png', 'Mall'),
    _NavItem('assets/images/Nav Icon - Discover.png', null, 'Discover'),
    _NavItem('assets/images/Nav Icon - Inbox.png',    null, 'Inbox'),
    _NavItem('assets/images/Nav Icon - Account.png',  null, 'Account'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, -2)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(navItems.length, (i) {
              final selected = currentIndex == i;
              final item = navItems[i];
              return Expanded(
                child: InkWell(
                  onTap: () => setState(() => currentIndex = i),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (item.activeIcon != null)
                        Image.asset(
                          selected ? item.activeIcon! : item.icon,
                          width: 28, height: 28,
                        )
                      else
                        Image.asset(
                          item.icon, width: 28, height: 28,
                          color: selected ? primaryColor : Colors.grey,
                        ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 11,
                          color: selected ? primaryColor : Colors.grey,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final String icon;
  final String? activeIcon; 
  final String label;
  const _NavItem(this.icon, this.activeIcon, this.label);
}
