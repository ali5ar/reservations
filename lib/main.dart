import 'package:flutter/material.dart';
import 'package:my_app/ReservationsPage.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       locale: const Locale('ar'), // اللغة العربية
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      home: taxiAlfosol(),
    );
  }
}

class taxiAlfosol extends StatefulWidget {
  @override
  _taxiAlfosolState createState() => _taxiAlfosolState();
}

class _taxiAlfosolState extends State<taxiAlfosol> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    ReservationsPage(),
    const Center(child: Text("الرحلات")),
    const Center(child: Text("الإعدادات")),
  ];
  @override
  Widget build(BuildContext context) {
    final highscreen= MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(title: Text("حجوزاتي", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),), backgroundColor: Colors.transparent, elevation: 0,),
      body: _pages[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0), 
        child: Container(
          height: highscreen*0.08, 
          decoration: BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: Offset(0, 4), 
              ),
            ],
          ),
          child: NavigationBar(
            backgroundColor: Colors.transparent, // مهم حتى يظهر لون الكونتينر
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.list,),
                label: "حجوزاتي",
              ),
              NavigationDestination(
                icon: Icon(Icons.local_taxi),
                label: "رحلات",
              ),
              NavigationDestination(
                icon: Icon(Icons.settings),
                label: "الإعدادات",
              ),
            ],
          ),
        ),
      ),
    );

  }
}
