import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Widget Demo',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Students List')),
      body: ListView(
        children: const [
          UserInfoCard(
            name: 'Ali Ahmed',
            email: 'ali@example.com',
            role: 'Student',
          ),
          UserInfoCard(
            name: 'Sara Hassan',
            email: 'sara@example.com',
            role: 'Student',
          ),
          UserInfoCard(
            name: 'Dr. Mazin',
            email: 'teacher@example.com',
            role: 'Teacher',
          ),
          UserInfoCard(
            name: 'Dr. Mazin',
            email: 'teacher@example.com',
            role: 'Teacher',
          ),
        ],
      ),
    );
  }
}


class LikeButton extends StatefulWidget {
  final bool initialIsLiked;

  const LikeButton({
    super.key,
    this.initialIsLiked = false,
  });

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  late bool _isLiked;

  @override
  void initState() {
    super.initState();
    _isLiked = widget.initialIsLiked;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: _isLiked ? Colors.red : Colors.grey,
      ),
      onPressed: _toggleLike,
    );
  }
}



  class UserInfoCard extends StatelessWidget {
    final String name;
    final String email;
    final String role;

    const UserInfoCard({
      super.key,
      required this.name,
      required this.email,
      required this.role,
    });

    @override
    Widget build(BuildContext context) {
      return Card(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              const Icon(Icons.person, size: 40),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(email),
                  Text(
                    role,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
  }
