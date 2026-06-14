import 'package:flutter/material.dart';

class EmailListPage extends StatefulWidget {
  @override
  State<EmailListPage> createState() => _EmailListState();
}

class _EmailListState extends State<EmailListPage> {
  final List<String> tabData = [
    'Semua', 'Promotion', 'Updates', 'Forum', 'Sent', 'Archive'
  ];

  static Widget getTabWidget(String name) {
    return Center(child: Text('Konten Tab $name'));
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabData.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Email Saya'),
          bottom: TabBar(
            tabs: tabData.map((item) {
              return Tab(text: item);
            }).toList(),
            isScrollable: true,
          ),
        ),
        body: TabBarView(
          children: tabData.map((item) {
            return getTabWidget(item);
          }).toList(),
        ),
      )
    );
  }

}

class TabData {
  final String name;
  final Widget widget;

  TabData({
    required this.name,
    required this.widget,
  });
}