import 'package:flutter/material.dart';

void main() => runApp(const TasbihApp());

class TasbihApp extends StatelessWidget {
  const TasbihApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'سبحه الكترونيه',
      debugShowCheckedModeBanner: false,
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: TasbihHome(),
      ),
    );
  }
}

class TasbihHome extends StatefulWidget {
  const TasbihHome({super.key});

  @override
  State<TasbihHome> createState() => _TasbihHomeState();
}

class _TasbihHomeState extends State<TasbihHome> {
  final List<String> phrases = ['الله أكبر', 'الحمدلله', 'سبحان الله'];
  final List<int> counts = [0, 0, 0];
  int selectedIndex = 2;

  void _onPress(int index) {
    setState(() {
      selectedIndex = index;
      counts[index] += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('سبحه الكترونيه'),
        backgroundColor: const Color.fromARGB(255, 173, 134, 66),
        elevation: 0,
      ),
      backgroundColor: const Color.fromARGB(255, 249, 228, 196),
      body: Column(
        children: [
          const SizedBox(height: 30),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  phrases[selectedIndex],
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(255, 0, 0, 0),
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  counts[selectedIndex].toString(),
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 18.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(3, (i) {
                final bool isSelected = i == selectedIndex;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6.0),
                    child: ElevatedButton(
                      onPressed: () => _onPress(i),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          158,
                          120,
                          55,
                        ),
                        elevation: 6,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                      child: Text(
                        phrases[i],
                        style: TextStyle(
                          color: isSelected
                              ? const Color.fromARGB(255, 0, 0, 0)
                              : const Color.fromARGB(221, 0, 0, 0),
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            counts[selectedIndex] = 0;
          });
        },
        tooltip: 'إعادة تعيين العداد الحالي',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
