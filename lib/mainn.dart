import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Мой профиль'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                'https://unsplash.com',
              ),
            ),
            SizedBox(height: 15),
            Text(
              'Азамат Беков',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Будущий разработчик',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 25),
            InfoRow(
              icon: Icons.phone,
              text: '+996 555 123 456',
            ),
            SizedBox(height: 10),
            InfoRow(
              icon: Icons.email,
              text: 'azamat@gmail.com',
            ),
            SizedBox(height: 10),
            InfoRow(
              icon: Icons.location_city,
              text: 'Бишкек',
            ),
            SizedBox(height: 10),
            InfoRow(
              icon: Icons.sports_soccer,
              text: 'Футбол и игры',
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.telegram, size: 30, color: Colors.blue),
                SizedBox(width: 25),
                Icon(Icons.camera_alt, size: 30, color: Colors.blue),
                SizedBox(width: 25),
                Icon(Icons.code, size: 30, color: Colors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          SizedBox(width: 15),
          Text(
            text,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
