import 'package:flutter/material.dart';

void main() {
  runApp(SettingsPage());
}
class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController _usernameController = TextEditingController();
  bool _darkModeEnabled = false;
  
  get SharedPreferences => null;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  // Method to load saved settings
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _usernameController.text = prefs.getString('username') ?? '';
      _darkModeEnabled = prefs.getBool('darkMode') ?? false;
    });
  }

  // Method to save settings
  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', _usernameController.text);
    await prefs.setBool('darkMode', _darkModeEnabled);
    print('Settings saved');
  }

  // Method to Delete settings
  Future<void> _clearSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username'); // Remove username
    await prefs.remove('darkMode'); // Remove dark mode preference
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Settings')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(labelText: 'Username'),
              ),
              SwitchListTile(
                title: Text('Dark Mode'),
                value: _darkModeEnabled,
                onChanged: (bool value) {
                  setState(() {
                    _darkModeEnabled = value;
                  });
                },
              ),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: _saveSettings,
                    child: Text('Save Settings'),
                  ),
                  SizedBox(width: 20,),
                  ElevatedButton(
                    onPressed: _clearSettings,
                    child: Text('clear setting'),
                  ),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}

//import 'package:mad_lesson1_2425/main.dart';

class SecondScreen extends StatelessWidget {
  final String data;

  SecondScreen({required this.data});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Screen')),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Go back to First Screen'),
            ),
            SizedBox(height: 20),
            Text(data)
          ],
        ),
      ),
    );
  }
}