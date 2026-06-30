import 'package:flutter/material.dart';
import 'package:new_mobile/components/home.dart';
import 'package:new_mobile/components/sell.dart';
import 'package:new_mobile/theme/app_colors.dart';



class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {

  int selectedIndex = 0;

   final List<Widget> pages = [
     const Home(),
     const Sell(),
  ];

   void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,
        items: const [
          BottomNavigationBarItem(
            activeIcon: Icon(Icons.home, color: AppColors.textblack,),
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            activeIcon: Icon(Icons.sell, color: AppColors.textblack,),
            icon: Icon(Icons.sell),
            label: "Sell",
          ),
        ],
      ),
    );
  }
}
