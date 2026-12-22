
import 'package:classwork_three/pages/bottom_screen/aoc_page.dart';
import 'package:classwork_three/pages/bottom_screen/arithmetic_page.dart';
import 'package:classwork_three/pages/bottom_screen/si_page.dart';
import 'package:classwork_three/pages/bottom_screen/student_detail_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex =0;
  List<Widget> lstBottomScreen=[
    const AreaOfCircle(),
    const ArithmeticPage(),
    const SimpleInterestPage(),
    const StudentDetailPage(),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       
        centerTitle: true,
      ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const[
          BottomNavigationBarItem(
            icon: Icon(Icons.circle),
            label: 'Area of Circle'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.plus_one),
            label: 'Carr',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.money_off_csred),
              label: 'Simple Interest'),
              BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Student Detail'
              ),

        ],
        backgroundColor: const Color.fromARGB(255, 27, 114, 181),
        selectedItemColor: Colors.white,
        unselectedItemColor: const Color.fromARGB(255, 30, 197, 243),
        currentIndex: _selectedIndex,
        onTap: (index){
          setState(() {
            _selectedIndex= index;
          });
        },
      ),
    );
  }
}