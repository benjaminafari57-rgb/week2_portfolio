import 'package:flutter/material.dart';
import 'screens/portfolio_screen.dart';
import 'models/portfolio_data.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final myData = PortfolioData(
      name: 'Afari Benjamin Nyameyie',
      title: '300 Level Computer Science Student',
      bio: 'A passionate developer-in-training focused on building clean, functional mobile applications and exploring new technologies at Valley View University.',
      skills: ['Flutter', 'Dart', 'Firebase', 'Git', 'Java', 'Python'],
      education: [
        Education(
          institution: 'Valley View University',
          degree: 'BSc. Computer Science',
          year: '2023 - Present',
        ),
      ],
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: PortfolioScreen(data: myData),
    );
  }
}