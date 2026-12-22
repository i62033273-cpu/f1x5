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
    title: Text('My Profile'),
    backgroundColor: Colors.blue,
    foregroundColor: Colors.white,
  ),

  body: Padding(
    padding: EdgeInsets.all(20),

    child: Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: Colors.blue,
          child: Icon(
            Icons.person,
            size: 60,
            color: Colors.white,
          ),
        ),

        SizedBox(height: 15),

        Text(
          'Ibragimov Ildar',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 5),

        Text(
          'AI & Backend Developer',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),

        SizedBox(height: 25),

        InfoRow(
          icon: Icons.phone,
          text: '+996 557 180 677',
        ),

        InfoRow(
          icon: Icons.email,
          text: 'ildar1234@example.com',
        ),

        InfoRow(
          icon: Icons.location_city,
          text: 'Osh, Kyrgyzstan',
        ),

        InfoRow(
          icon: Icons.sports_esports,
          text: 'CS2, Minecraft, ',
        ),

        SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(Icons.code, color: Colors.blue, size: 30),
            Icon(Icons.computer, color: Colors.blue, size: 30),
            Icon(Icons.games, color: Colors.blue, size: 30),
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

InfoRow({
required this.icon,
required this.text,
});

@override
Widget build(BuildContext context) {
return Container(
margin: EdgeInsets.only(bottom: 10),
padding: EdgeInsets.all(15),

  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
  ),

  child: Row(
    children: [
      Icon(icon, color: Colors.blue),
      SizedBox(width: 15),
      Text(text),
    ],
  ),
);
}
}
