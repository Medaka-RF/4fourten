import 'package:flutter/material.dart';
import 'home.dart';
import 'profil.dart';

void main() => runApp(const MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '4fourten',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const _Placeholder('Cari'),
      const _Placeholder('Reels'),
      const _Placeholder('Inbox'),
      const _Placeholder('Tambah'),
      const ProfilePage(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFDBDBDB), width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) => setState(() => _index = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home_filled),
                label: 'Beranda'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
            BottomNavigationBarItem(
                icon: Icon(Icons.video_collection_outlined),
                activeIcon: Icon(Icons.video_collection),
                label: 'Reels'),
            BottomNavigationBarItem(
                icon: Icon(Icons.add_box_outlined),
                activeIcon: Icon(Icons.add_box),
                label: 'Tambah'),
            BottomNavigationBarItem(
                icon: Icon(Icons.plus_one_outlined),
                activeIcon: Icon(Icons.plus_one),
                label: 'Inbox'),
            BottomNavigationBarItem(
                icon: Icon(Icons.sms_outlined),
                activeIcon: Icon(Icons.sms),
                label: 'Inbox'),
            BottomNavigationBarItem(
                icon: CircleAvatar(
                    radius: 13,
                    backgroundImage:
                        AssetImage('assets/images/afternoon.jpg')),
                label: 'Profil'),
          ],
        ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  final String title;
  const _Placeholder(this.title);

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: Text(title)), body: Center(child: Text(title)));
}