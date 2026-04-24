import 'package:flutter/material.dart';
import 'app_provider.dart';
import '../features/data_processing/presentation/pages/data_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppProvider(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: DataPage(),
      ),
    );
  }
}