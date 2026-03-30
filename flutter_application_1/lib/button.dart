import 'package:flutter/material.dart';


class My_Button extends StatelessWidget {
 My_Button({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(useMaterial3: true), 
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
  int _selectedIndex = 0;


  static const List<Widget> _pages = <Widget>[
    Center(child: Text('Hộp thư đến', style: TextStyle(fontSize: 24))),
    Center(child: Text('Trò chuyện', style: TextStyle(fontSize: 24))),
    Center(child: Text('Cuộc họp', style: TextStyle(fontSize: 24))),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tìm trong thư'),
        backgroundColor: Colors.grey[200],
      ),
      body: _pages[_selectedIndex],
      

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Badge(label: Text('16'), child: Icon(Icons.mail_outline)),
            selectedIcon: Badge(label: Text('16'), child: Icon(Icons.mail)),
            label: 'Mail',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Chat',
          ),
          NavigationDestination(
            icon: Icon(Icons.videocam_outlined),
            selectedIcon: Icon(Icons.videocam),
            label: 'Meet',
          ),
        ],
      ),
      
     
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        label: const Text('Soạn thư'),
        icon: const Icon(Icons.edit),
        backgroundColor: Colors.blue[100],
      ),
    );
  }
}