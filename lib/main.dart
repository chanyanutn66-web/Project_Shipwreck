import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/wreck_service.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ShipwreckApp());
}

class ShipwreckApp extends StatelessWidget {
  const ShipwreckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WreckService(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Shipwreck Explorer',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const HomeScreen(),
      ),
    );
  }
}
