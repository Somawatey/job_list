import 'package:assignment/services/job_service.dart';
import 'package:assignment/ui/provider/job_provider.dart';
import 'package:assignment/ui/screens/job_list/job_listing_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => JobProvider(service: JobService()),
        ),
      ],
      child: MaterialApp(
        title: 'Job Listings',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFFF6B00),
            primary: const Color(0xFFFF6B00),
          ),
          useMaterial3: true,
        ),
        home: const JobListingScreen(),
      ),
    );
  }
}