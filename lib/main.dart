import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool showFirstImage = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(
        showFirstImage: showFirstImage,
        onToggle: () => setState(() => showFirstImage = !showFirstImage),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final bool showFirstImage;
  final VoidCallback onToggle;

  const HomeScreen({
    super.key,
    required this.showFirstImage,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Image.asset(
            showFirstImage ? 'assets/image1.jpg' : 'assets/image2.jpg',
            width: double.infinity,
            height: double.infinity,

            // BoxFit effects:
            // BoxFit.fill      - stretches image to fill (can distort)
            // BoxFit.contain   - keeps whole image visible (may leave empty space)
            // BoxFit.cover     - fills area, may crop edges
            // BoxFit.fitWidth  - fits width, height may overflow/crop
            // BoxFit.fitHeight - fits height, width may overflow/crop
            // BoxFit.none      - no scaling (can overflow)
            // BoxFit.scaleDown - only shrinks if too big
            fit: BoxFit.cover,
          ),

          // Dark Overlay
          Container(color: Colors.black.withOpacity(0.4)),

          // Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Welcome to Flutter",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                // ElevatedButton
                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("SnackBar shown!")),
                      );
                    },
                    child: const Text(
                      "Show SnackBar",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // TextButton (Go to Second Screen)
                SizedBox(
                  width: 200,
                  height: 50,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SecondScreen()),
                      );
                    },
                    child: const Text(
                      "Go to Second Screen",
                      style: TextStyle(fontSize: 16, color: Colors.green),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // OutlinedButton (Toggle Image)
                SizedBox(
                  width: 200,
                  height: 50,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.black),
                    ),
                    onPressed: onToggle,
                    child: const Text(
                      "Toggle Image",
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Second Screen")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Back"),
        ),
      ),
    );
  }
}