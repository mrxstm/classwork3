import 'package:classwork3/pages/aoc_page.dart';
import 'package:classwork3/pages/ar_page.dart';
import 'package:classwork3/pages/si_page.dart';
import 'package:classwork3/pages/std_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  List<Widget> lstBottomsScreen = [
    const AocPage(),
    const ArPage(),
    const SiPage(),
    const StdDetailsPage(),
  ];

  // app bar titles for each page
  static const List<String> _titles = [
    'Area of Circle',
    'Arithmetic Page',
    'Simple Interest',
    'Student Details',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]), centerTitle: true,
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(14),
          child: lstBottomsScreen[_selectedIndex]
          ),
      ),

       bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle), 
            label: 'AocPage'
            ),

          BottomNavigationBarItem(
            icon: Icon(Icons.architecture),
            label: 'ArPage',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.interests), 
            label: 'SiPage'
            ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'StdDetailsPage',
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 220, 209, 176),
        selectedItemColor: const Color.fromARGB(255, 240, 114, 55),
        unselectedItemColor: Colors.black,

        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      );
  }
}
