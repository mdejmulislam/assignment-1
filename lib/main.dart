import 'package:flutter/material.dart';

import 'conts/app_icon_style.dart';
import 'conts/app_text_style.dart';
import 'screens/home_screen.dart';
import 'screens/tashbih_counter_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tasbih Counter',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeActivity(title: 'Home',),
    );
  }
}

class HomeActivity extends StatefulWidget {
  const HomeActivity({super.key, required this.title});

  final String title;

  @override
  State<HomeActivity> createState() => _HomeActivityState();
}

class _HomeActivityState extends State<HomeActivity> {
  int currentIndex = 0;

  final List<Widget> screens = [
    MyHomeScreen(title: 'Home'),
    TashbihCounterScreen(title: "Tasbih Counter"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        titleSpacing: -8.0,
        actionsPadding: EdgeInsets.only(right: 10.0),
        elevation: 16,
        shadowColor: Color(0xFF000000).withValues(alpha: 0.85),

        title: Text(widget.title, style: AppTextStyle.titleBlack16w400,),

        actions: [
          IconButton(
              onPressed: (){},
              icon: Icon(Icons.notifications_outlined),
              style: AppIconStyle.iconCirclePadding1
          ),
        ],
      ),

      drawer: Drawer(
      ),

      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,

          fixedColor: Colors.white,
          unselectedItemColor: Colors.white,
          selectedLabelStyle: AppTextStyle.titleWhite10w400,
          unselectedLabelStyle: AppTextStyle.titleWhite10w400,
          showUnselectedLabels: true,

          onTap: (int index) {
            setState(() {
              currentIndex = index;
            });
          },

          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home", backgroundColor: Color(0xFF764CA5).withValues(alpha: 0.7),),
            BottomNavigationBarItem(icon: Icon(Icons.countertops_outlined), label: "Tashbih", backgroundColor: Color(0xFF764CA5).withValues(alpha: 0.7),),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: "Calendar", backgroundColor: Color(0xFF764CA5).withValues(alpha: 0.7),),
            BottomNavigationBarItem(icon: Icon(Icons.schedule_outlined), label: "Schedule", backgroundColor: Color(0xFF764CA5).withValues(alpha: 0.7),),
            BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: "Settings", backgroundColor: Color(0xFF764CA5).withValues(alpha: 0.7),),
          ]
      ),
    );
  }
}