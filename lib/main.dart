import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 71, 57, 4),
          title: const Text("Profile" ,style: TextStyle(color: Colors.white),),
          centerTitle: true,
        ),
        body: Container(
          width: double.infinity,
          color: const Color.fromARGB(255, 255, 255, 255),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // لجعل النصوص من نفس المستوى
              children: [
                const SizedBox(height: 20), // مسافة بين AppBar والصورة
                Center(
                  child: CircleAvatar(
                    radius: 60, // 🔹 تم تصغير الحجم من 100 إلى 60
                    backgroundImage: AssetImage('images/1.png'),
                  ),
                ),
                const SizedBox(height: 20), // مسافة بين الصورة والنصوص
                const Text("name:  Malik Hadi Awad Gahman",
                    style: TextStyle(fontSize: 16 ,color:Color.fromARGB(255, 167, 130, 0) )),
                const Text("department:  Developer",
                    style: TextStyle(fontSize: 16,color:Color.fromARGB(255, 167, 130, 0))),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: const [
                    Text("email:  ",
                    style: TextStyle(fontSize: 16 ,color:Color.fromARGB(255, 167, 130, 0) )),
                    Text("malikhadi@gmail.com",
                    style: TextStyle(fontSize: 16 ,color:Color.fromARGB(255, 167, 130, 0) )),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: const [
                    Text("phone:  ",
                    style: TextStyle(fontSize: 16 ,color:Color.fromARGB(255, 167, 130, 0) )),
                    Text("775548205",
                    style: TextStyle(fontSize: 16 ,color:Color.fromARGB(255, 167, 130, 0) )),
                  ],
                ),
                const SizedBox(height: 20),
                const Text("Skills:",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color:Color.fromARGB(255, 71, 57, 4))),
                const SizedBox(height: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("• Flutter Development",style: TextStyle(color:Color.fromARGB(255, 167, 130, 0)),),
                    Text("• Database Management",style: TextStyle(color:Color.fromARGB(255, 167, 130, 0)),),
                    Text("• Web Development",style: TextStyle(color:Color.fromARGB(255, 167, 130, 0)),),
                    Text("• API Integration",style: TextStyle(color:Color.fromARGB(255, 167, 130, 0)),),
                    Text("• Version Control (Git & GitHub)",style: TextStyle(color:Color.fromARGB(255, 167, 130, 0)),),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
