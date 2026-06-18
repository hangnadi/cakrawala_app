import 'package:flutter/material.dart';

class BelajarAppBarPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _BelajarAppBarState();
}

class _BelajarAppBarState extends State<BelajarAppBarPage> {

  List<Widget>? get defaultActionMenu => [
    IconButton(
      onPressed: () {},
      icon: Icon(Icons.settings),
      tooltip: 'Pengaturan',
    ),
    IconButton(
      onPressed: () {},
      icon: Icon(Icons.logout),
      tooltip: 'Keluar',
    ),
  ];

  List<Widget>? get popUpActionMenu => [
    PopupMenuButton(
      onSelected: (value) {
        switch (value) {
          case 'Pengaturan': break;
          case 'Keluar': break;
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'Pengaturan',
          child: Text('Pengaturan')
        ),
        PopupMenuItem(
            value: 'Keluar',
            child: Text('Keluar')
        )
      ]
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Belajar AppBar'),
        actions: defaultActionMenu,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Dummy"),
            ],
          ),
        ),
      ),
    );
  }
}