import 'package:cakrawala_app/sesi9/dummy_page.dart';
import 'package:flutter/material.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {

  int currentPositon = 0;

  final List<Widget> _pages = [
    DummyPage(),
    DummyPage(),
  ];

  Drawer get simpleDrawer => Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          child: Text("Menu Utama"),
        ),
        ListTile(
          leading: Icon(Icons.home),
          title: Text('Menu 1'),
          onTap: () { /** use navigation */ },
        ),
        ListTile(
          leading: Icon(Icons.access_alarm),
          title: Text('Menu 2'),
          onTap: () { /** use navigation */ },
        ),
      ],
    ),
  );

  Drawer get accountDrawer => Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        UserAccountsDrawerHeader(
          accountName: Text(
            'Nama User',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          accountEmail: Text('Email User'),
          currentAccountPicture: CircleAvatar(
            backgroundImage: NetworkImage('https://example.com/foto.jpg'),
          ),
        ),
        ListTile(
          leading: Icon(Icons.home),
          title: Text('Belajar TabBar + TabView'),
          onTap: () {
            /** use navigation */
            Navigator.pop(context);
            Navigator.pushNamed(context, '/email-list');
          },
        ),
        ListTile(
          leading: Icon(Icons.access_alarm),
          title: Text('Belajar AppBar'),
          onTap: () {
            /** use navigation */
            Navigator.pop(context);
            Navigator.pushNamed(context, '/app-bar');
          },
        ),
        ListTile(
          leading: Icon(Icons.access_alarm),
          title: Text('Belajar Form Page'),
          onTap: () {
            /** use navigation */
            Navigator.pop(context);
            Navigator.pushNamed(context, '/form-page');
          },
        ),
        ListTile(
          leading: Icon(Icons.access_alarm),
          title: Text('Belajar Interaksi'),
          onTap: () {
            /** use navigation */
            Navigator.pop(context);
            Navigator.pushNamed(context, '/interaction-page');
          },
        ),
      ],
    ),
  );

  Drawer get customDrawer => Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people),
                Text('LIST OF MENU'),
              ],
            ),
          ),
        ),
        ListTile(
          leading: Icon(Icons.home),
          title: Text('menu1'),
          onTap: () {},
        ),
      ],
    ),
  );

  void _onTabTapped(int index) {
    setState(() {
      currentPositon = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Aplikasi Saya')),
      body: _pages[currentPositon],
      bottomNavigationBar: BottomNavigationBar(
        onTap: _onTabTapped,
        currentIndex: currentPositon,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ]
      ),
      drawer: accountDrawer,
    );
  }
}