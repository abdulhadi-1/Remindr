import 'package:remindr/screens/alarm_screen.dart';
import 'package:remindr/screens/block_app_screen.dart';
import 'package:flutter/material.dart';
import 'package:alarm/alarm.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Alarm.init();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentIndex = 0;

  final List<Widget> _screens = [const AlarmScreen(), const BlockAppScreen()];

  void screenChange(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alarm App',
      theme: ThemeData(
        fontFamily: 'Digital',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 223, 208, 184),
        ),
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Color.fromARGB(255, 223, 208, 184)),
          //bodyMedium: TextStyle(color: Color.fromARGB(255, 223, 208, 184)),
          bodySmall: TextStyle(color: Color.fromARGB(255, 223, 208, 184)),
          bodyMedium: TextStyle(color: Color.fromARGB(255, 148, 137, 121)),
        ),
        listTileTheme: ListTileThemeData(
          tileColor: Color.fromARGB(255, 57, 62, 70),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color.fromARGB(255, 34, 40, 49),
          iconTheme: IconThemeData(color: Colors.purple),
        ),
      ),
      home: Scaffold(
        body: _screens[currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          onTap: screenChange,
          currentIndex: currentIndex,
          backgroundColor: Color.fromARGB(255, 57, 62, 70),
          selectedIconTheme: IconThemeData(
            color: Theme.of(context).colorScheme.surface,
          ),
          selectedItemColor: Theme.of(context).colorScheme.surface,
          selectedLabelStyle: TextStyle(
            color: Theme.of(context).colorScheme.surface,
          ),
          unselectedLabelStyle: TextStyle(
            color: Theme.of(context).colorScheme.primary,
          ),
          unselectedIconTheme: IconThemeData(
            color: Theme.of(context).colorScheme.primaryContainer,
          ),
          unselectedItemColor: Theme.of(context).colorScheme.primaryContainer,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.alarm), label: 'Alarm'),
            BottomNavigationBarItem(
              icon: Icon(Icons.app_blocking),
              label: 'Block Apps',
            ),
          ],
        ),
      ),
    );
  }
}
